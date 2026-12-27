package import Foundation

/// Every text that is put together.
package enum Words {
  /// `8 h ahead`, `5 h 30 min behind` or `Same time`.
  package static func difference(_ seconds: Int) -> String {
    guard seconds != 0 else { return "Same time" }
    let minutes = abs(seconds) / 60
    let parts = [(minutes / 60, "h"), (minutes % 60, "min")].filter { $0.0 > 0 }
    return
      "\(parts.map { "\($0.0) \($0.1)" }.joined(separator: " ")) \(seconds > 0 ? "ahead" : "behind")"
  }

  /// `UTC+5:30`, `UTC-5` or `UTC`.
  package static func offset(of zone: TimeZone, at date: Date) -> String {
    let seconds = zone.secondsFromGMT(for: date)
    guard seconds != 0 else { return "UTC" }
    let minutes = abs(seconds) / 60
    let rest = minutes % 60
    let end = rest == 0 ? "" : ":\(rest < 10 ? "0" : "")\(rest)"
    return "UTC\(seconds < 0 ? "-" : "+")\(minutes / 60)\(end)"
  }

  /// The days that a date is ahead, small and high: `+1` or `-1`, and nothing on the same day.
  package static func dayMark(_ days: Int) -> String {
    guard days != 0 else { return "" }
    return "\(days > 0 ? "\u{207A}" : "\u{207B}")\(abs(days) == 1 ? "\u{B9}" : "\u{B2}")"
  }

  package static func spokenDay(_ days: Int) -> String? {
    switch days {
    case 0: nil
    case 1: "tomorrow"
    case -1: "yesterday"
    default: days > 0 ? "in \(days) days" : "\(-days) days ago"
    }
  }

  /// A line for a message that can only be read in one way: `23:00 Tokyo, Mon 28 Dec (UTC+9)`.
  package static func message(
    _ name: String, _ zone: TimeZone, at date: Date, style: ClockStyle
  ) -> String {
    let offset = offset(of: zone, at: date)
    let start = "\(style.time(date, in: zone)) \(name), \(style.day(date, in: zone))"
    // The narrow space before AM and PM does not survive every program.
    return (name == offset ? start : "\(start) (\(offset))")
      .replacing("\u{202F}", with: " ")
  }

  /// The last part of the name of a time zone: `New York`.
  package static func city(ofZone name: String) -> String {
    let last = name.split(separator: "/").last.map(String.init) ?? name
    return ["GMT", "UTC", "Zulu", "Universal"].contains(last)
      ? "UTC" : last.replacing("_", with: " ")
  }
}
