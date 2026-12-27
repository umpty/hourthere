import AppKit
import Foundation

// Uses the installed application the way a person does.
guard ProcessInfo.processInfo.environment["GITHUB_ACTIONS"] == "true" else {
  print(
    "live tests change the clock and take over the screen, so they only run on a worker of GitHub")
  exit(2)
}

if CommandLine.arguments.count > 2 { soak(minutes: Double(CommandLine.arguments[2]) ?? 30) }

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
func plain(_ text: String) -> String { text.replacingOccurrences(of: "\u{202F}", with: " ") }
let hasTokyo =
  waitFor {
    // The mark for the day depends on the hour of the test.
    plain(title()).hasPrefix("Tokyo \(clock("Asia/Tokyo", "h:mm a"))")
  } != nil
check("typing and return add the place with its time", hasTokyo, title())
picture("settings")
quit()

// The usual use.
// Short, because a small screen has no room for more, and macOS then hides all of it.
func labelled(_ zone: String, _ city: String, _ label: String, _ number: Int) -> String {
  place(zone, city, number).replacingOccurrences(of: "}", with: ",\"label\":\"\(label)\"}")
}
let threePlaces = [
  labelled("America/New_York", "New York", "N", 1), labelled("Asia/Tokyo", "Tokyo", "T", 2),
  labelled("Asia/Kathmandu", "Kathmandu", "K", 3),
]
let places = "[\(threePlaces.joined(separator: ","))]"
set(places, seconds: false)
// Control, option and T.
let shortcut = Data(#"{"keyCode":17,"character":"t","modifiers":3}"#.utf8)
run(
  "/usr/bin/defaults", "write", identifier, "shortcut", "-data",
  shortcut.map { String(format: "%02x", $0) }.joined())
let start = ContinuousClock.now
open()
check("the times are in the menu bar", waitFor(20) { title().hasPrefix("N ") } != nil, title())
print("     from open to the times: \((ContinuousClock.now - start) / .milliseconds(1)) ms")
check(
  "the time in New York is right",
  title().contains("N \(clock("America/New_York", "HH:mm"))"), title())
check(
  "a quarter of an hour is right",
  title().contains("K \(clock("Asia/Kathmandu", "HH:mm"))"), title())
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
check("the right button opens it too", waitFor(3) { !panel().isEmpty } != nil)
clickItem(.right)
wait(1)
check("and closes it", panel().isEmpty)
if isDark {
  run("/usr/bin/open", "/Applications/hourthere.app")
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

// The keyboard alone, while another program is in front.
run("/usr/bin/open", "-a", "Finder")
wait(1)
key(17, [.maskControl, .maskAlternate])
check("the shortcut opens the panel", waitFor(3) { !panel().isEmpty } != nil)
let present = panelTexts()
key(124)
check("and the panel has the keyboard", waitFor(3) { panelTexts() != present } != nil)
key(17, [.maskControl, .maskAlternate])
check("the shortcut closes it again", waitFor(3) { panel().isEmpty } != nil)

// The time zone of the Mac changes.
let zones = ["N": "America/New_York", "T": "Asia/Tokyo", "K": "Asia/Kathmandu"]
func expectedTitle(seenFrom home: String) -> String {
  let now = Date()
  func day(_ zone: String) -> Date {
    let parser = DateFormatter()
    parser.timeZone = TimeZone(identifier: "UTC")
    parser.dateFormat = "yyyy-MM-dd"
    return parser.date(from: clock(zone, "yyyy-MM-dd", now)) ?? .distantPast
  }
  return ["N", "T", "K"].map { city in
    let zone = zones[city] ?? ""
    let ahead = Int((day(zone).timeIntervalSince(day(home)) / 86_400).rounded())
    let mark = ahead == 0 ? "" : "\(ahead > 0 ? "+" : "\u{2212}")\(abs(ahead))"
    return "\(city) \(clock(zone, "HH:mm", now))\(mark)"
  }.joined(separator: "\u{2003}")
}
let oldZone = TimeZone.current.identifier
let marks = { (title: String) in title.filter { "+\u{2212}".contains($0) } }
var seenMarks: Set<String> = []
for zone in ["Pacific/Kiritimati", "Pacific/Pago_Pago", oldZone] {
  run("/usr/bin/sudo", "/usr/sbin/systemsetup", "-settimezone", zone)
  let moved = waitFor(15) { title() == expectedTitle(seenFrom: zone) }
  check(
    "the Mac in \(zone) has the right marks at once", moved != nil, "\(title()) \(moved ?? 0) ms")
  seenMarks.insert(marks(title()))
  if zone != oldZone { picture("in-\(zone.split(separator: "/")[1])") }
}
check("the marks were different ones", seenMarks.count > 1, "\(seenMarks)")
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
let onlyTime = place("UTC", "UTC", 1).replacingOccurrences(
  of: "}", with: ",\"lead\":\"nothing\"}")
set("[\(onlyTime)]", seconds: true)
open()
check("the seconds are in the menu bar", waitFor(20) { title().count == 8 } != nil, title())
wait(2)
var lags: [Double] = []
var early = 0
for _ in 0..<60 {
  let old = title()
  guard waitFor(3, { title() != old }) != nil else { break }
  let now = Date()
  let shown = title()
  if shown != clock("UTC", "HH:mm:ss", now) { early += 1 }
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

// More than fits: macOS hides the times, and the shortcut still opens the panel.
let wide = (1...9).map { labelled("Asia/Tokyo", "Tokyo", "A very wide label \($0)", $0) }
set("[\(wide.joined(separator: ","))]", seconds: false)
open()
wait(5)
run("/usr/bin/open", "-a", "Finder")
wait(1)
picture("no-room")
key(17, [.maskControl, .maskAlternate])
check(
  "without room for the times the shortcut opens the panel", waitFor(5) { !panel().isEmpty } != nil)
let top = panel().first { text($0, kAXValueAttribute) == "Here" }.flatMap(frame)
check("it is at the top of the screen", (top?.minY ?? .infinity) < 80, "\(top ?? .null)")
picture("no-room-panel")
key(53)
check("and escape closes it", waitFor(3) { panel().isEmpty } != nil)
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
