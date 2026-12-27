package import Foundation

/// Calls once at a moment on the clock of the system, also when that clock is changed or the Mac slept.
package protocol Alarm: AnyObject {
  func set(for date: Date, _ action: @escaping @MainActor () -> Void)
  func cancel()
}

package protocol Clipboard: AnyObject {
  /// Whether the text is there now.
  func write(_ text: String) -> Bool
}

package enum LoginState: Sendable {
  case off
  case on
  /// The user switched it off in System Settings, and only that turns it on again.
  case refused
}

package protocol LoginItem: AnyObject {
  var state: LoginState { get }
  func setEnabled(_ isEnabled: Bool) throws
  func openSettings()
}

/// What the interface needs from the Mac.
package struct Surroundings {
  package var now: () -> Date
  package var zone: () -> TimeZone
  package var locale: () -> Locale
  package let alarm: any Alarm
  package let clipboard: any Clipboard
  package let login: any LoginItem

  package init(
    now: @escaping () -> Date, zone: @escaping () -> TimeZone, locale: @escaping () -> Locale,
    alarm: any Alarm, clipboard: any Clipboard, login: any LoginItem
  ) {
    self.now = now
    self.zone = zone
    self.locale = locale
    self.alarm = alarm
    self.clipboard = clipboard
    self.login = login
  }
}
