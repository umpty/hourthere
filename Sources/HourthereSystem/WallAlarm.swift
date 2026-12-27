import Dispatch
package import Foundation
package import HourthereInterface

/// A timer of the kernel on the clock of the wall. When that clock is set, or the Mac slept past the moment, it still
/// fires at the right time, which a task that sleeps or a timer of the run loop does not.
package final class WallAlarm: Alarm {
  /// Without this room macOS cannot join the wake with others. More would be seen next to the clock of the system.
  private static let leeway = DispatchTimeInterval.milliseconds(2)

  private(set) var timer: (any DispatchSourceTimer)?

  package init() {}

  package func set(for date: Date, _ action: @escaping @MainActor () -> Void) {
    timer?.cancel()
    // Strict, because macOS puts off the timers of programs without a window.
    let next = DispatchSource.makeTimerSource(flags: .strict, queue: .main)
    next.schedule(wallDeadline: .init(date), leeway: Self.leeway)
    next.setEventHandler { MainActor.assumeIsolated { action() } }
    next.activate()
    timer = next
  }

  package func cancel() {
    timer?.cancel()
    timer = nil
  }
}

extension DispatchWallTime {
  fileprivate init(_ date: Date) {
    let time = date.timeIntervalSince1970
    let seconds = time.rounded(.down)
    self.init(
      timespec: timespec(tv_sec: Int(seconds), tv_nsec: Int((time - seconds) * 1_000_000_000)))
  }
}
