import Foundation
import HourthereCore
import HourthereInterface
import Testing

struct ClockModelTests {
  @Test func wakes_once_a_minute_without_seconds() throws {
    let desk = try Desk()
    var titles: [String] = []
    desk.clock.menuBarChanged = { titles.append($0.title) }
    desk.mac.pass(3600)
    #expect(desk.mac.wakes == 60)
    #expect(titles.count == 60)
    #expect(titles.first == "NYC 10:31\u{2003}Tokyo 00:31+1")
  }

  @Test func wakes_every_second_only_while_seconds_are_seen() throws {
    let desk = try Desk { $0.showsSeconds = true }
    desk.mac.pass(60)
    #expect(desk.mac.wakes == 60)
    desk.clock.isDisplayAsleep = true
    desk.mac.pass(600)
    #expect(desk.mac.wakes == 70)
    desk.clock.isDisplayAsleep = false
    #expect(desk.clock.menuBar.title.hasPrefix("NYC 10:41:10"))
    desk.mac.pass(10)
    #expect(desk.mac.wakes == 80)
  }

  @Test func never_wakes_when_nothing_is_shown() throws {
    let desk = try Desk(places: [mumbai])
    desk.mac.pass(86_400)
    #expect(desk.mac.wakes == 0)
    desk.clock.isPanelOpen = true
    #expect(desk.clock.rows.first?.time == "21:00")
    desk.mac.pass(120)
    #expect(desk.mac.wakes == 2)
    desk.clock.isPanelOpen = false
    #expect(desk.mac.planned == nil)
  }

  @Test func changes_at_the_minute_itself() throws {
    let desk = try Desk("2026-12-27T15:59:59Z")
    #expect(desk.mac.planned?.date == (try moment("2026-12-27T16:00:00Z")))
    desk.mac.pass(0.999)
    #expect(desk.clock.menuBar.title.hasPrefix("NYC 10:59"))
    desk.mac.pass(0.001)
    #expect(desk.clock.menuBar.title.hasPrefix("NYC 11:00"))
  }

  @Test func a_wake_that_comes_too_early_or_too_late_is_put_right() throws {
    let desk = try Desk("2026-12-27T15:59:30Z")
    let action = try #require(desk.mac.planned?.action)
    desk.mac.now = try moment("2026-12-27T15:59:59Z").addingTimeInterval(0.99)
    action()
    #expect(desk.clock.menuBar.title.hasPrefix("NYC 10:59"))
    #expect(desk.mac.planned?.date == (try moment("2026-12-27T16:00:00Z")))
    desk.mac.now = try moment("2026-12-28T03:12:40Z")
    desk.mac.planned?.action()
    #expect(desk.clock.menuBar.title.hasPrefix("NYC 22:12\u{2212}1"))
    #expect(desk.mac.planned?.date == (try moment("2026-12-28T03:13:00Z")))
  }

  @Test func goes_over_the_change_to_summer_time_by_itself() throws {
    let desk = try Desk(
      "2027-03-28T00:59:30Z", home: "America/New_York",
      places: [
        Place(zoneName: "Europe/Amsterdam", city: "Amsterdam")
      ])
    var titles: [String] = []
    desk.clock.menuBarChanged = { titles.append($0.title) }
    desk.mac.pass(90)
    #expect(titles == ["Amsterdam 03:00+1", "Amsterdam 03:01+1"])
  }

  @Test func follows_a_mac_that_travels() throws {
    let desk = try Desk()
    #expect(desk.clock.homeRow.place.city == "Amsterdam")
    #expect(desk.clock.rows[1].detail == "Mon 28 Dec, 8 h ahead")
    desk.mac.zone = try #require(TimeZone(identifier: "Asia/Tokyo"))
    desk.clock.refresh()
    #expect(desk.clock.homeRow.time == "00:30")
    #expect(desk.clock.rows[1].detail == "Same time")
    #expect(desk.clock.menuBar.title == "NYC 10:30\u{2212}1\u{2003}Tokyo 00:30")
  }

