package import Foundation
package import HourthereCore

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

package protocol HotKeys: AnyObject {
  /// Called when a combination may have become free, or a key has moved to another place on the keyboard.
  var changed: () -> Void { get set }
  /// Calls `action` when the keys are pressed in any program, until the registration is released.
  /// Fails when the system or another program does not let go of the keys.
  func register(_ shortcut: Shortcut, action: @escaping @MainActor () -> Void)
    -> Result<HotKeyRegistration, ShortcutProblem>
  /// Calls `heard` for the next key that is pressed with `modifiers`, also when another program or the system would get
  /// it. Says why when the combination cannot be had.
  func listen(
    with modifiers: Shortcut.Modifiers,
    heard: @escaping @MainActor (UInt16, ShortcutProblem?) -> Void
  )
    -> HotKeyRegistration
}

/// A hot key that works until it is released.
package final class HotKeyRegistration {
  private var free: (@MainActor () -> Void)?

  package init(release: @escaping @MainActor () -> Void) {
    free = release
  }

  package func release() {
    free?()
    free = nil
  }
}

/// What the interface needs from the Mac.
package struct Surroundings {
  package var now: () -> Date
  package var zone: () -> TimeZone
  package var locale: () -> Locale
  package let alarm: any Alarm
  package let clipboard: any Clipboard
  package let login: any LoginItem
  package let hotKeys: any HotKeys
  /// What a key types on the keyboard in use.
  package let character: (UInt16) -> String?

  package init(
    now: @escaping () -> Date, zone: @escaping () -> TimeZone, locale: @escaping () -> Locale,
    alarm: any Alarm, clipboard: any Clipboard, login: any LoginItem,
    hotKeys: any HotKeys, character: @escaping (UInt16) -> String?
  ) {
    self.now = now
    self.zone = zone
    self.locale = locale
    self.alarm = alarm
    self.clipboard = clipboard
    self.login = login
    self.hotKeys = hotKeys
    self.character = character
  }
}
