import AppKit
import HourthereCore
import HourthereInterface
import HourthereSystem

final class ApplicationDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
  private let application = Application(
    storage: UserDefaults.standard,
    around: Surroundings(
      now: { Date() }, zone: { .autoupdatingCurrent }, locale: { .autoupdatingCurrent },
      alarm: WallAlarm(), clipboard: SystemClipboard(pasteboard: .general),
      login: SystemLoginItem()))
  private var statusItem: NSStatusItem?
  private var events: SystemEvents?

  func applicationDidFinishLaunching(_ notification: Notification) {
    endOtherCopies()
    NSApp.mainMenu = Menus.main(settings: self, #selector(showSettings))
    let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    item.button?.target = self
    item.button?.action = #selector(pressed)
    item.button?.sendAction(on: [.leftMouseDown, .rightMouseDown])
    statusItem = item
    let clock = application.clock
    clock.menuBarChanged = { [weak self] in self?.show($0) }
    events = SystemEvents(
      center: .default, workspace: NSWorkspace.shared.notificationCenter,
      changed: { clock.refresh() }, displaySlept: { clock.isDisplayAsleep = $0 })
    show(clock.menuBar)
    application.presenceChanged = { NSApp.setActivationPolicy($0 ? .regular : .accessory) }
    application.start()
  }

  func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool
  {
    application.showSettings(nil)
    return false
  }

  private func show(_ text: MenuBarText) {
    guard let button = statusItem?.button else { return }
    let isEmpty = text.title.isEmpty
    if isEmpty != (button.image != nil) { button.image = isEmpty ? Face.image : nil }
    button.attributedTitle = text.attributed
    button.setAccessibilityLabel(isEmpty ? "Hourthere" : text.spoken)
  }

  @objc private func pressed(_ button: NSStatusBarButton) {
    let event = NSApp.currentEvent
    let wantsMenu =
      event?.type == .rightMouseDown || event?.modifierFlags.contains(.control) == true
    guard wantsMenu else { return application.panel.toggle(at: button, click: event?.timestamp) }
    if application.panel.isShown { application.panel.close() }
    // With a menu the item opens it on every click, so it only has one while it is open.
    let menu = Menus.symbol(settings: self, #selector(showSettings))
    menu.delegate = self
    statusItem?.menu = menu
    button.performClick(nil)
  }

  func menuDidClose(_ menu: NSMenu) { statusItem?.menu = nil }

  @objc private func showSettings() { application.showSettings(nil) }

  /// The copy that was opened last stays, so that a new version takes over from the old one.
  private func endOtherCopies() {
    let copies = NSRunningApplication.runningApplications(
      withBundleIdentifier: Bundle.main.bundleIdentifier ?? "")
    for copy in copies where copy.processIdentifier != getpid() { copy.terminate() }
  }
}
