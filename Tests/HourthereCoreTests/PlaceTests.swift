import Foundation
import Testing

@testable import HourthereCore

struct PlaceTests {
  @Test func uses_the_city_without_an_own_label() {
    let place = Place(zoneName: "Asia/Tokyo", city: "Tokyo", area: "Japan")
    #expect(place.title == "Tokyo")
    #expect(place.labelled("  ").title == "Tokyo")
    #expect(place.labelled("Osaka").title == "Osaka")
    #expect(place.fullName == "Tokyo, Japan")
  }

  @Test func keeps_a_label_on_one_short_line() {
    let place = Place(zoneName: "UTC", city: "UTC")
    #expect(place.labelled("a\nb\tc").label == "a b c")
    #expect(place.labelled("\u{202E}abc\u{200B}").label == "abc")
    #expect(place.labelled(String(repeating: "x", count: 5000)).label.count == Place.longestLabel)
    let family = "\u{1F468}\u{200D}\u{1F469}\u{200D}\u{1F467}"
    #expect(place.labelled(family).label == family)
  }

  @Test(arguments: ["", "Mars/Olympus", "../../etc/passwd", "Europe/Amsterdam\u{0}"])
  func does_not_guess_an_unknown_zone(name: String) {
    #expect(Place(zoneName: name, city: "Somewhere").zone == nil)
  }
}

struct CityCatalogTests {
  private let catalog = CityCatalog(locale: Locale(identifier: "en_GB"))

  @Test(arguments: [
    ("mumb", "Mumbai", "Asia/Kolkata"), ("Bombay", "Mumbai", "Asia/Kolkata"),
    ("são paulo", "São Paulo", "America/Sao_Paulo"),
    ("SAO PAULO", "São Paulo", "America/Sao_Paulo"),
    ("new york", "New York", "America/New_York"), ("NYC", "New York", "America/New_York"),
    ("san francisco", "San Francisco", "America/Los_Angeles"),
    ("portland, or", "Portland", "America/Los_Angeles"),
    ("kathmandu", "Kathmandu", "Asia/Kathmandu"), ("kolkata", "Kolkata", "Asia/Kolkata"),
    ("japan", "Tokyo", "Asia/Tokyo"), ("utc", "UTC", "UTC"), ("GMT", "UTC", "UTC"),
    ("Europe/Amsterdam", "Amsterdam", "Europe/Amsterdam"),
    ("chatham", "Chatham", "Pacific/Chatham"),
    ("lord howe", "Lord Howe", "Australia/Lord_Howe"), ("kiev", "Kyiv", "Europe/Kyiv"),
    ("London", "London", "Europe/London"), ("Beijing", "Beijing", "Asia/Shanghai"),
    ("Hyderabad, India", "Hyderabad", "Asia/Kolkata"),
  ])
  func finds(text: String, city: String, zone: String) {
    let first = catalog.search(text).first
    #expect(first?.city == city)
    #expect(first?.zoneName == zone)
  }

  @Test func tells_cities_with_one_name_apart() {
    let londons = catalog.search("london").filter { $0.city == "London" }
    #expect(londons.map(\.area) == ["United Kingdom", "Ontario, Canada"])
  }

  @Test func finds_every_zone_of_macos() {
    let missing = TimeZone.knownTimeZoneIdentifiers.filter { name in
      name.contains("/") && catalog.search(name).first?.zoneName != name
    }
    #expect(missing.isEmpty)
  }

  @Test func survives_odd_text() {
    #expect(catalog.search("").isEmpty)
    #expect(catalog.search("  \n").isEmpty)
    #expect(catalog.search("zzzzqq").isEmpty)
    #expect(catalog.search(", ,").isEmpty)
    #expect(catalog.search(String(repeating: "a ", count: 100_000)).count <= 50)
    #expect(catalog.search("a").count == 50)
  }

  @Test func gives_results_different_names() {
    let results = catalog.search("s")
    #expect(Set(results.map(\.id)).count == results.count)
  }
}

final class MemoryStorage: PreferencesStorage {
  var values: [String: Any] = [:]
  func object(forKey key: String) -> Any? { values[key] }
  func set(_ value: Any?, forKey key: String) { values[key] = value }
}

@MainActor
struct PreferencesTests {
  private let storage = MemoryStorage()
  private let tokyo = Place(
    zoneName: "Asia/Tokyo", city: "Tokyo", area: "Japan", label: "Osaka", isInMenuBar: false)

  @Test func remembers_everything() {
    let store = PreferencesStore(storage: storage)
    #expect(store.isNew)
    var changes = 0
    store.changed = { changes += 1 }
    store.update {
      $0.places = [tokyo]
      $0.hours = .twelve
      $0.showsSeconds = true
      $0.date = .full
    }
    store.update { $0.showsSeconds = true }
    #expect(changes == 1)
    let again = PreferencesStore(storage: storage)
    #expect(again.current == store.current)
    #expect(!again.isNew)
  }

  @Test func remembers_that_there_is_no_place() {
    let store = PreferencesStore(storage: storage)
    store.update { $0.places = [tokyo] }
    store.update { $0.places = [] }
    #expect(!PreferencesStore(storage: storage).isNew)
  }

  @Test func a_place_that_cannot_be_read_does_not_take_the_others_with_it() throws {
    let good = try #require(String(data: JSONEncoder().encode(tokyo), encoding: .utf8))
    let stored = Data("[{\"zoneName\": 5}, \(good), \(good), null]".utf8)
    storage.values["places"] = stored
    #expect(PreferencesStore(storage: storage).current.places == [tokyo])
    #expect(storage.values["unreadablePlaces"] as? Data == stored)
  }

  @Test func falls_back_for_each_value_alone() {
    storage.values = [
      "places": "text", "hours": "thirteen", "date": "weekday", "showsSeconds": "yes",
    ]
    let store = PreferencesStore(storage: storage)
    var expected = Preferences()
    expected.date = .weekday
    #expect(store.current == expected)
    #expect(storage.values["unreadablePlaces"] as? String == "text")
  }

  @Test func reads_what_the_first_version_wrote() {
    let first =
      #"[{"id":"6A5B5E0C-1111-4222-8333-444455556666","zoneName":"Asia/Tokyo","city":"Tokyo","area":"Japan","label":"Osaka","isInMenuBar":false}]"#
    storage.values["places"] = Data(first.utf8)
    let places = PreferencesStore(storage: storage).current.places
    #expect(places.map(\.title) == ["Osaka"])
    #expect(storage.values["unreadablePlaces"] == nil)
  }

  @Test func has_an_end() {
    let store = PreferencesStore(storage: storage)
    store.update { $0.places = (0..<500).map { Place(zoneName: "UTC", city: "\($0)") } }
    #expect(store.current.places.count == PreferencesStore.mostPlaces)
  }
}
