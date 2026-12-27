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

  private struct Item {
    let entry: Entry
    let name: String
    let others: [String]
    let around: [String]
    /// Every word of the name and what is around it.
    let words: [Substring]
  }

  private let items: [Item]
  private static let mostResults = 50

  package init(locale: Locale = .current) {
    var countries: [Substring: String] = [:]
    var zones: Set<Substring> = []
    var answering: Set<Substring> = []
    var items = [
      Self.item(
        "UTC", area: "", zone: "UTC", others: ["gmt", "zulu", "coordinated universal time"],
        around: [])
    ]
    let abbreviations = Dictionary(grouping: TimeZone.abbreviationDictionary) { $0.value }
      .mapValues { $0.map { $0.key.lowercased() } }
    let lines = CityList.text.split(separator: "\n").map {
      $0.split(separator: ";", omittingEmptySubsequences: false)
    }.filter { $0.count == 5 }
    let named = Set(lines.filter { $0[0] == Words.city(ofZone: String($0[3])) }.map { $0[3] })
    for parts in lines {
      let country =
        countries[parts[1]] ?? locale.localizedString(forRegionCode: String(parts[1]))
        ?? String(parts[1])
      countries[parts[1]] = country
      let zone = String(parts[3])
      zones.insert(parts[3])
      // The city that a zone is named after answers to its names, or else the largest one.
      let isMain =
        (!named.contains(parts[3]) || parts[0] == Words.city(ofZone: zone))
        && answering.insert(parts[3]).inserted
      let short = isMain ? abbreviations[zone] ?? [] : []
      let names = isMain ? [Words.city(ofZone: zone), zone] : []
      items.append(
        Self.item(
          String(parts[0]), area: parts[2].isEmpty ? country : "\(parts[2]), \(country)",
          zone: zone, others: parts[4].split(separator: ",").map(String.init) + short,
          around: [country, String(parts[2]), String(parts[1])] + names))
    }
    // A zone without a city in the list, such as one of an island, is found by its own name.
    for zone in TimeZone.knownTimeZoneIdentifiers
    where !zones.contains(Substring(zone)) && zone.contains("/") {
      items.append(
        Self.item(Words.city(ofZone: zone), area: "", zone: zone, others: [], around: [zone]))
    }
    self.items = items
  }

  /// Makes a catalog without holding up the interface.
  @concurrent
  package static func load(locale: Locale) async -> CityCatalog { CityCatalog(locale: locale) }

  /// The best matches first: names that start with the text, other names, countries, and larger cities before smaller.
  package func search(_ text: String) -> [Entry] {
    let words = Self.fold(String(text.prefix(80)))
    guard !words.isEmpty else { return [] }
    var found: [[Entry]] = Array(repeating: [], count: 5)
    for item in items {
      guard let rank = Self.rank(item, words) else { continue }
      found[rank].append(item.entry)
    }
    var seen: Set<Entry> = []
    var results: [Entry] = []
    for entry in found.joined() where seen.insert(entry).inserted {
      results.append(entry)
      if results.count == Self.mostResults { break }
    }
    return results
  }

  private static func rank(_ item: Item, _ words: String) -> Int? {
    if item.name == words || item.others.contains(words) { return 0 }
    if item.name.hasPrefix(words) { return 1 }
    if item.others.contains(where: { $0.hasPrefix(words) }) { return 2 }
    if item.name.contains(" \(words)") || item.around.contains(words) { return 3 }
    // "portland, or" and "paris france"
    let parts = words.split(whereSeparator: { " ,/".contains($0) })
    guard !parts.isEmpty else { return nil }
    return parts.allSatisfy { part in item.words.contains { $0.hasPrefix(part) } } ? 4 : nil
  }

  private static func item(
    _ city: String, area: String, zone: String, others: [String], around: [String]
  ) -> Item {
    let name = fold(city)
    let around = around.filter { !$0.isEmpty }.map(fold)
    return Item(
      entry: Entry(city: city, area: area, zoneName: zone), name: name, others: others,
      around: around,
      words: ([name] + around).flatMap { $0.split(whereSeparator: { " ,/-".contains($0) }) })
  }

  private static func fold(_ text: String) -> String {
    // Most names need no more than this, which is many times faster.
    if text.utf8.allSatisfy({ $0 > 32 && $0 < 127 }) { return text.lowercased() }
    return text.folding(
      options: [.caseInsensitive, .diacriticInsensitive, .widthInsensitive], locale: nil
    )
    .replacing("\u{2019}", with: "'").trimmingCharacters(in: .whitespacesAndNewlines)
  }
}
