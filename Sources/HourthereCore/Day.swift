package import Foundation

/// One day at home in quarters of an hour. It has 23 or 25 hours when the clock changes.
package struct Day: Equatable, Sendable {
  package static let quarter = 900.0

  package let start: Date
  package let end: Date

  package init(of date: Date, in zone: TimeZone) {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = zone
    let interval = calendar.dateInterval(of: .day, for: date)
    start = interval?.start ?? date
    end = interval?.end ?? date.addingTimeInterval(86_400)
  }

  /// The number of the last quarter that starts on this day.
  package var lastQuarter: Double { (end.timeIntervalSince(start) / Self.quarter).rounded(.up) - 1 }

  package func quarter(of date: Date) -> Double {
    min(max(date.timeIntervalSince(start) / Self.quarter, 0), lastQuarter)
  }

  /// The start of the quarter that is closest to `position`.
  package func date(atQuarter position: Double) -> Date {
    start.addingTimeInterval(min(max(position.rounded(), 0), lastQuarter) * Self.quarter)
  }

  /// `date` moved by whole quarters. The first one goes to the closest quarter in that direction.
  package static func move(_ date: Date, byQuarters count: Int) -> Date {
    let position = date.timeIntervalSinceReferenceDate / quarter
    let from = count > 0 ? position.rounded(.down) : position.rounded(.up)
    return Date(timeIntervalSinceReferenceDate: (from + Double(count)) * quarter)
  }
}
