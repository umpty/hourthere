package import Foundation

/// The cities that can be found by name, without a network.
package struct CityCatalog: Sendable {
  package struct Entry: Sendable, Hashable, Identifiable {
    package let city: String
    package let area: String
    package let zoneName: String

    package init(city: String, area: String, zoneName: String) {
      self.city = city
      self.area = area
      self.zoneName = zoneName
    }

    package var id: String { "\(city);\(area);\(zoneName)" }
    package var place: Place { Place(zoneName: zoneName, city: city, area: area) }
  }

  /// How well something fits that is not the name of a city, a country or a region, the best first.
  private enum Rank: Int, CaseIterable {
    case otherName
    case cityStart
    case countryStart
    case otherStart
    case allWords
    case allStarts
  }

  private struct Item {
    let entry: Entry
    let name: String
    let country: Substring
    let region: String
    let code: String
    /// Other names, with a comma between them.
    let others: Substring
    /// The first two bytes of every other name as bits, so that most lists do not have to be read.
    let starts: UInt64
    let words: [String]
  }

  private let items: [Item]
  /// The names of every country, by its code.
  private let countries: [Substring: Set<String>]
  private let countryWords: [Substring: Set<String>]
  /// The places in `items` of everything with the same name.
  private let byName: [String: [Int]]
  package static let mostResults = 50

  package init(locale: Locale = .current) {
    let english = Locale(identifier: "en")
    var shown: [Substring: String] = [:]
    var countries: [Substring: Set<String>] = [:]
    var countryWords: [Substring: Set<String>] = [:]
    var zones: Set<Substring> = []
    var items: [Item] = []
    for line in CityList.text.split(separator: "\n") {
      let parts = line.split(separator: ";", omittingEmptySubsequences: false)
      guard parts.count == 6 else { continue }
      let code = parts[1]
      if shown[code] == nil {
        let names =
          [locale, english].compactMap { $0.localizedString(forRegionCode: String(code)) }
          + (OtherNames.countries[String(code)] ?? [])
        let written = names.map { $0.replacing("&", with: "and").replacing("St.", with: "Saint") }
        shown[code] = names.first ?? String(code)
        countries[code] = Set((names + written).map(SearchText.key))
        countryWords[code] = Set((names + written).flatMap(SearchText.words) + [code.lowercased()])
      }
      zones.insert(parts[4])
      let country = shown[code] ?? ""
      let isRegionShown = !parts[2].hasPrefix("-") && !parts[2].isEmpty
      let region = String(isRegionShown ? parts[2] : parts[2].dropFirst())
      items.append(
        Item(
          entry: Entry(
            city: String(parts[0]), area: isRegionShown ? "\(region), \(country)" : country,
            zoneName: String(parts[4])),
          name: SearchText.key(String(parts[0])), country: code, region: SearchText.key(region),
          code: parts[3].lowercased(), others: parts[5],
          starts: Self.starts(of: parts[5]), words: SearchText.words("\(parts[0]) \(region)")))
    }
    // A zone without a city in the list, such as one of an island, is found by its own name.
    for zone in TimeZone.knownTimeZoneIdentifiers
    where !zones.contains(Substring(zone)) && zone.contains("/")
      && !OtherNames.formerZones.contains(zone)
    {
      let city = Words.city(ofZone: zone)
      items.append(
        Item(
          entry: Entry(city: city, area: "", zoneName: zone), name: SearchText.key(city),
          country: "", region: "", code: "", others: "", starts: 0, words: SearchText.words(zone)))
    }
    self.items = items
    byName = Dictionary(grouping: items.indices) { items[$0].name }
    self.countries = countries
    self.countryWords = countryWords
  }

  /// Makes a catalog without holding up the interface.
  @concurrent
  package static func load(locale: Locale) async -> CityCatalog { CityCatalog(locale: locale) }

  /// The best matches for `text`. With a small `limit` it stops as soon as they are certain.
  package func search(_ text: String, limit: Int = mostResults) -> [Entry] {
    let text = String(text.prefix(80))
    let words = SearchText.words(text)
    let query = words.joined()
    guard !query.isEmpty else { return [] }
    var results = Results(limit: limit)
    results.add(Self.offset(text).map { [$0] } ?? [])
    results.add(zoneMatches(text, query))
    if let meant = OtherNames.meant[text.lowercased()] {
      results.add((byName[meant] ?? []).map { items[$0].entry })
    }
    let named = Set(countries.filter { $0.value.contains(query) }.keys)
    let sameName = (byName[query] ?? []).map { items[$0] }
    // Jamaica is a country before it is a part of New York.
    results.add(sameName.filter { named.isEmpty || named.contains($0.country) }.map(\.entry))
    results.add(qualified(words))
    let inCountry = named.isEmpty ? [] : items.filter { named.contains($0.country) }
    results.add(inCountry.prefix(1).map(\.entry))
    if results.isFull { return results.entries }
    let inRegion = items.filter { $0.region == query }
    // Georgia is a country and a state, and both are at the top.
    results.add((sameName + inRegion.prefix(named.isEmpty ? 0 : 1)).map(\.entry))
    results.add(Self.spread(inCountry) { $0.entry.zoneName })
    results.add(Self.spread(inRegion) { String($0.country) })
    if results.isFull { return results.entries }

    var found: [[Entry]] = Array(repeating: [], count: Rank.allCases.count)
    let started = Set(countries.filter { $0.value.contains { $0.hasPrefix(query) } }.keys)
    let bytes = Array(query.utf8)
    // One letter alone can be the start of too many names to rule any out.
    let bit = bytes.count < 2 ? UInt64.max : Self.bit(bytes[0], bytes[1])
    for item in items {
      if let rank = rank(item, query, bytes, bit, words, started: started) {
        found[rank.rawValue].append(item.entry)
      }
    }
    for entries in found { results.add(entries) }
    return results.entries
  }

  /// A city with what lies around it: `ontario, ca`, `portland maine` or `bombay, india`. A state counts before a
  /// country, because CA is both, and the name itself before other names.
  private func qualified(_ words: [String]) -> [Entry] {
    guard words.count > 1 else { return [] }
    var found: [[Entry]] = Array(repeating: [], count: 4)
    for split in 1..<words.count {
      let name = words[..<split].joined()
      let around = words[split...].joined()
      let bytes = Array(name.utf8)
      let bit = bytes.count < 2 ? UInt64.max : Self.bit(bytes[0], bytes[1])
      let inCountry = Set(
        countries.filter { $0.key.lowercased() == around || $0.value.contains(around) }.keys)
      for item in items where item.name == name || item.starts & bit != 0 {
        let isInRegion = isRegion(of: item, around)
        guard isInRegion || inCountry.contains(item.country) else { continue }
        let isName = item.name == name
        guard isName || Self.match(bytes, in: item.others) == .whole else { continue }
        found[(isName ? 0 : 2) + (isInRegion ? 0 : 1)].append(item.entry)
      }
    }
    return Array(found.joined())
  }

  /// Whether `text` is the region of `item` or its code, also with the country behind it.
  private func isRegion(of item: Item, _ text: String) -> Bool {
    [item.code, item.region].contains { region in
      guard !region.isEmpty, text.hasPrefix(region) else { return false }
      let rest = String(text.dropFirst(region.count))
      return rest.isEmpty || rest == item.country.lowercased()
        || countries[item.country]?.contains(rest) == true
    }
  }

  /// Different entries in the order they came.
  private struct Results {
    let limit: Int
    private(set) var entries: [Entry] = []
    private var seen: Set<Entry> = []

    init(limit: Int) { self.limit = limit }

    var isFull: Bool { entries.count >= limit }

    mutating func add(_ more: [Entry]) {
      for entry in more {
        if isFull { return }
        if seen.insert(entry).inserted { entries.append(entry) }
      }
    }
  }

  /// The first one of every part, and then the others.
  private static func spread(_ items: [Item], by part: (Item) -> String) -> [Entry] {
    var seen: Set<String> = []
    let parts = Dictionary(grouping: items) { seen.insert(part($0)).inserted }
    return ((parts[true] ?? []) + (parts[false] ?? [])).map(\.entry)
  }

  private func rank(
    _ item: Item, _ query: String, _ bytes: [UInt8], _ bit: UInt64, _ words: [String],
    started: Set<Substring>
  ) -> Rank? {
    let other = item.starts & bit == 0 ? nil : Self.match(bytes, in: item.others)
    if other == .whole { return .otherName }
    if item.name.hasPrefix(query) { return .cityStart }
    if started.contains(item.country) || item.region.hasPrefix(query) { return .countryStart }
    if other == .start { return .otherStart }
    // "portland, me" and "paris france"
    let country = countryWords[item.country] ?? []
    if words.allSatisfy({ item.words.contains($0) || item.code == $0 || country.contains($0) }) {
      return .allWords
    }
    let fits = words.allSatisfy { word in
      item.code == word || item.words.contains { $0.hasPrefix(word) }
        || country.contains { $0.hasPrefix(word) }
    }
    return fits ? .allStarts : nil
  }

  private static func bit(_ first: UInt8, _ second: UInt8) -> UInt64 {
    1 << ((UInt64(first) &* 31 &+ UInt64(second)) % 64)
  }

  private static func starts(of list: Substring) -> UInt64 {
    let comma = UInt8(ascii: ",")
    var result: UInt64 = 0
    var (beforeLast, last) = (comma, comma)
    for byte in list.utf8 {
      if beforeLast == comma, last != comma { result |= bit(last, byte) }
      (beforeLast, last) = (last, byte)
    }
    return result
  }

  private enum Match {
    case whole
    case start
  }

  /// Whether one of the names in `list` is `name`, or starts with it.
  private static func match(_ name: [UInt8], in list: Substring) -> Match? {
    var result: Match?
    // How many bytes of the present name fit so far. Nothing when it is another one.
    var place: Int? = 0
    for byte in list.utf8 {
      if byte == UInt8(ascii: ",") {
        if place == name.count { return .whole }
        place = 0
      } else if let fitting = place {
        if fitting == name.count { result = .start }
        place = fitting < name.count && byte == name[fitting] ? fitting + 1 : nil
      }
    }
    return place == name.count && !list.isEmpty ? .whole : result
  }

  // MARK: Time zones

  private static let coordinated: Set = [
    "utc", "gmt", "zulu", "coordinateduniversaltime", "greenwichmeantime", "universal",
  ]

  /// What is asked for by the name of the zone, by its short name, or as UTC.
  private func zoneMatches(_ text: String, _ query: String) -> [Entry] {
    if Self.coordinated.contains(query) {
      return [Entry(city: "UTC", area: "", zoneName: "UTC")]
    }
    let zones = OtherNames.times[query] ?? zone(named: text).map { [$0] } ?? []
    // A city with this very name is meant before a time that hardly anybody writes this way.
    guard byName[query] == nil else { return [] }
    return zones.compactMap { zone in
      let all = items.lazy.filter { $0.entry.zoneName == zone }.map(\.entry)
      let city = Words.city(ofZone: zone)
      return all.first { $0.city == city } ?? all.first
        ?? Entry(city: city, area: "", zoneName: zone)
    }
  }

  /// The zone with this name in the list of cities, in macOS, or in the table of old names.
  private func zone(named text: String) -> String? {
    let name = text.trimmingCharacters(in: .whitespaces).replacing(" ", with: "_").lowercased()
    func isMeant(_ zone: String) -> Bool { zone.lowercased() == name }
    if name.contains("/") {
      if let item = items.first(where: { isMeant($0.entry.zoneName) }) {
        return item.entry.zoneName
      }
      let known = TimeZone.knownTimeZoneIdentifiers.first(where: isMeant)
      if let known, !OtherNames.formerZones.contains(known) { return known }
    }
    // Iceland is an old name too, of a zone that is now called after Abidjan. The country is meant.
    let key = SearchText.key(text)
    if countries.values.contains(where: { $0.contains(key) }) { return nil }
    for line in ZoneLinks.text.split(separator: "\n") {
      let names = line.split(separator: " ").map(String.init)
      if names.count == 2, isMeant(names[0]) { return names[1] }
    }
    return nil
  }

  /// `UTC+1`, `gmt -3:30` and `+0545` as a place without summer time.
  static func offset(_ text: String) -> Entry? {
    let text = text.lowercased().filter { !$0.isWhitespace }.replacing("\u{2212}", with: "-")
    guard let match = text.wholeMatch(of: /(?:utc|gmt)?([+-])(\d{1,2}):?(\d{2})?/),
      let hours = Int(match.2), let minutes = Int(match.3 ?? "0"),
      minutes % 15 == 0, minutes < 60
    else { return nil }
    let isAhead = match.1 == "+"
    let total = (hours * 60 + minutes) * (isAhead ? 1 : -1)
    guard -12 * 60...14 * 60 ~= total else { return nil }
    guard total != 0 else { return Entry(city: "UTC", area: "", zoneName: "UTC") }
    func padded(_ number: Int) -> String { number < 10 ? "0\(number)" : "\(number)" }
    return Entry(
      city: "UTC\(match.1)\(hours)\(minutes == 0 ? "" : ":\(padded(minutes))")", area: "",
      zoneName: "GMT\(match.1)\(padded(hours))\(padded(minutes))")
  }
}
