import AppKit
import Foundation

// Uses the installed application the way a person does.
guard ProcessInfo.processInfo.environment["GITHUB_ACTIONS"] == "true" else {
  print(
    "live tests change the clock and take over the screen, so they only run on a worker of GitHub")
  exit(2)
}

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
  run("/usr/bin/open", "/Applications/Hourthere.app")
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

// A first start, and a place added with the keyboard.
run("/usr/bin/defaults", "delete", identifier)
open()
check("the first start asks for a place", waitFor(20) { !windows().isEmpty } != nil)
wait(2)
picture("first-start")
type("tokyo")
wait(1)
picture("search")
key(36)
let hasTokyo =
  waitFor { title() == "Tokyo \(clock("Asia/Tokyo", "HH:mm"))" || title().hasPrefix("Tokyo ") }
  != nil
check("typing and return add a place", hasTokyo, title())
picture("settings")
quit()

// The usual use.
let places =
  "[\(place("America/New_York", "New York", 1)),\(place("Asia/Tokyo", "Tokyo", 2)),\(place("Asia/Kathmandu", "Kathmandu", 3))]"
set(places, seconds: false)
let start = ContinuousClock.now
open()
check("the times are in the menu bar", waitFor(20) { title().contains("New York") } != nil, title())
print("     from open to the times: \((ContinuousClock.now - start) / .milliseconds(1)) ms")
check(
  "the time in New York is right",
  title().contains("New York \(clock("America/New_York", "HH:mm"))"), title())
check(
  "a quarter of an hour is right",
  title().contains("Kathmandu \(clock("Asia/Kathmandu", "HH:mm"))"), title())
wait(1)
clickItem()
if waitFor(3, { !panel().isEmpty }) == nil {
  // The first made click on the menu bar is lost, also on the symbols of the system.
  clickItem()
}
check(
  "a click opens the panel", waitFor { panelTexts().contains("Tokyo") } != nil, "\(panelTexts())")
picture("panel")
let before = panelTexts()
key(124)
wait(0.3)
key(124, .maskShift)
wait(0.5)
check("the arrow keys choose another time", panelTexts() != before, "\(panelTexts())")
picture("panel-chosen")
let menuBar = title()
check(
  "the menu bar stays in the present", menuBar.contains(clock("America/New_York", "HH:mm")), menuBar
)
NSPasteboard.general.clearContents()
key(8, .maskCommand)
wait(0.5)
let copied = NSPasteboard.general.string(forType: .string) ?? ""
check(
  "command and C copy all places",
  copied.split(separator: "\n").count == 4 && copied.contains("Kathmandu"), copied)
key(53)
check("escape closes the panel", waitFor(3) { panel().isEmpty } != nil)
clickItem()
check("a click opens it again", waitFor(3) { !panel().isEmpty } != nil)
check(
  "it is back in the present", panelTexts().contains(clock("America/New_York", "HH:mm")),
  "\(panelTexts())")
clickItem()
wait(1)
check("a click on the symbol closes it, and it stays closed", panel().isEmpty)
clickItem(.right)
wait(1)
picture("menu")
// Made keys only reach an open menu this way.
run("/usr/bin/osascript", "-e", "tell application \"System Events\" to key code 53")
wait(0.5)
if isDark {
  run("/usr/bin/open", "/Applications/Hourthere.app")
  check("opening it again shows the settings", waitFor { !windows().isEmpty } != nil)
  wait(1)
  let general = windows().flatMap(all).first { text($0, kAXTitleAttribute) == "General" }
  if let general { AXUIElementPerformAction(general, kAXPressAction as CFString) }
  func login() -> AXUIElement? {
    let switches = windows().flatMap(all).filter {
      [kAXCheckBoxRole, "AXSwitch"].contains(text($0, kAXRoleAttribute))
    }
    return switches.last
  }
  check("the general page has its switches", waitFor { login() != nil } != nil)
  if let login = login() {
    AXUIElementPerformAction(login, kAXPressAction as CFString)
    wait(2)
    let items = run("/usr/bin/sudo", "/usr/bin/sfltool", "dumpbtm")
    check(
      "it opens at login", items.contains(identifier),
      "\(attribute(login, kAXValueAttribute) as Any)")
    picture("general")
    AXUIElementPerformAction(login, kAXPressAction as CFString)
    wait(1)
  }
  quit()
  print(failures == 0 ? "all right" : "\(failures) wrong")
  exit(failures == 0 ? 0 : 1)
}

