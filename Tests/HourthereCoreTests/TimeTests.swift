import Foundation
import Testing

@testable import HourthereCore

struct TickTests {
  @Test func is_the_next_boundary_and_never_the_present() throws {
    let noon = try moment("2026-12-27T12:00:00Z")
    #expect(Tick.next(after: noon, every: .minute) == noon.addingTimeInterval(60))
    #expect(Tick.next(after: noon, every: .second) == noon.addingTimeInterval(1))
    #expect(Tick.next(after: noon.addingTimeInterval(-0.000_1), every: .minute) == noon)
    #expect(Tick.next(after: noon.addingTimeInterval(-0.000_1), every: .second) == noon)
    #expect(
      Tick.next(after: noon.addingTimeInterval(59.999), every: .minute)
        == noon.addingTimeInterval(60))
    let early = Date(timeIntervalSinceReferenceDate: -90.5)
    #expect(Tick.next(after: early, every: .minute) == Date(timeIntervalSinceReferenceDate: -60))
  }
}

struct DayTests {
  @Test(arguments: [
    ("Europe/Amsterdam", "2026-12-27T12:00:00Z", 95.0),
    ("Europe/Amsterdam", "2027-03-28T12:00:00Z", 91.0),
    ("Europe/Amsterdam", "2027-10-31T12:00:00Z", 99.0),
    ("Australia/Lord_Howe", "2027-04-04T03:00:00Z", 97.0),
    ("Asia/Beirut", "2027-03-28T12:00:00Z", 91.0),
  ])
  func has_as_many_quarters_as_the_day(name: String, date: String, last: Double) throws {
    #expect(Day(of: try moment(date), in: try zone(name)).lastQuarter == last)
  }

  @Test func goes_over_the_change_of_the_clock_without_a_gap() throws {
    let amsterdam = try zone("Europe/Amsterdam")
    let day = Day(of: try moment("2027-03-28T12:00:00Z"), in: amsterdam)
    let times = [7.0, 8, 91].map { everyday.time(day.date(atQuarter: $0), in: amsterdam) }
    #expect(times == ["01:45", "03:00", "23:45"])
    let autumn = Day(of: try moment("2027-10-31T12:00:00Z"), in: amsterdam)
    let twice = [8.0, 12, 16].map { everyday.time(autumn.date(atQuarter: $0), in: amsterdam) }
    #expect(twice == ["02:00", "02:00", "03:00"])
  }

  @Test func finds_the_quarter_of_every_date_again() throws {
    for name in ["Europe/Amsterdam", "Asia/Kathmandu", "America/St_Johns", "Africa/Cairo"] {
      let zone = try zone(name)
      for offset in 0..<400 {
        let day = Day(
          of: try moment("2027-01-01T00:00:00Z").addingTimeInterval(Double(offset) * 86_400),
          in: zone)
        for quarter in [0, 1, day.lastQuarter] {
          let date = day.date(atQuarter: quarter)
          #expect(day.quarter(of: date) == quarter)
          #expect(Day(of: date, in: zone) == day)
        }
      }
    }
  }

  @Test func stays_on_the_day_beyond_its_ends() throws {
    let day = Day(of: try moment("2026-12-27T12:00:00Z"), in: .gmt)
    #expect(day.date(atQuarter: -3) == day.start)
    #expect(day.date(atQuarter: 500) == (try moment("2026-12-27T23:45:00Z")))
    #expect(day.quarter(of: day.start.addingTimeInterval(-10)) == 0)
  }

  @Test func moves_to_whole_quarters_and_over_midnight() throws {
    let odd = try moment("2026-12-27T23:50:10Z")
    #expect(Day.move(odd, byQuarters: 1) == (try moment("2026-12-28T00:00:00Z")))
    #expect(Day.move(odd, byQuarters: -1) == (try moment("2026-12-27T23:45:00Z")))
    let even = try moment("2026-12-27T15:00:00Z")
    #expect(Day.move(even, byQuarters: 1) == even.addingTimeInterval(900))
    #expect(Day.move(even, byQuarters: -4) == even.addingTimeInterval(-3600))
  }
}

