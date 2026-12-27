import AppKit
import Foundation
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
