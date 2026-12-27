import Foundation
import HourthereCore
import HourthereInterface
import Testing

func moment(_ text: String) throws -> Date { try Date(text, strategy: .iso8601) }

final class MemoryStorage: PreferencesStorage {
  private nonisolated(unsafe) var values: [String: Any] = [:]
  nonisolated func object(forKey key: String) -> Any? { unsafe values[key] }
  nonisolated func set(_ value: Any?, forKey key: String) { unsafe values[key] = value }
}

/// A clock, an alarm and a clipboard that only do what a test says.
final class FakeMac: Alarm, Clipboard, LoginItem {
  var now: Date
  var zone: TimeZone
  var locale = british
  private(set) var planned: (date: Date, action: @MainActor () -> Void)?
  private(set) var wakes = 0
  var clipboard: String?
  var refusesClipboard = false
  var state = LoginState.off
  var refusal: LoginState?
  var hasOpenedSettings = false

  init(_ now: Date, _ zone: String) throws {
    self.now = now
    self.zone = try #require(TimeZone(identifier: zone))
  }

  func set(for date: Date, _ action: @escaping @MainActor () -> Void) { planned = (date, action) }
  func cancel() { planned = nil }

  func write(_ text: String) -> Bool {
    guard !refusesClipboard else { return false }
    clipboard = text
    return true
  }

  func setEnabled(_ isEnabled: Bool) throws {
    if let refusal {
      state = refusal
      throw CocoaError(.executableNotLoadable)
    }
    state = isEnabled ? .on : .off
  }

  func openSettings() { hasOpenedSettings = true }

  /// Lets the time pass, with every wake that was planned.
  func pass(_ seconds: TimeInterval) {
    let end = now.addingTimeInterval(seconds)
    while let next = planned, next.date <= end {
      now = next.date
      planned = nil
      wakes += 1
      next.action()
    }
    now = end
  }

  var surroundings: Surroundings {
    Surroundings(
      now: { self.now }, zone: { self.zone }, locale: { self.locale }, alarm: self,
      clipboard: self, login: self)
  }
}

let british = Locale(identifier: "en_GB")
let york = Place(
  zoneName: "America/New_York", city: "New York", area: "New York, United States", label: "NYC")
let tokyo = Place(zoneName: "Asia/Tokyo", city: "Tokyo", area: "Japan")
let mumbai = Place(zoneName: "Asia/Kolkata", city: "Mumbai", area: "India", isInMenuBar: false)
let kathmandu = Place(
  zoneName: "Asia/Kathmandu", city: "Kathmandu", area: "Nepal", label: "Support night shift")

struct Desk {
  let mac: FakeMac
  let application: Application
  var clock: ClockModel { application.clock }
  var store: PreferencesStore { clock.store }

  init(
    _ date: String = "2026-12-27T15:30:10Z", home: String = "Europe/Amsterdam",
    places: [Place] = [york, tokyo, mumbai], change: (inout Preferences) -> Void = { _ in }
  ) throws {
    mac = try FakeMac(try moment(date), home)
    let storage = MemoryStorage()
    PreferencesStore(storage: storage).update {
      $0.places = places
      change(&$0)
    }
    application = Application(storage: storage, around: mac.surroundings)
    application.clock.refresh()
  }
}
