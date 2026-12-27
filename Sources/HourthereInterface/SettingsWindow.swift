package import AppKit
import SwiftUI

package enum SettingsPage: String, CaseIterable, Sendable {
  case places = "Places"
  case general = "General"

  var symbol: String {
    switch self {
    case .places: "globe"
    case .general: "gearshape"
    }
  }
}

package final class SettingsWindow: NSObject, NSWindowDelegate {
  private static let mostAttempts = 40

  package let window: NSWindow
  private let tabs = NSTabViewController()
  private let adding = Adding()
  private let places: PlacesModel
  private let login: LoginModel
  private let presenceChanged: (Bool) -> Void
  private let askForFront: () -> Void
  private var isComing = false

  package init(
    clock: ClockModel, login: LoginModel, shortcut: ShortcutModel,
    presenceChanged: @escaping (Bool) -> Void,
    askForFront: @escaping () -> Void
  ) {
    self.askForFront = askForFront
    self.presenceChanged = presenceChanged
    places = PlacesModel(clock: clock)
    self.login = login
    tabs.tabStyle = .toolbar
    for page in SettingsPage.allCases {
      let content =
        switch page {
        case .places:
          NSHostingController(rootView: AnyView(PlacesView(model: places, adding: adding)))
        case .general:
          NSHostingController(
            rootView: AnyView(GeneralView(clock: clock, login: login, shortcut: shortcut)))
        }
      content.sizingOptions = .preferredContentSize
      content.title = page.rawValue
      let item = NSTabViewItem(viewController: content)
      item.label = page.rawValue
      item.image = NSImage(systemSymbolName: page.symbol, accessibilityDescription: nil)
      tabs.addTabViewItem(item)
    }
    window = NSWindow(contentViewController: tabs)
    window.styleMask = [.titled, .closable]
    window.isReleasedWhenClosed = false
    window.toolbarStyle = .preference
    super.init()
    window.delegate = self
  }

  package var page: SettingsPage {
    get { SettingsPage.allCases[tabs.selectedTabViewItemIndex] }
    set { tabs.selectedTabViewItemIndex = SettingsPage.allCases.firstIndex(of: newValue) ?? 0 }
  }

  package func pageView(_ page: SettingsPage) -> NSView {
    tabs.tabViewItems[SettingsPage.allCases.firstIndex(of: page) ?? 0].viewController?.view
      ?? NSView()
  }

  package func show(_ page: SettingsPage?, addsPlace: Bool = false) {
    login.refresh()
    if let page { self.page = page }
    // The request to be in front comes back as a request to open. The keyboard stays with the search then.
    if !addsPlace, window.isVisible, isComing || adding.isOpen { return }
    if !window.isVisible { window.center() }
    presenceChanged(true)
    NSApp.activate()
    window.makeKeyAndOrderFront(nil)
    window.orderFrontRegardless()
    Task {
      await comeToFront()
      // The search only gets the keyboard in a window that has it.
      if addsPlace { adding.isOpen = true }
    }
  }

  /// macOS turns the request of a program without a place in the Dock down when it has just started. The system is asked
  /// to open the program once more then, which it does in front.
  private func comeToFront() async {
    guard !isComing else { return }
    isComing = true
    defer { isComing = false }
    try? await Task.sleep(for: Theme.Duration.attempt)
    if !NSApp.isActive { askForFront() }
    for _ in 0..<Self.mostAttempts where window.isVisible && !NSApp.isActive {
      try? await Task.sleep(for: Theme.Duration.attempt)
    }
    if window.isVisible { window.makeKey() }
  }

  package func windowWillReturnUndoManager(_ window: NSWindow) -> UndoManager? { places.undo }

  package func windowWillClose(_ notification: Notification) {
    adding.isOpen = false
    presenceChanged(false)
  }

  package func windowDidBecomeKey(_ notification: Notification) { login.refresh() }
}
