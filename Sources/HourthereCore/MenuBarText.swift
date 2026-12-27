package import Foundation

/// What the menu bar says, for the eye and for the ear.
package struct MenuBarText: Equatable, Sendable {
  private static let gap = "\u{2003}"

  package let title: String
  package let spoken: String

  package init(
    places: [Place], at date: Date, home: TimeZone, preferences: Preferences, style: ClockStyle
  ) {
    let shown = places.filter(\.isInMenuBar)
    func text(_ place: Place, withMark: Bool) -> [String] {
      guard let zone = place.zone else { return [place.title, "--:--"] }
      let difference = Difference(of: zone, to: home, at: date)
      let time = style.time(date, in: zone, withSeconds: preferences.showsSeconds)
      let day: String? =
        switch preferences.date {
        case .off: nil
        case .weekday: style.weekday(date, in: zone)
        case .full: style.day(date, in: zone)
        }
      let mark = withMark ? Words.dayMark(difference.days) : ""
      let parts = [place.title, day, time + mark]
      return parts.compactMap(\.self)
        + (withMark ? [] : [Words.spokenDay(difference.days)].compactMap(\.self))
    }
    title = shown.map { text($0, withMark: true).joined(separator: " ") }.joined(
      separator: Self.gap)
    spoken = shown.map { text($0, withMark: false).joined(separator: ", ") }.joined(separator: "; ")
  }
}