// The time zone of the Mac changes.
let oldZone = TimeZone.current.identifier
run("/usr/bin/sudo", "/usr/sbin/systemsetup", "-settimezone", "Pacific/Kiritimati")
let moved = waitFor(15) {
  title().components(separatedBy: "\u{2212}").count == 4 || title().contains("\u{2212}")
}
check(
  "another time zone of the Mac moves the day marks at once", moved != nil,
  "\(title()) \(moved ?? 0) ms")
picture("other-zone")
run("/usr/bin/sudo", "/usr/sbin/systemsetup", "-settimezone", oldZone)
wait(2)

if let process = running()?.processIdentifier, let used = measure(process, for: 120) {
  print(
    "     without seconds, 120 s: \(used.wakes) wakes, \(used.seconds) s of processor time, \(used.megabytes) MB"
  )
  check("it uses next to nothing without seconds", used.wakes < 60 && used.seconds < 0.1)
  check("it uses little memory", used.megabytes < 60)
}
quit()

// Seconds: how long after the clock of the Mac the text follows.
set("[\(place("UTC", "UTC", 1))]", seconds: true)
open()
check("the seconds are in the menu bar", waitFor(20) { title().contains("UTC") } != nil, title())
wait(2)
var lags: [Double] = []
var early = 0
for _ in 0..<60 {
  let old = title()
  guard waitFor(3, { title() != old }) != nil else { break }
  let now = Date()
  let shown = title()
  if shown != "UTC \(clock("UTC", "HH:mm:ss", now))" { early += 1 }
  lags.append(now.timeIntervalSince1970.truncatingRemainder(dividingBy: 1) * 1000)
}
lags.sort()
if lags.count == 60 {
  print("     behind the clock of the Mac: median \(lags[30]) ms, worst \(lags[59]) ms")
}
check(
  "every second is seen", lags.count == 60 && early == 0, "\(lags.count) seconds, \(early) wrong")
check("the seconds follow within 100 ms", lags.count == 60 && lags[57] < 100)
if let process = running()?.processIdentifier, let used = measure(process, for: 30) {
  print("     with seconds, 30 s: \(used.wakes) wakes, \(used.seconds) s of processor time")
}
quit()

// The clock of the Mac is put just before the change to summer time, and back.
set("[\(place("Europe/Amsterdam", "Amsterdam", 1))]", seconds: false)
open()
check(
  "Amsterdam is in the menu bar", waitFor(20) { title().contains("Amsterdam") } != nil, title())
run("/usr/bin/sudo", "/usr/sbin/systemsetup", "-setusingnetworktime", "off")
wait(1)
let real = Date()
let began = ContinuousClock.now
run("/usr/bin/sudo", "/bin/date", "-u", "032800592027.50")
let jumped = waitFor(5) { title().contains("01:59") }
check("the menu bar follows when the clock is set", jumped != nil, "\(title()) \(jumped ?? 0) ms")
let changed = waitFor(20) { title().contains("03:00") }
check(
  "01:59 is followed by 03:00", changed != nil && Date().timeIntervalSince1970 < 1_806_195_602,
  "\(title()) at \(clock("UTC", "HH:mm:ss.SSS"))")
let passed = (ContinuousClock.now - began) / .seconds(1)
run(
  "/usr/bin/sudo", "/bin/date", "-u",
  clock("UTC", "MMddHHmmyyyy.ss", real.addingTimeInterval(passed)))
run("/usr/bin/sudo", "/usr/sbin/systemsetup", "-setusingnetworktime", "on")
let back = waitFor(5) { title().contains(clock("Europe/Amsterdam", "HH:mm")) }
check("and back again", back != nil, title())
quit()

print(failures == 0 ? "all right" : "\(failures) wrong")
exit(failures == 0 ? 0 : 1)
