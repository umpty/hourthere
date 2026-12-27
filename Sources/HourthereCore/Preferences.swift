package import Foundation

package struct Preferences: Sendable, Equatable {
  package var places: [Place] = []
  package var hours = Hours.system
  package var showsSeconds = false
  package var date = DateDetail.off
  /// Opens the panel from every program.
  package var shortcut: Shortcut?

  package init() {}
}

/// Where preferences are kept. For the application these are the defaults of the user.
package protocol PreferencesStorage: AnyObject {
  func object(forKey key: String) -> Any?
  func set(_ value: Any?, forKey key: String)
}

extension UserDefaults: PreferencesStorage {}

/// Keeps each preference under its own key, so that one that cannot be read does not take the others with it.
@MainActor
package final class PreferencesStore {
  package static let mostPlaces = 100

  private enum Key {
    static let places = "places"
    static let unreadablePlaces = "unreadablePlaces"
    static let hours = "hours"
    static let showsSeconds = "showsSeconds"
    static let date = "date"
    static let shortcut = "shortcut"
  }

  /// One place, or nothing when it cannot be read.
  private struct Readable: Decodable {
    let place: Place?
    init(from decoder: any Decoder) throws { place = try? Place(from: decoder) }
  }

  private let storage: any PreferencesStorage
  package var changed: () -> Void = {}
  package private(set) var current: Preferences

  /// Whether nothing was ever chosen.
  package var isNew: Bool { storage.object(forKey: Key.places) == nil }

  package init(storage: any PreferencesStorage) {
    self.storage = storage
    var result = Preferences()
    if let stored = storage.object(forKey: Key.places) {
      let read = (stored as? Data).flatMap { try? JSONDecoder().decode([Readable].self, from: $0) }
      var seen: Set<UUID> = []
      let places = (read ?? []).compactMap(\.place).filter { seen.insert($0.id).inserted }
      result.places = Array(places.prefix(Self.mostPlaces))
      // The next change writes over what could not be read, so that is kept apart.
      if result.places.count != read?.count { storage.set(stored, forKey: Key.unreadablePlaces) }
    }
    func choice<Value: RawRepresentable<String>>(_ key: String) -> Value? {
      (storage.object(forKey: key) as? String).flatMap { Value(rawValue: $0) }
    }
    result.hours = choice(Key.hours) ?? result.hours
    result.date = choice(Key.date) ?? result.date
    result.showsSeconds = storage.object(forKey: Key.showsSeconds) as? Bool ?? result.showsSeconds
    let shortcut = (storage.object(forKey: Key.shortcut) as? Data).flatMap {
      try? JSONDecoder().decode(Shortcut.self, from: $0)
    }
    result.shortcut = shortcut.flatMap { $0.isUsable ? $0 : nil }
    current = result
  }

  package func update(_ change: (inout Preferences) -> Void) {
    var next = current
    change(&next)
    next.places = Array(next.places.prefix(Self.mostPlaces))
    guard next != current else { return }
    if next.places != current.places, let data = try? JSONEncoder().encode(next.places) {
      storage.set(data, forKey: Key.places)
    }
    storage.set(next.hours.rawValue, forKey: Key.hours)
    storage.set(next.date.rawValue, forKey: Key.date)
    storage.set(next.showsSeconds, forKey: Key.showsSeconds)
    storage.set(next.shortcut.flatMap { try? JSONEncoder().encode($0) }, forKey: Key.shortcut)
    current = next
    changed()
  }
}
