package import Foundation
package import HourthereCore
import Observation

/// What time it is, everywhere. It wakes up only when something that is shown reads differently.
@Observable
package final class ClockModel {
  /// One place at one moment.
  package struct Row: Identifiable, Equatable {
    package let id: String
    package let place: Place
    package let isHome: Bool
    package let time: String
    package let detail: String
    /// The difference that starts soon, when the clock is changed there or here.
    package let shift: String?
    package let days: Int
    package let message: String?
  }

  @ObservationIgnored package let store: PreferencesStore
  @ObservationIgnored private let around: Surroundings
  @ObservationIgnored package var menuBarChanged: (MenuBarText) -> Void = { _ in }
  @ObservationIgnored private var copyCount = 0

  package private(set) var preferences: Preferences
  package private(set) var now: Date
  package private(set) var home: TimeZone
  package private(set) var style: ClockStyle
  /// The moment that the panel looks at. Nothing is the present.
  package private(set) var chosen: Date?
  /// What was copied a moment ago: the row, or an empty text for all of them.
  package private(set) var copied: String?
  package private(set) var menuBar: MenuBarText

  package var isPanelOpen = false {
    didSet {
      if !isPanelOpen {
        chosen = nil
        copied = nil
      }
      refresh()
    }
  }
  package var isDisplayAsleep = false { didSet { refresh() } }

  package init(store: PreferencesStore, around: Surroundings) {
    self.store = store
    self.around = around
    let (now, home) = (around.now(), around.zone())
    let style = ClockStyle(hours: store.current.hours, locale: around.locale())
    preferences = store.current
    self.now = now
    self.home = home
    self.style = style
    menuBar = MenuBarText(
      places: store.current.places, at: now, home: home, preferences: store.current, style: style)
    store.changed = { [weak self] in self?.refresh() }
  }

  /// Reads the clock, the time zone and the language of the Mac again, and plans the next time.
  package func refresh() {
    preferences = store.current
    now = around.now()
    home = around.zone()
    style = ClockStyle(hours: preferences.hours, locale: around.locale())
    let text = MenuBarText(
      places: preferences.places, at: now, home: home, preferences: preferences, style: style)
    if text != menuBar {
      menuBar = text
      menuBarChanged(text)
    }
    let isSeen = isPanelOpen || preferences.places.contains(where: \.isInMenuBar)
    guard isSeen else { return around.alarm.cancel() }
    let tick: Tick = preferences.showsSeconds && !isDisplayAsleep ? .second : .minute
    around.alarm.set(for: Tick.next(after: now, every: tick)) { [weak self] in self?.refresh() }
  }

  // MARK: The panel

  package var moment: Date { chosen ?? now }

  package var homeRow: Row {
    let city = Words.city(ofZone: home.identifier)
    let place = Place(zoneName: home.identifier, city: city)
    return Row(
      id: "home", place: place, isHome: true, time: time(in: home),
      detail: style.day(moment, in: home), shift: nil, days: 0,
      message: Words.message(city, home, at: moment, seenFrom: now, style: style))
  }

  package var hasLongTimes: Bool {
    preferences.showsSeconds || style.time(.distantPast, in: .gmt).count > "00:00".count
  }

  package var rows: [Row] { preferences.places.map(row) }

  private func time(in zone: TimeZone) -> String {
    style.time(moment, in: zone, withSeconds: preferences.showsSeconds && chosen == nil)
  }

  private func row(_ place: Place) -> Row {
    guard let zone = place.zone else {
      return Row(
        id: place.id.uuidString, place: place, isHome: false, time: "--:--",
        detail: "Unknown time zone", shift: nil, days: 0, message: nil)
    }
    let difference = Difference(of: zone, to: home, at: moment)
    let words = Words.difference(difference.seconds)
    let shift = Shift.next(of: zone, to: home, after: moment).map {
      "\(Words.difference($0.seconds)) from \(style.dayWithoutWeekday($0.date, in: home))"
    }
    return Row(
      id: place.id.uuidString, place: place, isHome: false, time: time(in: zone),
      detail: difference.days == 0 ? words : "\(style.day(moment, in: zone)), \(words)",
      shift: shift, days: difference.days,
      message: Words.message(place.city, zone, at: moment, seenFrom: now, style: style))
  }

  /// The time in a place that is not in the list yet.
  package func time(of entry: CityCatalog.Entry) -> String? {
    entry.place.zone.map { style.time(now, in: $0) }
  }

  // MARK: Another moment

  package static let choices: ClosedRange<Date> =
    Date(timeIntervalSince1970: 946_684_800)...Date(timeIntervalSince1970: 2_145_916_800)

  package func choose(_ date: Date) {
    // The field for the date keeps the seconds of the present.
    let minute = Tick.next(after: date, every: .minute).addingTimeInterval(-60)
    chosen = min(max(minute, Self.choices.lowerBound), Self.choices.upperBound)
  }

  package func returnToNow() {
    chosen = nil
    refresh()
  }

  package func move(byQuarters count: Int) { choose(Day.move(moment, byQuarters: count)) }

  package var day: Day { Day(of: moment, in: home) }

  package var quarter: Double {
    get { day.quarter(of: moment) }
    set { choose(day.date(atQuarter: newValue)) }
  }

  // MARK: Copying

  package func copy(_ row: Row) {
    guard let message = row.message else { return }
    copy(message, as: row.id)
  }

  package func copyAll() {
    let lines = ([homeRow] + rows).map { $0.message ?? "\($0.place.city): unknown time zone" }
    copy(lines.joined(separator: "\n"), as: "")
  }

  private func copy(_ text: String, as id: String) {
    guard around.clipboard.write(text) else { return }
    copied = id
    copyCount += 1
    let count = copyCount
    Task {
      try? await Task.sleep(for: Theme.Duration.copied)
      if count == copyCount { copied = nil }
    }
  }
}
