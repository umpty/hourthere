import AppKit
import HourthereCore
import SwiftUI
import Testing

@testable import HourthereInterface

@Suite(.serialized)
struct ViewTests {
  private static let catalog = CityCatalog(locale: british)
  private static let actions = PanelActions(add: {}, settings: {}, quit: {})

  private func panel(_ desk: Desk) -> PanelController {
    let controller = PanelController(model: desk.clock, actions: Self.actions) {}
    controller.view.setFrameSize(controller.sizeThatFits(in: NSSize(width: 1000, height: 2000)))
    return controller
  }

  private func key(_ key: Int, _ modifiers: NSEvent.ModifierFlags = []) throws -> NSEvent {
    let text = String(try #require(UnicodeScalar(key)))
    return try #require(
      NSEvent.keyEvent(
        with: .keyDown, location: .zero, modifierFlags: modifiers, timestamp: 0, windowNumber: 0,
        context: nil, characters: text, charactersIgnoringModifiers: text, isARepeat: false,
        keyCode: 0))
  }

  @Test(arguments: [false, true])
  func draws_the_panel(dark: Bool) throws {
    let look = dark ? "dark" : "light"
    let desk = try Desk(places: [york, tokyo, mumbai, kathmandu])
    let window = Pictures.window(panel(desk).view, dark: dark)
    #expect(window.frame.width == Theme.Size.panel)
    try Pictures.draw(window, "panel-\(look)")
    desk.clock.quarter = 60
    desk.clock.copyAll()
    try Pictures.draw(window, "panel-chosen-\(look)")
  }

  @Test func draws_the_panel_in_its_other_states() throws {
    let empty = Pictures.window(panel(try Desk(places: [])).view)
    try Pictures.draw(empty, "panel-empty")
    let changing = try Desk(
      "2027-03-16T21:07:00Z",
      places: [york, mumbai, Place(zoneName: "Mars/Olympus", city: "Olympus Mons")]
    ) {
      $0.showsSeconds = true
      $0.hours = .twelve
    }
    changing.mac.locale = Locale(identifier: "en_US")
    changing.clock.refresh()
    try Pictures.draw(Pictures.window(panel(changing).view), "panel-changing")
    let many = (0..<20).map {
      Place(
        zoneName: "Asia/Tokyo", city: "Llanfairpwllgwyngyllgogerychwyrndrobwll \($0)",
        label: "WWWWWWWWWWWWWWWWWWWWWWWW")
    }
    let full = Pictures.window(panel(try Desk(places: many)).view)
    #expect(full.frame.height < 700)
    try Pictures.draw(full, "panel-many")
  }

  @Test(arguments: [false, true])
  func draws_the_settings(dark: Bool) throws {
    let look = dark ? "dark" : "light"
    let desk = try Desk(places: [york, tokyo.leading(with: .nothing), mumbai, kathmandu])
    let window = desk.application.settings.window
    window.appearance = NSAppearance(named: dark ? .darkAqua : .aqua)
    for page in SettingsPage.allCases {
      desk.application.settings.page = page
      #expect(desk.application.settings.page == page)
      try Pictures.draw(window, "settings-\(page.rawValue.lowercased())-\(look)")
    }
    #expect(!window.isVisible)
  }

  @Test(arguments: [("london", false), ("london", true), ("zzzz", false), ("", false)])
  func draws_the_search(text: String, dark: Bool) async throws {
    let view = NSHostingView(
      rootView: AddView(clock: try Desk().clock, catalog: Self.catalog, text: text) { _ in })
    let window = Pictures.window(view, dark: dark)
    try await Task.sleep(for: .milliseconds(200))
    try Pictures.draw(window, "add-\(text)-\(dark ? "dark" : "light")")
  }

  @Test func the_search_has_the_keyboard_at_once() async throws {
    let view = NSHostingView(
      rootView: AddView(clock: try Desk().clock, catalog: Self.catalog) { _ in })
    let window = Pictures.window(view)
    let end = Date(timeIntervalSinceNow: 60)
    while !(window.firstResponder is NSTextView), Date.now < end {
      try await Task.sleep(for: .milliseconds(20))
    }
    #expect(window.firstResponder is NSTextView)
  }

