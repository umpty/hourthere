package import Foundation

package enum Hours: String, Sendable, CaseIterable {
  case system
  case twelve
  case twentyFour
}

package enum DateDetail: String, Sendable, CaseIterable {
  case off
  case weekday
  case full
}

/// How times and dates are written.
package struct ClockStyle: Sendable {
  package let locale: Locale

  package init(hours: Hours, locale: Locale) {
    var parts = Locale.Components(locale: locale)
    switch hours {
    case .system: parts.hourCycle = locale.hourCycle
    case .twelve: parts.hourCycle = .oneToTwelve
    case .twentyFour: parts.hourCycle = .zeroToTwentyThree
    }
    self.locale = Locale(components: parts)
  }

  package func time(_ date: Date, in zone: TimeZone, withSeconds: Bool = false) -> String {
    let style = Date.FormatStyle(locale: locale, timeZone: zone).hour().minute()
    return date.formatted(withSeconds ? style.second() : style)
  }

  package func weekday(_ date: Date, in zone: TimeZone) -> String {
    date.formatted(Date.FormatStyle(locale: locale, timeZone: zone).weekday(.abbreviated))
  }

  package func day(_ date: Date, in zone: TimeZone) -> String {
    date.formatted(
      Date.FormatStyle(locale: locale, timeZone: zone).weekday(.abbreviated).day()
        .month(.abbreviated))
  }

  /// The day with its year, when that is not the year of `now`.
  package func day(_ date: Date, in zone: TimeZone, seenFrom now: Date) -> String {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = zone
    guard calendar.component(.year, from: date) != calendar.component(.year, from: now) else {
      return day(date, in: zone)
    }
    return date.formatted(
      Date.FormatStyle(locale: locale, timeZone: zone).weekday(.abbreviated).day()
        .month(.abbreviated).year())
  }

  package func dayWithoutWeekday(_ date: Date, in zone: TimeZone) -> String {
    date.formatted(
      Date.FormatStyle(locale: locale, timeZone: zone).day().month(.abbreviated))
  }
}
