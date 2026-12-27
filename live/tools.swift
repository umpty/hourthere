import AppKit
import Foundation

let identifier = "io.github.umpty.hourthere"
let out = URL(filePath: CommandLine.arguments[1])
let isDark = CommandLine.arguments[1].hasSuffix("dark")
var failures = 0

func check(_ name: String, _ isRight: Bool, _ detail: @autoclosure () -> String = "") {
  print("\(isRight ? "ok  " : "FAIL") \(name) \(detail())")
  if !isRight { failures += 1 }
}

func wait(_ seconds: Double) { Thread.sleep(forTimeInterval: seconds) }

func waitFor(_ limit: Double = 10, _ condition: () -> Bool) -> Double? {
  let start = ContinuousClock.now
  while !condition() {
    if ContinuousClock.now - start > .seconds(limit) { return nil }
    usleep(1000)
  }
  return (ContinuousClock.now - start) / .milliseconds(1)
}

@discardableResult
func run(_ program: String, _ arguments: String...) -> String {
  let process = Process()
  process.executableURL = URL(filePath: program)
  process.arguments = arguments
  let pipe = Pipe()
  process.standardOutput = pipe
  try? process.run()
  let output = try? pipe.fileHandleForReading.readToEnd()
  process.waitUntilExit()
  return String(decoding: output ?? Data(), as: UTF8.self)
}

func attribute(_ element: AXUIElement, _ name: String) -> AnyObject? {
  var value: AnyObject?
  AXUIElementCopyAttributeValue(element, name as CFString, &value)
  return value
}

func text(_ element: AXUIElement, _ name: String) -> String {
  attribute(element, name) as? String ?? ""
}

func children(_ element: AXUIElement) -> [AXUIElement] {
  attribute(element, kAXChildrenAttribute) as? [AXUIElement] ?? []
}

func all(_ element: AXUIElement) -> [AXUIElement] { [element] + children(element).flatMap(all) }

func frame(_ element: AXUIElement) -> CGRect? {
  guard let value = attribute(element, "AXFrame") else { return nil }
  var area = CGRect.zero
  return AXValueGetValue(unsafeDowncast(value, to: AXValue.self), .cgRect, &area) ? area : nil
}

func running() -> NSRunningApplication? {
  NSRunningApplication.runningApplications(withBundleIdentifier: identifier).first
}

func application() -> AXUIElement? {
  running().map { AXUIElementCreateApplication($0.processIdentifier) }
}

func windows() -> [AXUIElement] {
  application().flatMap { attribute($0, kAXWindowsAttribute) as? [AXUIElement] } ?? []
}

var knownItem: AXUIElement?

func statusItem() -> AXUIElement? {
  if let knownItem { return knownItem }
  guard let application = application(), let bar = attribute(application, "AXExtrasMenuBar") else {
    return nil
  }
  knownItem = children(unsafeDowncast(bar, to: AXUIElement.self)).first
  return knownItem
}

func title() -> String { statusItem().map { text($0, kAXTitleAttribute) } ?? "" }

/// Everything of the panel, which hangs below its symbol or in a window of its own.
func panel() -> [AXUIElement] {
  let inside = statusItem().map { children($0).flatMap(all) } ?? []
  return inside.isEmpty
    ? windows().filter { text($0, kAXSubroleAttribute) != kAXStandardWindowSubrole }.flatMap(all)
    : inside
}

func panelTexts() -> [String] {
  panel().filter { text($0, kAXRoleAttribute) == kAXStaticTextRole }.map {
    text($0, kAXValueAttribute)
  }
}

func click(_ point: CGPoint, _ button: CGMouseButton = .left) {
  let types: [CGEventType] =
    button == .left ? [.leftMouseDown, .leftMouseUp] : [.rightMouseDown, .rightMouseUp]
  for type in [.mouseMoved] + types {
    CGEvent(
      mouseEventSource: nil, mouseType: type, mouseCursorPosition: point, mouseButton: button)?
      .post(tap: .cghidEventTap)
    wait(0.05)
  }
}

func clickItem(_ button: CGMouseButton = .left) {
  if let area = statusItem().flatMap(frame) { click(CGPoint(x: area.midX, y: area.midY), button) }
}

func key(_ code: Int, _ flags: CGEventFlags = []) {
  for isDown in [true, false] {
    let event = CGEvent(keyboardEventSource: nil, virtualKey: CGKeyCode(code), keyDown: isDown)
    event?.flags = flags
    event?.post(tap: .cghidEventTap)
    wait(0.05)
  }
}

func type(_ text: String) {
  for character in text.utf16 {
    var unit = character
    for isDown in [true, false] {
      let event = CGEvent(keyboardEventSource: nil, virtualKey: 0, keyDown: isDown)
      event?.keyboardSetUnicodeString(stringLength: 1, unicodeString: &unit)
      event?.post(tap: .cghidEventTap)
      wait(0.03)
    }
  }
}

func picture(_ name: String) {
  wait(0.7)
  run("/usr/sbin/screencapture", "-x", out.appending(path: "\(name).png").path)
}

func open() {
  run("/usr/bin/open", "/Applications/hourthere.app")
  knownItem = nil
}

func quit() {
  running()?.terminate()
  check("it quits", waitFor { running() == nil } != nil)
  if let running = running() { kill(running.processIdentifier, SIGKILL) }
  wait(0.5)
  knownItem = nil
}

func set(_ places: String, seconds: Bool) {
  let data = Data(places.utf8).map { String(format: "%02x", $0) }.joined()
  run("/usr/bin/defaults", "write", identifier, "places", "-data", data)
  run("/usr/bin/defaults", "write", identifier, "showsSeconds", "-bool", seconds ? "true" : "false")
  run("/usr/bin/defaults", "write", identifier, "hours", "-string", "twentyFour")
}

func place(_ zone: String, _ city: String, _ number: Int) -> String {
  "{\"id\":\"00000000-0000-4000-8000-00000000000\(number)\",\"zoneName\":\"\(zone)\",\"city\":\"\(city)\"}"
}

func clock(_ zone: String, _ format: String, _ date: Date = .now) -> String {
  let formatter = DateFormatter()
  formatter.locale = Locale(identifier: "en_US_POSIX")
  formatter.timeZone = TimeZone(identifier: zone)
  formatter.dateFormat = format
  return formatter.string(from: date)
}
