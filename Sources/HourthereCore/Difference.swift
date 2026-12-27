package import Foundation

/// How far the clock of one time zone is from that of another at one moment.
package struct Difference: Equatable, Sendable {
  private static let day = 86_400

  /// Positive when it is later there.
  package let seconds: Int
  /// How many days the date there is ahead, from -2 to 2.
  package let days: Int

  package init(of zone: TimeZone, to home: TimeZone, at date: Date) {
    let there = zone.secondsFromGMT(for: date)
    let here = home.secondsFromGMT(for: date)
    let moment = Int(date.timeIntervalSince1970.rounded(.down))
    func dayNumber(_ offset: Int) -> Int {
      Int((Double(moment + offset) / Double(Self.day)).rounded(.down))
    }
    seconds = there - here
    days = dayNumber(there) - dayNumber(here)
  }
}

/// The moment from which a time zone has another difference to the one at home.
package struct Shift: Equatable, Sendable {
  package let date: Date
  package let seconds: Int

  /// The first lasting shift within `days` after `date`, to the minute.
  package static func next(
    of zone: TimeZone, to home: TimeZone, after date: Date, within days: Int = 14
  ) -> Shift? {
    func seconds(_ moment: Date) -> Int {
      zone.secondsFromGMT(for: moment) - home.secondsFromGMT(for: moment)
    }
    func moment(_ hours: Int) -> Date { date.addingTimeInterval(Double(hours) * 3600) }
    let now = seconds(date)
    // Zones that change in the same night differ for a few hours only, and nobody has to know that.
    guard
      let day = (1...days).first(where: {
        let then = seconds(moment($0 * 24))
        return then != now && then == seconds(moment($0 * 24 + 24))
      })
    else { return nil }
    let then = seconds(moment(day * 24))
    var hour = day * 24
    while hour > 0, seconds(moment(hour - 1)) == then { hour -= 1 }
    var early = Tick.next(after: moment(hour - 1), every: .minute)
    var late = Tick.next(after: moment(hour), every: .minute)
    if seconds(early) == then { return Shift(date: early, seconds: then) }
    while late.timeIntervalSince(early) > 60 {
      let minutes = (late.timeIntervalSince(early) / 120).rounded(.down)
      let middle = early.addingTimeInterval(minutes * 60)
      if seconds(middle) == then { late = middle } else { early = middle }
    }
    return Shift(date: late, seconds: then)
  }
}
