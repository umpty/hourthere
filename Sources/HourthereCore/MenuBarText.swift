package import Foundation

/// What the menu bar says, for the eye and for the ear.
package struct MenuBarText: Equatable, Sendable {
  private static let gap = "\u{2003}"

  /// Some words, or the small number of days behind a time.
  package struct Piece: Equatable, Sendable {
    package let text: String
    package let isMark: Bool
  }

  package let pieces: [Piece]
  package let spoken: String

  package var title: String { pieces.map(\.text).joined() }

  package init(
    places: [Place], at date: Date, home: TimeZone, preferences: Preferences, style: ClockStyle
  ) {
    let shown = places.filter(\.isInMenuBar)
    struct Reading {
      let lead: String?
      let name: String
      let clock: [String]
      let days: Int
    }
    func read(_ place: Place) -> Reading {
      guard let zone = place.zone else {
        return Reading(
          lead: place.menuBarLead, name: place.spokenName, clock: ["--:--"], days: 0)
      }
      let time = style.time(date, in: zone, withSeconds: preferences.showsSeconds)
      let day: String? =
        switch preferences.date {
        case .off: nil
        case .weekday: style.weekday(date, in: zone)
        case .full: style.day(date, in: zone)
        }
      return Reading(
        lead: place.menuBarLead, name: place.spokenName, clock: [day, time].compactMap(\.self),
        days: Difference(of: zone, to: home, at: date).days)
    }
    let readings = shown.map(read)
    pieces = readings.enumerated().flatMap { index, reading in
      let gap = index == 0 ? "" : Self.gap
      let text = ([reading.lead].compactMap(\.self) + reading.clock).joined(separator: " ")
      let words = Piece(text: gap + text, isMark: false)
      return reading.days == 0
        ? [words] : [words, Piece(text: Words.dayMark(reading.days), isMark: true)]
    }
    spoken = readings.map {
      ([$0.name] + $0.clock + [Words.spokenDay($0.days)].compactMap(\.self)).joined(separator: ", ")
    }.joined(separator: "; ")
  }
}
