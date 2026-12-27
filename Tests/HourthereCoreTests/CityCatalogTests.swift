import Foundation
import Testing

@testable import HourthereCore

struct CityCatalogTests {
  private static let british = Locale(identifier: "en_GB")
  private static let catalog = CityCatalog(locale: british)
  private var catalog: CityCatalog { Self.catalog }

  private struct Line {
    let name: String
    let country: String
    let zone: String
    let region: String
    let code: String
  }

  private static let lines = CityList.text.split(separator: "\n").map { line in
    let parts = line.split(separator: ";", omittingEmptySubsequences: false).map(String.init)
    return Line(
      name: parts[0], country: parts[1], zone: parts[4],
      region: parts[2].hasPrefix("-") ? "" : parts[2], code: parts[3])
  }

  @Test(arguments: [
    // Another place with another time stood first for these.
    ("Islamabad", "Islamabad", "Asia/Karachi"), ("Cancún", "Cancún", "America/Cancun"),
    ("Zaragoza", "Zaragoza", "Europe/Madrid"), ("st louis", "St. Louis", "America/Chicago"),
    ("Parma", "Parma", "Europe/Rome"), ("Dili", "Dili", "Asia/Dili"),
    ("Jayapura", "Jayapura", "Asia/Jayapura"), ("IST", "Kolkata", "Asia/Kolkata"),
    // Countries and parts of them.
    ("India", "Mumbai", "Asia/Kolkata"), ("UK", "London", "Europe/London"),
    ("USA", "New York", "America/New_York"), ("England", "London", "Europe/London"),
    ("Scotland", "Glasgow", "Europe/London"), ("Holland", "Rotterdam", "Europe/Amsterdam"),
    ("France", "Paris", "Europe/Paris"), ("Jamaica", "Kingston", "America/Jamaica"),
    ("Georgia", "Tbilisi", "Asia/Tbilisi"), ("Mali", "Bamako", "Africa/Bamako"),
    ("China", "Shanghai", "Asia/Shanghai"), ("japan", "Tokyo", "Asia/Tokyo"),
    ("Trinidad and Tobago", "Chaguanas", "America/Port_of_Spain"),
    ("California", "Los Angeles", "America/Los_Angeles"),
    // Regions behind the city.
    ("new york, ny", "New York", "America/New_York"), ("dallas, tx", "Dallas", "America/Chicago"),
    ("kansas city, mo", "Kansas City", "America/Chicago"),
    ("portland, me", "Portland", "America/New_York"),
    ("portland, or", "Portland", "America/Los_Angeles"),
    ("portland, oregon", "Portland", "America/Los_Angeles"),
    ("washington, dc", "Washington", "America/New_York"),
    ("washington", "Washington", "America/New_York"),
    ("victoria, bc", "Victoria", "America/Vancouver"), ("perth, wa", "Perth", "Australia/Perth"),
    ("Hyderabad, India", "Hyderabad", "Asia/Kolkata"), ("paris france", "Paris", "Europe/Paris"),
    // Other names and other ways to write one.
    ("Nürnberg", "Nuremberg", "Europe/Berlin"), ("nurnberg", "Nuremberg", "Europe/Berlin"),
    ("Göteborg", "Gothenburg", "Europe/Stockholm"), ("Den Haag", "The Hague", "Europe/Amsterdam"),
    ("Antwerpen", "Antwerp", "Europe/Brussels"), ("Genève", "Geneva", "Europe/Zurich"),
    ("Seville", "Sevilla", "Europe/Madrid"), ("Aarhus", "Århus", "Europe/Copenhagen"),
    ("newyork", "New York", "America/New_York"), ("New-York", "New York", "America/New_York"),
    ("Sana'a", "Sanaa", "Asia/Aden"), ("Nuku'alofa", "Nuku\u{2018}alofa", "Pacific/Tongatapu"),
    ("nukualofa", "Nuku\u{2018}alofa", "Pacific/Tongatapu"), ("Lodz", "Łódź", "Europe/Warsaw"),
    ("東京", "Tokyo", "Asia/Tokyo"), ("Москва", "Moscow", "Europe/Moscow"),
    ("القاهرة", "Cairo", "Africa/Cairo"), ("Bombay", "Mumbai", "Asia/Kolkata"),
    ("kiev", "Kyiv", "Europe/Kyiv"), ("NYC", "New York", "America/New_York"),
    ("SAO PAULO", "São Paulo", "America/Sao_Paulo"), ("mumb", "Mumbai", "Asia/Kolkata"),
    // Zones and short names of times.
    ("PST", "Los Angeles", "America/Los_Angeles"), ("EST", "New York", "America/New_York"),
    ("CET", "Berlin", "Europe/Berlin"), ("AEST", "Sydney", "Australia/Sydney"),
    ("AEDT", "Sydney", "Australia/Sydney"), ("SAST", "Johannesburg", "Africa/Johannesburg"),
    ("WIB", "Jakarta", "Asia/Jakarta"), ("utc", "UTC", "UTC"), ("GMT", "UTC", "UTC"),
    ("Europe/Amsterdam", "Amsterdam", "Europe/Amsterdam"),
    ("america/new york", "New York", "America/New_York"),
    ("chatham", "Chatham", "Pacific/Chatham"), ("lord howe", "Lord Howe", "Australia/Lord_Howe"),
  ])
  func finds(text: String, city: String, zone: String) {
    let first = catalog.search(text).first
    #expect(first?.city == city)
    #expect(first?.zoneName == zone)
  }

