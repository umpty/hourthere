package import AppKit
package import HourthereInterface
import ServiceManagement

package final class SystemClipboard: Clipboard {
  private let pasteboard: NSPasteboard

  package init(pasteboard: NSPasteboard) { self.pasteboard = pasteboard }

  package func write(_ text: String) -> Bool {
    pasteboard.clearContents()
    return pasteboard.setString(text, forType: .string)
      && pasteboard.string(forType: .string) == text
  }
}

package final class SystemLoginItem: LoginItem {
  package init() {}

  package var state: LoginState {
    switch SMAppService.mainApp.status {
    case .enabled: .on
    case .requiresApproval: .refused
    default: .off
    }
  }

  package func setEnabled(_ isEnabled: Bool) throws {
    if isEnabled {
      try SMAppService.mainApp.register()
    } else {
      try SMAppService.mainApp.unregister()
    }
  }

  package func openSettings() { SMAppService.openSystemSettingsLoginItems() }
}

/// Everything after which the clock can read differently before the next tick.
package final class SystemEvents: NSObject {
  private let changed: () -> Void
  private let displaySlept: (Bool) -> Void

  package init(
    center: NotificationCenter, workspace: NotificationCenter, changed: @escaping () -> Void,
    displaySlept: @escaping (Bool) -> Void
  ) {
    self.changed = changed
    self.displaySlept = displaySlept
    super.init()
    for name in [.NSSystemClockDidChange, NSLocale.currentLocaleDidChangeNotification] {
      center.addObserver(self, selector: #selector(change), name: name, object: nil)
    }
    center.addObserver(
      self, selector: #selector(zoneChanged), name: .NSSystemTimeZoneDidChange, object: nil)
    workspace.addObserver(
      self, selector: #selector(change), name: NSWorkspace.didWakeNotification, object: nil)
    workspace.addObserver(
      self, selector: #selector(sleep), name: NSWorkspace.screensDidSleepNotification, object: nil)
    workspace.addObserver(
      self, selector: #selector(wake), name: NSWorkspace.screensDidWakeNotification, object: nil)
  }

  // The clock and the locale can be announced from any thread.
  @objc nonisolated private func change() { Task { @MainActor in changed() } }

  @objc nonisolated private func zoneChanged() {
    NSTimeZone.resetSystemTimeZone()
    Task { @MainActor in changed() }
  }

  @objc private func sleep() { displaySlept(true) }

  @objc private func wake() { displaySlept(false) }
}
