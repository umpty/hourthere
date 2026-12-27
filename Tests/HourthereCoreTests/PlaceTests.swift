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

  @Test func always_says_which_clock_it_is_outside_the_menu_bar() {
    let place = Place(zoneName: "Asia/Tokyo", city: "Tokyo", label: "Office")
    #expect(place.lead == .own && place.menuBarLead == "Office")
    #expect(place.spokenName == "Office, Tokyo")
    let plain = place.leading(with: .nothing)
    #expect(plain.title == "Tokyo" && plain.menuBarLead == nil && plain.spokenName == "Tokyo")
    #expect(place.leading(with: .name).menuBarLead == "Tokyo")
    #expect(plain.leading(with: .own).menuBarLead == "Office")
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
      $0.shortcut = Shortcut(keyCode: 17, character: "t", modifiers: [.control, .option])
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

  @Test func a_key_that_people_type_with_is_no_shortcut() throws {
    let letter = Shortcut(keyCode: 17, character: "t", modifiers: .shift)
    storage.values["shortcut"] = try JSONEncoder().encode(letter)
    #expect(PreferencesStore(storage: storage).current.shortcut == nil)
  }

  @Test func reads_what_the_first_version_wrote() {
    let first =
      #"[{"id":"6A5B5E0C-1111-4222-8333-444455556666","zoneName":"Asia/Tokyo","city":"Tokyo","area":"Japan","label":"Osaka","isInMenuBar":false}]"#
    storage.values["places"] = Data(first.utf8)
    let places = PreferencesStore(storage: storage).current.places
    #expect(places.map(\.title) == ["Osaka"])
    #expect(places.map(\.menuBarLead) == ["Osaka"])
    #expect(storage.values["unreadablePlaces"] == nil)
  }

  /// The second package had an own label or none, and none meant the name.
  @Test func takes_over_the_labels_of_before_there_was_a_choice() {
    func stored(_ label: String) -> String {
      #"{"id":"\#(UUID())","zoneName":"Asia/Tokyo","city":"Tokyo","area":"Japan","label":"\#(label)","isInMenuBar":true}"#
    }
    storage.values["places"] = Data("[\(stored("")),\(stored("NYC")),\(stored("  "))]".utf8)
    let store = PreferencesStore(storage: storage)
    #expect(store.current.places.map(\.menuBarLead) == ["Tokyo", "NYC", "Tokyo"])
    store.update { $0.places[1] = $0.places[1].leading(with: .nothing) }
    let again = PreferencesStore(storage: storage).current.places
    #expect(again.map(\.menuBarLead) == ["Tokyo", nil, "Tokyo"])
    #expect(storage.values["unreadablePlaces"] == nil)
  }

  @Test func a_choice_of_a_newer_version_does_not_lose_the_place() {
    let newer =
      #"[{"id":"\#(UUID())","zoneName":"Asia/Tokyo","city":"Tokyo","lead":"flag"},{"id":"\#(UUID())","zoneName":"UTC","city":"UTC","lead":7}]"#
    storage.values["places"] = Data(newer.utf8)
    let places = PreferencesStore(storage: storage).current.places
    #expect(places.map(\.menuBarLead) == ["Tokyo", "UTC"])
  }

  @Test func has_an_end() {
    let store = PreferencesStore(storage: storage)
    store.update { $0.places = (0..<500).map { Place(zoneName: "UTC", city: "\($0)") } }
    #expect(store.current.places.count == PreferencesStore.mostPlaces)
  }
}
