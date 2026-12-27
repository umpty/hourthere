package import Foundation

/// The moments at which a clock reads differently.
package enum Tick: Double, Sendable {
  case second = 1
  case minute = 60

  /// The next whole second or minute, always later than `date`.
  package static func next(after date: Date, every tick: Tick) -> Date {
    let length = tick.rawValue
    let passed = (date.timeIntervalSinceReferenceDate / length).rounded(.down)
    return Date(timeIntervalSinceReferenceDate: (passed + 1) * length)
  }
}
