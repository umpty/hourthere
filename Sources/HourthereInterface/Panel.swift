package import AppKit
package import SwiftUI

/// The panel below the menu bar.
package final class Panel: NSObject, NSPopoverDelegate {
  private let popover = NSPopover()
  private let model: ClockModel
  private let actions: PanelActions
  private weak var button: NSStatusBarButton?
  /// Where the panel hangs while macOS has no room for the symbol, or no menu bar on the screen.
  private lazy var stand = PanelStand()
  /// The click that closed the panel. On the symbol the same click asks to open it again.
  private var closingClick: TimeInterval?

  package init(model: ClockModel, actions: PanelActions) {
    self.model = model
    self.actions = actions
    super.init()
    popover.behavior = .transient
    popover.animates = false
    popover.delegate = self
  }

  package var isShown: Bool { popover.isShown }

  package func toggle(at button: NSStatusBarButton, click: TimeInterval?) {
    defer { closingClick = nil }
    if popover.isShown { return close() }
    if let click, click == closingClick { return }
    self.button = button
    model.isPanelOpen = true
    let controller = PanelController(model: model, actions: actions) { [weak self] in self?.close()
    }
    popover.contentViewController = controller
    NSApp.activate()
    let isSeen =
      button.host.map {
        $0.occlusionState.contains(.visible)
          && Self.isInMenuBar($0.frame, of: NSScreen.screens.map(\.frame))
      } ?? false
    let anchor = isSeen ? button : stand.putUp()
    popover.show(relativeTo: anchor.bounds, of: anchor, preferredEdge: .minY)
    controller.takeKeys()
    // The button takes its highlight away when the click ends.
    Task { if popover.isShown { button.highlight(true) } }
  }

  /// macOS 27 puts a symbol without room below the screen and calls it visible.
  package static func isInMenuBar(_ symbol: NSRect, of screens: [NSRect]) -> Bool {
    screens.contains {
      $0.minX <= symbol.minX && symbol.maxX <= $0.maxX
        && abs($0.maxY - symbol.maxY) <= Theme.Space.small
    }
  }

  package func close() { popover.performClose(nil) }

  package func popoverDidClose(_ notification: Notification) {
    closingClick = NSApp.currentEvent.flatMap {
      [.leftMouseDown, .rightMouseDown].contains($0.type) ? $0.timestamp : nil
    }
    button?.highlight(false)
    stand.takeDown()
    // A panel that nobody sees would be made again at every tick.
    popover.contentViewController = nil
    model.isPanelOpen = false
  }
}

/// A place without a face at the top of the screen in use, below the menu bar and at its right end.
private final class PanelStand {
  private let window = NSPanel(
    contentRect: NSRect(origin: .zero, size: Theme.Size.stand),
    styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: true)

  init() {
    window.isReleasedWhenClosed = false
    window.isOpaque = false
    window.backgroundColor = .clear
    window.ignoresMouseEvents = true
    window.level = .statusBar
    window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
  }

  func putUp() -> NSView {
    let area = (NSScreen.main ?? NSScreen.screens.first)?.visibleFrame ?? .zero
    window.setFrameOrigin(
      NSPoint(x: area.maxX - Theme.Size.widePanel / 2 - Theme.Space.large, y: area.maxY))
    window.orderFrontRegardless()
    return window.contentView ?? NSView()
  }

  func takeDown() { window.orderOut(nil) }
}

/// Takes the keys that no control in the panel wanted.
package final class PanelController: NSHostingController<PanelView> {
  private let model: ClockModel
  private let close: () -> Void

  package init(model: ClockModel, actions: PanelActions, close: @escaping () -> Void) {
    self.model = model
    self.close = close
    super.init(rootView: PanelView(model: model, actions: actions))
    sizingOptions = .preferredContentSize
  }

  @available(*, unavailable)
  package required init?(coder: NSCoder) { nil }

  package override var acceptsFirstResponder: Bool { true }

  /// Without this the date gets the arrow keys first.
  package func takeKeys() {
    view.host?.makeKey()
    view.host?.makeFirstResponder(self)
  }

  package override func keyDown(with event: NSEvent) {
    guard let count = event.quarters, !model.rows.isEmpty else {
      return super.keyDown(with: event)
    }
    model.move(byQuarters: count)
  }

  package override func cancelOperation(_ sender: Any?) { close() }

  @objc package func copy(_ sender: Any?) { model.copyAll() }
}

extension NSView {
  /// The window that holds this view.
  package var host: NSWindow? {
    // SAFETY: AppKit clears the property before the window goes away, and all of this happens on the main thread.
    unsafe window
  }
}
