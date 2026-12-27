import AppKit
import Foundation
import HourthereCore
import HourthereInterface
import Testing

@testable import HourthereSystem

@Suite(.serialized)
struct SystemTests {
  private func wait(for isDone: () -> Bool) async throws {
    let end = Date(timeIntervalSinceNow: 60)
    while !isDone(), Date.now < end { try await Task.sleep(for: .milliseconds(5)) }
  }

  @Test func the_alarm_never_comes_before_its_moment() async throws {
    let alarm = WallAlarm()
    for _ in 0..<5 {
      let date = Date(timeIntervalSinceNow: 0.05)
      var fired: Date?
      alarm.set(for: date) { fired = .now }
      try await wait { fired != nil }
      #expect(try #require(fired) >= date.addingTimeInterval(-0.001))
    }
  }

  @Test func a_new_alarm_takes_the_place_of_the_old_one() async throws {
    let alarm = WallAlarm()
    var fired: [Int] = []
    alarm.set(for: Date(timeIntervalSinceNow: 0.05)) { fired.append(1) }
    alarm.set(for: Date(timeIntervalSinceNow: 0.1)) { fired.append(2) }
    try await wait { !fired.isEmpty }
    try await Task.sleep(for: .milliseconds(100))
    #expect(fired == [2])
    alarm.set(for: Date(timeIntervalSinceNow: 0.05)) { fired.append(3) }
    alarm.cancel()
    try await Task.sleep(for: .milliseconds(150))
    #expect(fired == [2])
  }

  @Test func an_alarm_in_the_past_comes_at_once() async throws {
    let alarm = WallAlarm()
    var hasFired = false
    alarm.set(for: Date(timeIntervalSinceNow: -3600)) { hasFired = true }
    try await wait { hasFired }
    #expect(hasFired)
  }

  /// A clock that only counts would be wrong after sleep, which no test can bring about.
  @Test func the_alarm_follows_the_clock_of_the_wall() throws {
    let alarm = WallAlarm()
    let date = Date(timeIntervalSinceNow: 3600)
    alarm.set(for: date) {}
    // Dispatch says its target in nanoseconds of the clock it uses, and only that of the wall starts in 1970.
    let target = try #require(
      alarm.timer.debugDescription.firstMatch(of: /target = 0x([0-9a-f]+), deadline/))
    let nanoseconds = try #require(UInt64(target.1, radix: 16))
    #expect(abs(Double(nanoseconds) / 1e9 - date.timeIntervalSince1970) < 1)
    alarm.cancel()
  }

  @Test func knows_where_the_keys_are() throws {
    let french = try #require(KeyboardMap.named("com.apple.keylayout.French"))
    #expect(french.character(for: 0) == "q")
    let shortcut = Shortcut(keyCode: 0, character: "a", modifiers: [.command])
    #expect(shortcut.keyCode(in: french) == 12)
    #expect(shortcut.label == "⌘A")
  }

  @Test func knows_the_keys_of_the_system() {
    let on: [String: Any] = [
      "kHISymbolicHotKeyCode": 49, "kHISymbolicHotKeyModifiers": 256,
      "kHISymbolicHotKeyEnabled": true,
    ]
    let off = on.merging(["kHISymbolicHotKeyEnabled": false]) { $1 }
    #expect(Keys.enabled(in: [on, off, [:]]) == [Keys(code: 49, modifiers: 256)])
    #expect(CarbonHotKeys.carbon([.command, .control, .option, .shift]) == 256 | 4096 | 2048 | 512)
  }

  /// With keys that no keyboard of a Mac has together, so that nobody misses them for that moment.
  @Test func a_shortcut_that_is_taken_is_refused() throws {
    let keys = CarbonHotKeys()
    let shortcut = Shortcut(
      keyCode: 80, character: nil, modifiers: [.command, .control, .option, .shift])
    let first = try keys.register(shortcut) {}.get()
    #expect(throws: ShortcutProblem.usedByApplication) { try keys.register(shortcut) {}.get() }
    first.release()
    try keys.register(shortcut) {}.get().release()
  }

  @Test func the_clipboard_has_what_it_says() {
    let pasteboard = NSPasteboard.withUniqueName()
    defer { pasteboard.releaseGlobally() }
    #expect(SystemClipboard(pasteboard: pasteboard).write("23:00 Tokyo"))
    #expect(pasteboard.string(forType: .string) == "23:00 Tokyo")
  }

  @Test func hears_everything_that_changes_the_time() async throws {
    let (center, workspace) = (NotificationCenter(), NotificationCenter())
    var changes = 0
    var isAsleep = false
    let events = SystemEvents(
      center: center, workspace: workspace, changed: { changes += 1 },
      displaySlept: { isAsleep = $0 })
    let names: [Notification.Name] = [
      .NSSystemClockDidChange, .NSSystemTimeZoneDidChange,
      NSLocale.currentLocaleDidChangeNotification,
    ]
    for (index, name) in names.enumerated() {
      center.post(name: name, object: nil)
      try await wait { changes == index + 1 }
      #expect(changes == index + 1, "\(name.rawValue)")
    }
    workspace.post(name: NSWorkspace.didWakeNotification, object: nil)
    try await wait { changes == 4 }
    #expect(changes == 4)
    workspace.post(name: NSWorkspace.screensDidSleepNotification, object: nil)
    #expect(isAsleep)
    workspace.post(name: NSWorkspace.screensDidWakeNotification, object: nil)
    #expect(!isAsleep)
    withExtendedLifetime(events) {}
  }
}

struct ProgramTests {
  private func run(_ arguments: [String]) throws -> (status: Int32, output: String, error: String) {
    let folder = Bundle(for: Anchor.self).bundleURL.deletingLastPathComponent()
    let process = Process()
    process.executableURL = folder.appending(path: "hourthere")
    process.arguments = arguments
    let (output, error) = (Pipe(), Pipe())
    process.standardOutput = output
    process.standardError = error
    try process.run()
    process.waitUntilExit()
    func text(_ pipe: Pipe) throws -> String {
      String(decoding: try pipe.fileHandleForReading.readToEnd() ?? Data(), as: UTF8.self)
    }
    return (process.terminationStatus, try text(output), try text(error))
  }

  private final class Anchor {}

  @Test func prints_its_version_and_help() throws {
    let version = try run(["--version"])
    #expect(version.status == 0)
    #expect(version.output.wholeMatch(of: /\d+\.\d+\.\d+\n/) != nil)
    for option in ["--help", "-h"] {
      let help = try run([option])
      #expect(help.status == 0 && help.output.hasPrefix("USAGE: hourthere"))
    }
  }

  @Test func refuses_what_it_does_not_know() throws {
    for arguments in [["--nothing"], ["--version", "extra"], [""]] {
      let result = try run(arguments)
      #expect(result.status == 2)
      #expect(result.output.isEmpty)
      #expect(result.error.hasPrefix("Unknown option"))
    }
  }
}