  @Test func return_adds_the_place_that_stands_first() async throws {
    var added: [String] = []
    let view = NSHostingView(
      rootView: AddView(clock: try Desk().clock, catalog: Self.catalog) { added.append($0.city) })
    let window = Pictures.window(view)
    try await wait { window.firstResponder is NSTextView }
    let editor = try #require(window.firstResponder as? NSTextView)
    editor.insertText("Islamabad", replacementRange: NSRange(location: 0, length: 0))
    try await Task.sleep(for: .milliseconds(200))
    editor.doCommand(by: #selector(NSResponder.insertNewline))
    try await wait { !added.isEmpty }
    #expect(added == ["Islamabad"])
  }

  private func wait(for isDone: () -> Bool) async throws {
    let end = Date(timeIntervalSinceNow: 60)
    while !isDone(), Date.now < end { try await Task.sleep(for: .milliseconds(20)) }
  }

  @Test func the_field_for_the_date_chooses_the_moment_at_home() async throws {
    let desk = try Desk(home: "Asia/Kathmandu")
    let window = Pictures.window(panel(desk).view)
    let field = try #require(window.contentView?.all(NSDatePicker.self).first)
    #expect(field.timeZone == desk.mac.zone)
    #expect(field.dateValue == desk.clock.now)
    field.dateValue = try moment("2027-01-05T09:15:00Z")
    field.sendAction(field.action, to: field.target)
    try await wait { desk.clock.chosen != nil }
    #expect(desk.clock.homeRow.time == "15:00")
    #expect(desk.clock.homeRow.detail == "Tue 5 Jan")
  }

  @Test func the_slider_keeps_to_the_day() throws {
    let desk = try Desk("2027-03-28T12:00:00Z")
    let window = Pictures.window(panel(desk).view)
    let slider = try #require(window.contentView?.all(SteppingSlider.self).first)
    #expect(slider.maxValue == 91)
    slider.doubleValue = 8.3
    slider.sendAction(slider.action, to: slider.target)
    #expect(desk.clock.homeRow.time == "03:00")
    slider.keyDown(with: try key(NSRightArrowFunctionKey))
    #expect(desk.clock.homeRow.time == "03:15")
    slider.keyDown(with: try key(NSLeftArrowFunctionKey, .shift))
    #expect(desk.clock.homeRow.time == "01:15")
    #expect(slider.accessibilityPerformIncrement() && slider.accessibilityPerformDecrement())
    Pictures.settle(window)
    #expect(slider.accessibilityValueDescription() == "01:15")
    #expect(slider.accessibilityLabel() == "Time here")
  }

  @Test func the_arrow_keys_belong_to_the_time_at_first() throws {
    let desk = try Desk()
    let controller = panel(desk)
    let window = Pictures.window(controller.view)
    controller.takeKeys()
    #expect(window.firstResponder === controller)
    window.firstResponder?.keyDown(with: try key(NSRightArrowFunctionKey))
    #expect(desk.clock.homeRow.time == "16:45")
  }

  @Test func the_panel_takes_keys_that_nothing_else_wants() throws {
    let desk = try Desk()
    var closed = 0
    let controller = PanelController(model: desk.clock, actions: Self.actions) { closed += 1 }
    controller.keyDown(with: try key(NSRightArrowFunctionKey))
    #expect(desk.clock.homeRow.time == "16:45")
    controller.keyDown(with: try key(NSRightArrowFunctionKey, .shift))
    #expect(desk.clock.homeRow.time == "17:45")
    controller.copy(nil)
    #expect(desk.mac.clipboard?.hasPrefix("17:45 Amsterdam") == true)
    controller.cancelOperation(nil)
    #expect(closed == 1)
  }

  @Test func draws_the_face_as_a_template() throws {
    let image = Face.image
    #expect(image.isTemplate)
    let view = NSImageView(image: image)
    view.setFrameSize(NSSize(width: 18, height: 16))
    try Pictures.draw(Pictures.window(view), "face")
  }

  @Test func raises_the_day_mark_to_the_height_of_the_time() throws {
    let text = try Desk(places: [york, tokyo]).clock.menuBar
    #expect(text.attributed.string == "NYC 10:30\u{2003}Tokyo 00:30+1")
    let runs = AttributedString(text.attributed).runs
    #expect(runs.count == 2)
    #expect(runs.allSatisfy { $0.appKit.foregroundColor == nil })
    #expect(runs.first?.appKit.baselineOffset == nil)
    #expect(try #require(runs.map(\.appKit.baselineOffset).last ?? nil) > 2)
  }

  /// `HOURTHERE_SOAK` is the number of minutes. The panel and the settings are drawn all the time and never shown.
  @Test(.enabled(if: ProcessInfo.processInfo.environment["HOURTHERE_SOAK"] != nil))
  func memory_stays_flat_with_everything_going_on() throws {
    let text = ProcessInfo.processInfo.environment["HOURTHERE_SOAK"] ?? ""
    let minutes = try #require(Double(text))
    let names = TimeZone.knownTimeZoneIdentifiers.prefix(10)
    let desk = try Desk(places: names.map { Place(zoneName: $0, city: Words.city(ofZone: $0)) }) {
      $0.showsSeconds = true
    }
    desk.clock.isPanelOpen = true
    let window = Pictures.window(panel(desk).view)
    let settings = desk.application.settings.window
    let bar = NSButton(title: "", target: nil, action: nil)
    let start = Date.now
    var nextReport = start
    var step = 0
    var early: UInt64 = 0
    var last: UInt64 = 0
    while Date.now < start.addingTimeInterval(minutes * 60) {
      autoreleasepool {
        desk.mac.pass(1)
        step += 1
        if step % 20 < 10 { desk.clock.move(byQuarters: 1) } else { desk.clock.returnToNow() }
        bar.attributedTitle = desk.clock.menuBar.attributed
        for each in [window, settings] {
          each.contentView?.layoutSubtreeIfNeeded()
          each.contentView?.displayIfNeeded()
        }
        for _ in 0..<4 { RunLoop.main.run(mode: .default, before: .distantPast) }
      }
      guard Date.now >= nextReport else { continue }
      last = Usage.bytes
      if Date.now > start.addingTimeInterval(minutes * 12) { if early == 0 { early = last } }
      let passed = Int(Date.now.timeIntervalSince(start))
      print(
        "soak \(passed) s, \(step) seconds shown, \(last / 1_000_000) MB, \(Usage.seconds) s of processor time"
      )
      nextReport = nextReport.addingTimeInterval(minutes * 6)
    }
    #expect(last < early + early / 5)
  }

  @Test(arguments: [false, true])
  func draws_the_menu_bar(dark: Bool) throws {
    let choices: [(String, [Place])] = [
      ("names", [york, tokyo]),
      ("only-time", [york, tokyo, mumbai, kathmandu].map { $0.leading(with: .nothing) }),
      ("mixed", [york, tokyo.leading(with: .nothing), kathmandu]),
    ]
    for (name, places) in choices {
      var shown = places
      for index in shown.indices { shown[index].isInMenuBar = true }
      let label = NSTextField(
        labelWithAttributedString: try Desk(places: shown).clock.menuBar.attributed)
      label.textColor = .labelColor
      let window = Pictures.window(label, dark: dark)
      #expect(window.frame.width > 40)
      try Pictures.draw(window, "bar-\(name)-\(dark ? "dark" : "light")")
    }
  }

  @Test func the_panel_keeps_the_name_of_a_clock_without_one() throws {
    let desk = try Desk(places: [tokyo.leading(with: .nothing)])
    #expect(desk.clock.menuBar.title == "00:30+1")
    #expect(desk.clock.rows.first?.place.title == "Tokyo")
    #expect(desk.clock.menuBar.spoken == "Tokyo, 00:30, tomorrow")
  }

  @Test func knows_whether_the_symbol_is_in_a_menu_bar() {
    let screens = [
      NSRect(x: 0, y: 0, width: 1440, height: 900),
      NSRect(x: 1440, y: -200, width: 1920, height: 1080),
    ]
    func isIn(_ x: CGFloat, _ y: CGFloat) -> Bool {
      Panel.isInMenuBar(NSRect(x: x, y: y, width: 120, height: 24), of: screens)
    }
    #expect(isIn(900, 876) && isIn(2000, 856) && isIn(900, 870))
    #expect(!isIn(900, -24) && !isIn(900, 0) && !isIn(-120, 876) && !isIn(1400, 876))
  }

  @Test func closing_the_settings_leaves_the_dock() throws {
    let application = try Desk().application
    var presence: [Bool] = []
    application.presenceChanged = { presence.append($0) }
    application.settings.windowWillClose(Notification(name: NSWindow.willCloseNotification))
    #expect(presence == [false])
  }

  @Test func has_the_shortcuts_of_every_program() {
    let target = NSObject()
    let main = Menus.main(settings: target, #selector(NSText.copy(_:)))
    let keys = main.items.flatMap { $0.submenu?.items ?? [] }.map(\.keyEquivalent)
    #expect(Set([",", "q", "z", "Z", "x", "c", "v", "a", "w"]).isSubset(of: keys))
  }
}
