package import AppKit
package import SwiftUI

/// The panel below the menu bar.
package final class Panel: NSObject, NSPopoverDelegate {
  private let popover = NSPopover()
  private let model: ClockModel
  private weak var button: NSStatusBarButton?
  /// The click that closed the panel. On the symbol the same click asks to open it again.
  private var closingClick: TimeInterval?

  package init(model: ClockModel, actions: PanelActions) {
    self.model = model
    super.init()
    popover.behavior = .transient
    popover.animates = false
    popover.delegate = self
    popover.contentViewController = PanelController(model: model, actions: actions) {
      [weak self] in self?.close()
    }
  }

  package var isShown: Bool { popover.isShown }

  package func toggle(at button: NSStatusBarButton, click: TimeInterval?) {
    defer { closingClick = nil }
    if popover.isShown { return close() }
    if let click, click == closingClick { return }
    self.button = button
    model.isPanelOpen = true
    NSApp.activate()
    popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
    popover.contentViewController?.view.host?.makeKey()
    // The button takes its highlight away when the click ends.
    Task { if popover.isShown { button.highlight(true) } }
  }

  package func close() { popover.performClose(nil) }

  package func popoverDidClose(_ notification: Notification) {
    closingClick = NSApp.currentEvent.flatMap { $0.type == .leftMouseDown ? $0.timestamp : nil }
    button?.highlight(false)
    model.isPanelOpen = false
  }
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
