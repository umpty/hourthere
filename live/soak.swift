import AppKit
import Foundation

/// Uses everything at once for a long time, and writes down what that costs.
func soak(minutes: Double) -> Never {
  let zones = [
    "America/New_York", "America/Los_Angeles", "America/Sao_Paulo", "Europe/London", "Europe/Kyiv",
    "Africa/Nairobi", "Asia/Kolkata", "Asia/Kathmandu", "Asia/Tokyo", "Australia/Sydney",
  ]
  let places = zones.enumerated().map { place($1, String($1.split(separator: "/")[1]), $0) }
  set("[\(places.joined(separator: ","))]", seconds: true)
  // Ten places with seconds do not fit into the menu bar of a worker.
  let short = places.enumerated().map {
    $0 < 2 ? $1 : $1.replacingOccurrences(of: "}", with: ",\"isInMenuBar\":false}")
  }
  set("[\(short.joined(separator: ","))]", seconds: true)
  open()
  check("the times are in the menu bar", waitFor(20) { !title().isEmpty } != nil, title())
  wait(2)
  open()
  check("the settings are open", waitFor { !windows().isEmpty } != nil)
  guard let process = running()?.processIdentifier, let first = Usage(process) else { exit(1) }
  let start = Date()
  var (nextReport, reopened, moves) = (start, 0, 0)
  var sizes: [Double] = []
  while Date().timeIntervalSince(start) < minutes * 60 {
    if panel().isEmpty {
      clickItem()
      wait(0.5)
      reopened += 1
    }
    for step in 0..<30 {
      key(step % 10 < 6 ? 124 : 123, step % 3 == 0 ? .maskShift : [])
      moves += 1
    }
    if moves % 300 == 0 {
      // The panel is made again, now in the present.
      clickItem()
      wait(0.5)
    }
    guard Date() >= nextReport, let now = Usage(process) else { continue }
    nextReport = nextReport.addingTimeInterval(60)
    let passed = Date().timeIntervalSince(start)
    sizes.append(Double(now.bytes) / 1e6)
    print(
      String(
        format: "     %4.0f s: %5.1f MB, %6.2f s of processor time, %d moves, opened %d times",
        passed, Double(now.bytes) / 1e6, now.seconds - first.seconds, moves, reopened))
  }
  picture("soak")
  let leaks = run("/usr/bin/leaks", "--quiet", "\(process)")
  print(leaks.split(separator: "\n").filter { $0.contains("leaks for") }.joined(separator: "\n"))
  check("the panel was open and in use", moves > 1000 && reopened >= moves / 300)
  let early = sizes.dropFirst(5).prefix(5).max() ?? 0
  let late = sizes.suffix(5).max() ?? .infinity
  check("memory stays flat", late < early * 1.1 + 2, "\(early) MB, then \(late) MB")
  let used = (Usage(process)?.seconds ?? .infinity) - first.seconds
  check("it uses a small part of one core", used / (minutes * 60) < 0.25, "\(used) s")
  quit()
  exit(failures == 0 ? 0 : 1)
}