  @Test func looks_at_another_moment_without_touching_the_menu_bar() throws {
    let desk = try Desk()
    let title = desk.clock.menuBar.title
    desk.clock.isPanelOpen = true
    desk.clock.choose(try moment("2026-12-27T14:00:00Z"))
    #expect(desk.clock.homeRow.time == "15:00")
    #expect(desk.clock.rows.map(\.time) == ["09:00", "23:00", "19:30"])
    #expect(desk.clock.rows.map(\.days) == [0, 0, 0])
    #expect(desk.clock.menuBar.title == title)
    desk.mac.pass(60)
    #expect(desk.clock.homeRow.time == "15:00")
    #expect(desk.clock.menuBar.title.hasPrefix("NYC 10:31"))
    desk.clock.isPanelOpen = false
    #expect(desk.clock.chosen == nil)
    #expect(desk.clock.homeRow.time == "16:31")
  }

  @Test func the_slider_moves_by_quarters_over_the_day_at_home() throws {
    let desk = try Desk()
    desk.clock.quarter = 60.2
    #expect(desk.clock.homeRow.time == "15:00")
    #expect(desk.clock.quarter == 60)
    desk.clock.move(byQuarters: 1)
    #expect(desk.clock.homeRow.time == "15:15")
    desk.clock.quarter = 95
    desk.clock.move(byQuarters: 1)
    #expect(desk.clock.homeRow.detail == "Mon 28 Dec")
    #expect(desk.clock.quarter == 0)
    desk.clock.returnToNow()
    desk.clock.move(byQuarters: -1)
    #expect(desk.clock.homeRow.time == "16:30")
  }

  @Test func a_chosen_moment_is_a_whole_minute() throws {
    let desk = try Desk()
    desk.clock.choose(try moment("2026-12-27T14:07:43Z"))
    #expect(desk.clock.moment == (try moment("2026-12-27T14:07:00Z")))
    #expect(desk.clock.quarter > 60 && desk.clock.quarter < 61)
  }

  @Test func shows_no_seconds_for_a_chosen_moment() throws {
    let desk = try Desk { $0.showsSeconds = true }
    #expect(desk.clock.homeRow.time == "16:30:10")
    desk.clock.quarter = 60
    #expect(desk.clock.homeRow.time == "15:00")
  }

  @Test func announces_that_the_difference_changes() throws {
    let desk = try Desk("2027-03-16T12:00:00Z")
    #expect(desk.clock.rows[0].detail == "5 h behind")
    #expect(desk.clock.rows[0].shift == "6 h behind from 28 Mar")
    #expect(desk.clock.rows[2].shift == "3 h 30 min ahead from 28 Mar")
    desk.clock.choose(try moment("2027-03-29T12:00:00Z"))
    #expect(desk.clock.rows[0].detail == "6 h behind")
    #expect(desk.clock.rows[0].shift == nil)
  }

  @Test func keeps_a_moment_within_the_years_it_knows() throws {
    let desk = try Desk()
    desk.clock.choose(.distantFuture)
    #expect(desk.clock.moment == ClockModel.choices.upperBound)
    desk.clock.choose(.distantPast)
    #expect(desk.clock.moment == ClockModel.choices.lowerBound)
  }

  @Test func a_place_in_the_search_shows_its_own_time() throws {
    let entry = CityCatalog.Entry(city: "Tokyo", area: "Japan", zoneName: "Asia/Tokyo")
    #expect(try Desk().clock.time(of: entry) == "00:30")
  }

