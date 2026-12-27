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

  /// The first shift that starts within `days` after `date` and lasts a day or longer, to the minute.
  package static func next(
    of zone: TimeZone, to home: TimeZone, after date: Date, within days: Int = 14
  ) -> Shift? {
    let hour = 3600.0
    func seconds(_ moment: Date) -> Int {
      zone.secondsFromGMT(for: moment) - home.secondsFromGMT(for: moment)
    }
    let now = seconds(date)
    let end = date.addingTimeInterval(Double(days) * 24 * hour)
    var before = date
    while before < end {
      let after = before.addingTimeInterval(hour)
      let then = seconds(after)
      guard then != seconds(before) else {
        before = after
        continue
      }
      let start = change(between: before, and: after, seconds)
      // Zones that change in the same night differ for a few hours only, and nobody has to know that.
      let lasts = (0...24).allSatisfy {
        seconds(start.addingTimeInterval(Double($0) * hour)) == then
      }
      if then != now, lasts { return start < end ? Shift(date: start, seconds: then) : nil }
      before = after
    }
    return nil
  }

  /// The minute from which the difference is that of `late`. Two changes can lie in one hour, as in Lord Howe and Sydney.
  private static func change(between early: Date, and late: Date, _ seconds: (Date) -> Int) -> Date
  {
    let then = seconds(late)
    var minute = Tick.next(after: late, every: .minute).addingTimeInterval(-60)
    while minute.addingTimeInterval(-60) > early, seconds(minute.addingTimeInterval(-60)) == then {
      minute = minute.addingTimeInterval(-60)
    }
    return minute
  }
}