  @Test func every_city_finds_itself_first() {
    var wrong: [String] = []
    let countries = Set(Self.countries.flatMap { [$0.shown, $0.english] }.map(SearchText.key))
    for name in Set(Self.lines.map(\.name)) where !countries.contains(SearchText.key(name)) {
      let first = catalog.search(name, limit: 1).first
      if first.map({ SearchText.key($0.city) }) != SearchText.key(name) {
        wrong.append("\(name): \(first?.city ?? "nothing")")
      }
    }
    #expect(wrong.isEmpty)
  }

  private struct Country {
    let shown: String
    let english: String
    let zones: Set<String>
  }

  private static let countries = Dictionary(grouping: lines, by: \.country).map { code, lines in
    Country(
      shown: british.localizedString(forRegionCode: code) ?? code,
      english: Locale(identifier: "en").localizedString(forRegionCode: code) ?? code,
      zones: Set(lines.map(\.zone)))
  }

  @Test func every_country_finds_itself_first() {
    #expect(Self.countries.count > 240)
    var wrong: [String] = []
    for country in Self.countries {
      for name in [country.shown, country.english] {
        let first = catalog.search(name, limit: 1).first
        if first?.area.hasSuffix(country.shown) != true
          || !country.zones.contains(first?.zoneName ?? "")
        {
          wrong.append("\(name): \(first?.id ?? "nothing")")
        }
      }
    }
    #expect(wrong.isEmpty)
  }