  @Test func copies_one_place_and_all_of_them() throws {
    let desk = try Desk(places: [tokyo, Place(zoneName: "Mars/Olympus", city: "Olympus")])
    desk.clock.copy(desk.clock.rows[0])
    #expect(desk.mac.clipboard == "00:30 Tokyo, Mon 28 Dec (UTC+9)")
    #expect(desk.clock.copied == desk.clock.rows[0].id)
    desk.clock.quarter = 60
    desk.clock.copyAll()
    #expect(
      desk.mac.clipboard
        == "15:00 Amsterdam, Sun 27 Dec (UTC+1)\n23:00 Tokyo, Sun 27 Dec (UTC+9)\nOlympus: unknown time zone"
    )
    #expect(desk.clock.copied == "")
  }

  @Test func does_not_say_copied_when_it_is_not() throws {
    let desk = try Desk(places: [tokyo, Place(zoneName: "Mars/Olympus", city: "Olympus")])
    desk.mac.refusesClipboard = true
    desk.clock.copyAll()
    #expect(desk.clock.copied == nil)
    desk.mac.refusesClipboard = false
    desk.clock.copy(desk.clock.rows[1])
    #expect(desk.mac.clipboard == nil)
    #expect(desk.clock.rows[1].time == "--:--")
  }
}

struct LoginModelTests {
  @Test func says_what_macos_says() throws {
    let mac = try FakeMac(.now, "UTC")
    let login = LoginModel(item: mac)
    login.set(true)
    #expect(login.state == .on)
    login.set(false)
    #expect(login.state == .off)
    mac.refusal = .off
    login.set(true)
    #expect(login.state == .off && login.hasFailed)
    mac.refusal = .refused
    login.set(true)
    #expect(login.state == .refused && !login.hasFailed)
    login.openSettings()
    #expect(mac.hasOpenedSettings)
  }
}

struct PlacesModelTests {
  @Test func every_change_can_be_undone() throws {
    let desk = try Desk()
    let model = PlacesModel(clock: desk.clock)
    model.undo.groupsByEvent = false
    func names() -> [String] { desk.clock.preferences.places.map(\.title) }
    func step(_ body: () -> Void) {
      model.undo.beginUndoGrouping()
      body()
      model.undo.endUndoGrouping()
    }
    var history = [desk.clock.preferences.places]
    let entry = try #require(CityCatalog(locale: Locale(identifier: "en_GB")).search("lima").first)
    let steps: [() -> Void] = [
      { model.add(entry) }, { model.moveUp(tokyo.id) }, { model.moveDown(york.id) },
      { model.label(york.id, "East") }, { model.lead(york.id, with: .nothing) },
      { model.setInMenuBar(tokyo.id, false) },
      { model.move(mumbai.id, to: 0) }, { model.remove([tokyo.id, york.id]) },
    ]
    for body in steps {
      step(body)
      #expect(desk.clock.preferences.places != history.last)
      history.append(desk.clock.preferences.places)
    }
    #expect(names() == ["Mumbai", "Lima"])
    for places in history.dropLast().reversed() {
      model.undo.undo()
      #expect(desk.clock.preferences.places == places)
    }
    for places in history.dropFirst() {
      model.undo.redo()
      #expect(desk.clock.preferences.places == places)
    }
  }

  @Test func moves_stay_inside_the_list() throws {
    let desk = try Desk()
    let model = PlacesModel(clock: desk.clock)
    model.moveUp(york.id)
    model.moveDown(mumbai.id)
    model.move(york.id, to: 99)
    #expect(desk.clock.preferences.places.map(\.city) == ["Tokyo", "Mumbai", "New York"])
    model.move(UUID(), to: 0)
    model.label(UUID(), "x")
    #expect(desk.clock.preferences.places.count == 3)
  }

  @Test func ends_at_the_largest_number_of_places() throws {
    let many = (0..<PreferencesStore.mostPlaces).map { Place(zoneName: "UTC", city: "\($0)") }
    let model = PlacesModel(clock: try Desk(places: many).clock)
    #expect(model.isFull)
    model.add(CityCatalog.Entry(city: "Lima", area: "Peru", zoneName: "America/Lima"))
    #expect(model.places == many)
  }
}