struct WordsTests {
  @Test func says_the_difference() {
    #expect(Words.difference(0) == "Same time")
    #expect(Words.difference(28_800) == "8 h ahead")
    #expect(Words.difference(-19_800) == "5 h 30 min behind")
    #expect(Words.difference(1800) == "30 min ahead")
  }

  @Test func says_the_offset() throws {
    let date = try moment("2026-12-27T12:00:00Z")
    let names = [
      "UTC", "Asia/Kolkata", "America/New_York", "Asia/Kathmandu", "America/St_Johns",
      "Europe/London",
    ]
    let offsets = try names.map { Words.offset(of: try zone($0), at: date) }
    #expect(offsets == ["UTC", "UTC+5:30", "UTC-5", "UTC+5:45", "UTC-3:30", "UTC"])
  }

  @Test func marks_other_days() {
    #expect(
      [-2, -1, 0, 1, 2].map(Words.dayMark) == [
        "\u{2212}2", "\u{2212}1", "", "+1", "+2",
      ])
    #expect(
      [-2, -1, 0, 1, 2].map(Words.spokenDay) == [
        "2 days ago", "yesterday", nil, "tomorrow", "in 2 days",
      ])
  }

  @Test func writes_a_message_that_is_never_read_wrong() throws {
    let tokyo = try zone("Asia/Tokyo")
    let date = try moment("2026-12-27T15:30:00Z")
    #expect(
      Words.message("Tokyo", tokyo, at: date, seenFrom: date, style: everyday)
        == "00:30 Tokyo, Mon 28 Dec (UTC+9)")
    let twelve = ClockStyle(hours: .twelve, locale: american)
    #expect(
      Words.message("Tokyo", tokyo, at: date, seenFrom: date, style: twelve)
        == "12:30 AM Tokyo, Mon, Dec 28 (UTC+9)")
    #expect(
      Words.message("UTC", .gmt, at: date, seenFrom: date, style: everyday)
        == "15:30 UTC, Sun 27 Dec")
    // The hour that comes twice in autumn has two offsets.
    let amsterdam = try zone("Europe/Amsterdam")
    let twice = try ["2027-10-31T00:30:00Z", "2027-10-31T01:30:00Z"].map {
      Words.message(
        "Amsterdam", amsterdam, at: try moment($0), seenFrom: try moment($0), style: everyday)
    }
    #expect(
      twice == ["02:30 Amsterdam, Sun 31 Oct (UTC+2)", "02:30 Amsterdam, Sun 31 Oct (UTC+1)"])
  }

  @Test func a_message_about_another_year_names_it() throws {
    let tokyo = try zone("Asia/Tokyo")
    let now = try moment("2026-12-27T12:00:00Z")
    func message(_ date: String) throws -> String {
      Words.message("Tokyo", tokyo, at: try moment(date), seenFrom: now, style: everyday)
    }
    #expect(try message("2035-12-28T14:00:00Z") == "23:00 Tokyo, Fri, 28 Dec 2035 (UTC+9)")
    #expect(try message("2026-12-31T14:59:00Z") == "23:59 Tokyo, Thu 31 Dec (UTC+9)")
    #expect(try message("2026-12-31T15:00:00Z") == "00:00 Tokyo, Fri, 1 Jan 2027 (UTC+9)")
  }

  @Test func names_a_zone_by_its_city() {
    let names = ["America/New_York", "America/Argentina/Buenos_Aires", "GMT", "Etc/UTC"]
    #expect(names.map(Words.city) == ["New York", "Buenos Aires", "UTC", "UTC"])
  }
}