  @Test func shows_every_meaning_of_a_name_at_the_top() {
    func top(_ text: String) -> [String] {
      catalog.search(text).prefix(2).map { "\($0.city), \($0.area)" }
    }
    #expect(top("London") == ["London, United Kingdom", "London, Ontario, Canada"])
    #expect(top("Georgia") == ["Tbilisi, Georgia", "Atlanta, Georgia, United States"])
    #expect(top("Jamaica") == ["Kingston, Jamaica", "Jamaica, New York, United States"])
    #expect(
      top("Portland") == ["Portland, Oregon, United States", "Portland, Maine, United States"])
    #expect(top("Suzhou") == ["Suzhou, Jiangsu, China mainland", "Suzhou, Anhui, China mainland"])
    #expect(
      catalog.search("USA").prefix(3).map(\.zoneName) == [
        "America/New_York", "America/Los_Angeles", "America/Chicago",
      ])
  }

  @Test(arguments: [
    ("UTC+1", "UTC+1", 3600), ("GMT+2", "UTC+2", 7200), ("utc -3:30", "UTC-3:30", -12_600),
    ("+0545", "UTC+5:45", 20_700), ("UTC+05:30", "UTC+5:30", 19_800),
    ("gmt\u{2212}11", "UTC-11", -39_600),
    ("UTC+14", "UTC+14", 50_400), ("UTC-12", "UTC-12", -43_200), ("UTC+0", "UTC", 0),
  ])
  func makes_a_place_of_an_offset(text: String, city: String, seconds: Int) throws {
    let entry = try #require(catalog.search(text).first)
    #expect(entry.city == city)
    let zone = try #require(entry.place.zone)
    for date in ["2027-01-01T00:00:00Z", "2027-07-01T00:00:00Z"] {
      #expect(zone.secondsFromGMT(for: try moment(date)) == seconds)
    }
    #expect(Words.offset(of: zone, at: .now) == city)
  }

  @Test(arguments: ["UTC+15", "UTC-13", "UTC+5:20", "UTC+99", "UTC+1:75", "+", "UTC+1x"])
  func makes_no_place_of_an_offset_that_is_nowhere(text: String) {
    #expect(CityCatalog.offset(text) == nil)
  }

  private func hasSameTime(_ first: String?, _ second: String) throws -> Bool {
    let zones = (first.flatMap { TimeZone(identifier: $0) }, TimeZone(identifier: second))
    guard let found = zones.0, let wanted = zones.1 else { return false }
    let start = try moment("2027-01-01T00:00:00Z")
    return (0..<53).allSatisfy {
      let date = start.addingTimeInterval(Double($0) * 7 * 86_400)
      return found.secondsFromGMT(for: date) == wanted.secondsFromGMT(for: date)
    }
  }

  /// Every name in the tables of the time zone database, of today and of before.
  @Test func finds_every_name_of_a_zone() throws {
    let table = try String(contentsOfFile: "/usr/share/zoneinfo/zone.tab", encoding: .utf8)
    let present = table.split(separator: "\n").filter { !$0.hasPrefix("#") }
      .map { String($0.split(separator: "\t")[2]) }
    #expect(present.count == 418)
    let former = ZoneLinks.text.split(separator: "\n").map { String($0.split(separator: " ")[0]) }
    #expect(former.count > 200)
    var wrong: [String] = []
    for name in Set(present + former + TimeZone.knownTimeZoneIdentifiers) where name.contains("/") {
      for text in [name, name.lowercased()] {
        let first = catalog.search(text, limit: 1).first?.zoneName
        if try !hasSameTime(first, name) { wrong.append("\(text): \(first ?? "nothing")") }
      }
    }
    #expect(wrong.isEmpty)
  }

  @Test(arguments: [
    ("Asia/Kolkata", "Kolkata"), ("Asia/Calcutta", "Kolkata"), ("US/Pacific", "Los Angeles"),
    ("us/eastern", "New York"), ("Europe/Kiev", "Kyiv"), ("GB-Eire", "London"),
    ("America/Buenos_Aires", "Buenos Aires"), ("PRC", "Shanghai"), ("W-SU", "Moscow"),
  ])
  func an_old_name_of_a_zone_gives_the_city_of_today(name: String, city: String) {
    #expect(catalog.search(name).first?.city == city)
  }

  @Test func every_city_with_its_state_finds_itself_first() {
    var wrong: [String] = []
    for line in Self.lines where !line.code.isEmpty {
      for text in ["\(line.name), \(line.code)", "\(line.name) \(line.region)"] {
        let first = catalog.search(text, limit: 1).first
        if first?.city != line.name || first?.area.hasPrefix("\(line.region), ") != true {
          wrong.append("\(text): \(first?.id ?? "nothing")")
        }
      }
    }
    #expect(wrong.isEmpty)
  }

  @Test(arguments: [
    ("Ontario, CA", "Ontario", "America/Los_Angeles"),
    ("Vancouver, CA", "Vancouver", "America/Vancouver"),
    ("Vancouver, WA", "Vancouver", "America/Los_Angeles"),
    ("bombay, india", "Mumbai", "Asia/Kolkata"),
    ("portland, maine, usa", "Portland", "America/New_York"),
    ("london, on, canada", "London", "America/Toronto"),
    ("Birmingham, AL", "Birmingham", "America/Chicago"),
    ("Birmingham, UK", "Birmingham", "Europe/London"),
    ("Bali", "Denpasar", "Asia/Makassar"), ("Bāli", "Bāli", "Asia/Kolkata"),
  ])
  func a_city_with_what_is_around_it(text: String, city: String, zone: String) {
    let first = catalog.search(text).first
    #expect(first?.city == city && first?.zoneName == zone)
  }

  @Test func every_short_name_of_a_time_has_a_place() {
    for (name, zones) in OtherNames.times {
      let found = catalog.search(name, limit: 1)
      #expect(zones.contains(found.first?.zoneName ?? ""), "\(name)")
    }
  }

  @Test func survives_odd_text() {
    for text in ["", "  \n", ", ,", "'", "zzzzqq", "\0", "\u{202E}"] {
      #expect(catalog.search(text).isEmpty)
    }
    #expect(catalog.search(String(repeating: "a ", count: 100_000)).count <= 50)
    #expect(catalog.search("a").count == 50)
  }

  @Test func a_limit_does_not_change_what_stands_first() {
    for text in [
      "Georgia", "London", "Jamaica", "USA", "IST", "UTC+1", "wa", "mumb", "paris france",
    ] {
      #expect(catalog.search(text, limit: 1).first == catalog.search(text).first)
    }
  }

  @Test func gives_results_different_names() {
    for text in ["s", "san", "usa"] {
      let results = catalog.search(text)
      #expect(Set(results.map(\.id)).count == results.count)
    }
  }
}