struct ClockStyleTests {
  @Test(arguments: [
    (Hours.system, "en_US", "3:05\u{202F}PM"), (.system, "en_GB", "15:05"),
    (.system, "en_US@hours=h23", "15:05"),
    (.twelve, "en_GB", "3:05\u{202F}pm"), (.twentyFour, "en_US", "15:05"),
  ])
  func follows_the_choice_and_the_language(hours: Hours, locale: String, time: String) throws {
    let style = ClockStyle(hours: hours, locale: Locale(identifier: locale))
    #expect(style.time(try moment("2026-12-27T15:05:09Z"), in: .gmt) == time)
  }

  @Test func midnight_and_noon_are_right() throws {
    let twelve = ClockStyle(hours: .twelve, locale: american)
    #expect(twelve.time(try moment("2026-12-27T00:00:00Z"), in: .gmt) == "12:00\u{202F}AM")
    #expect(twelve.time(try moment("2026-12-27T12:00:00Z"), in: .gmt) == "12:00\u{202F}PM")
    let full = ClockStyle(hours: .twentyFour, locale: american)
    #expect(full.time(try moment("2026-12-27T00:00:00Z"), in: .gmt) == "00:00")
  }
}

struct MenuBarTextTests {
  private let places = [
    Place(zoneName: "America/New_York", city: "New York", label: "NYC"),
    Place(zoneName: "Asia/Tokyo", city: "Tokyo"),
    Place(zoneName: "Asia/Kolkata", city: "Mumbai", isInMenuBar: false),
  ]

  private func text(_ places: [Place], _ change: (inout Preferences) -> Void = { _ in }) throws
    -> MenuBarText
  {
    var preferences = Preferences()
    change(&preferences)
    return MenuBarText(
      places: places, at: try moment("2026-12-27T15:30:05Z"), home: try zone("Europe/Amsterdam"),
      preferences: preferences, style: everyday)
  }

  @Test func shows_the_chosen_places_with_the_day_mark() throws {
    let text = try text(places)
    #expect(text.title == "NYC 10:30\u{2003}Tokyo 00:30+1")
    #expect(text.spoken == "NYC, New York, 10:30; Tokyo, 00:30, tomorrow")
  }

  @Test func shows_only_the_time_when_nothing_is_wanted_before_it() throws {
    let plain = places.map { $0.leading(with: .nothing) }
    let text = try text(plain)
    #expect(text.title == "10:30\u{2003}00:30+1")
    #expect(text.spoken == "New York, 10:30; Tokyo, 00:30, tomorrow")
    #expect(try self.text([plain[1]]).title == "00:30+1")
    #expect(try self.text([plain[1]]) { $0.date = .weekday }.title == "Mon 00:30+1")
    let unknown = Place(zoneName: "Mars/Olympus", city: "Olympus", lead: .nothing)
    #expect(try self.text([unknown]).title == "--:--")
    #expect(try self.text([unknown]).spoken == "Olympus, --:--")
  }

  @Test func an_empty_own_text_is_nothing_and_a_long_one_is_cut() throws {
    for empty in ["", "   ", "\n", "\u{200B}"] {
      #expect(try text([places[1].labelled(empty)]).title == "00:30+1")
    }
    let long = try text([places[1].labelled(String(repeating: "m", count: 500))]).title
    #expect(long == String(repeating: "m", count: Place.longestLabel) + " 00:30+1")
  }

  @Test func shows_seconds_and_dates_when_asked() throws {
    #expect(
      try text([places[1]]) { $0.showsSeconds = true }.title == "Tokyo 00:30:05+1")
    #expect(try text([places[1]]) { $0.date = .weekday }.title == "Tokyo Mon 00:30+1")
    #expect(
      try text([places[1]]) { $0.date = .full }.title == "Tokyo Mon 28 Dec 00:30+1")
  }

  @Test func never_shows_a_time_for_an_unknown_zone() throws {
    #expect(try text([Place(zoneName: "Mars/Olympus", city: "Olympus")]).title == "Olympus --:--")
  }

  @Test func is_empty_without_places() throws { #expect(try text([places[2]]).title.isEmpty) }
}
