import Foundation
import Testing

@testable import HourthereCore

/// Compares with `zdump`, which reads the time zone files of macOS itself.
struct ZoneTests {
  private struct Change {
    let date: Date
    let offset: Int
  }

  /// The seconds before and at every change of the clock, with the offset from UTC that the files of macOS give.
  private static func changes(of zones: [String]) throws -> [String: [Change]] {
    let process = Process()
    process.executableURL = URL(filePath: "/usr/sbin/zdump")
    process.arguments = ["-V", "-c", "1800,2037"] + zones
    let output = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString)
    FileManager.default.createFile(atPath: output.path, contents: nil)
    defer { try? FileManager.default.removeItem(at: output) }
    process.standardOutput = try FileHandle(forWritingTo: output)
    try process.run()
    process.waitUntilExit()
    try #require(process.terminationStatus == 0)
    let parser = DateFormatter()
    parser.locale = Locale(identifier: "en_US_POSIX")
    parser.timeZone = .gmt
    parser.dateFormat = "MMM d HH:mm:ss yyyy"
    var result: [String: [Change]] = [:]
    for line in try String(contentsOf: output, encoding: .utf8).split(separator: "\n") {
      // Europe/Amsterdam  Sun Mar 28 01:00:00 2027 UT = Sun Mar 28 03:00:00 2027 CEST isdst=1 gmtoff=7200
      let words = line.split(separator: " ")
      try #require(words.count == 16 && words[6] == "UT", "\(line)")
      let date = try #require(parser.date(from: words[2...5].joined(separator: " ")))
      let offset = try #require(Int(words[15].dropFirst("gmtoff=".count)))
      result[String(words[0]), default: []].append(Change(date: date, offset: offset))
    }
    return result
  }

  @Test func agrees_with_macos_around_every_change_of_every_zone() throws {
    let zones = TimeZone.knownTimeZoneIdentifiers
    #expect(zones.count > 400)
    let changes = try Self.changes(of: zones)
    #expect(Set(zones).subtracting(changes.keys).isSubset(of: ["GMT", "UTC"]))
    let start = try moment("2020-01-01T00:00:00Z")
    var compared = 0
    var wrong: [String] = []
    for (name, all) in changes {
      let zone = try zone(name)
      let last = try #require(all.last)
      let present = Change(date: try moment("2036-12-31T23:00:00Z"), offset: last.offset)
      for change in all.filter({ $0.date > start }) + [present] {
        compared += 1
        if Difference(of: zone, to: .gmt, at: change.date).seconds != change.offset {
          wrong.append("\(name) at \(change.date)")
        }
      }
    }
    #expect(wrong.isEmpty)
    #expect(compared > 5000)
  }

  @Test func every_city_has_a_zone_that_macos_knows() {
    let entries = Set(
      CityList.text.split(separator: "\n").map {
        $0.split(separator: ";", omittingEmptySubsequences: false)
      })
    #expect(entries.count > 6000)
    for entry in entries {
      #expect(entry.count == 6)
      #expect(TimeZone(identifier: String(entry[4])) != nil, "\(entry[0])")
    }
  }
}

struct DifferenceTests {
  @Test(arguments: [
    ("Europe/Amsterdam", "2027-03-28T00:59:59Z", "01:59:59", 3600),
    ("Europe/Amsterdam", "2027-03-28T01:00:00Z", "03:00:00", 7200),
    ("Europe/Amsterdam", "2027-10-31T00:59:59Z", "02:59:59", 7200),
    ("Europe/Amsterdam", "2027-10-31T01:00:00Z", "02:00:00", 3600),
    ("America/New_York", "2027-03-14T06:59:59Z", "01:59:59", -18000),
    ("America/New_York", "2027-03-14T07:00:00Z", "03:00:00", -14400),
    ("Australia/Lord_Howe", "2027-04-03T14:59:59Z", "01:59:59", 39600),
    ("Australia/Lord_Howe", "2027-04-03T15:00:00Z", "01:30:00", 37800),
    ("Asia/Kolkata", "2027-01-01T18:29:59Z", "23:59:59", 19800),
    ("Asia/Kathmandu", "2027-01-01T18:15:00Z", "00:00:00", 20700),
    ("Pacific/Chatham", "2027-01-01T10:15:00Z", "00:00:00", 49500),
    ("America/St_Johns", "2027-01-01T03:30:00Z", "00:00:00", -12600),
  ])
  func shows_the_right_time_around_changes_and_with_odd_offsets(
    name: String, date: String, time: String, offset: Int
  ) throws {
    let (zone, date) = (try zone(name), try moment(date))
    #expect(everyday.time(date, in: zone, withSeconds: true) == time)
    #expect(Difference(of: zone, to: .gmt, at: date).seconds == offset)
  }

  @Test(arguments: [
    ("Asia/Tokyo", "Europe/Amsterdam", "2026-12-27T14:59:59Z", 0),
    ("Asia/Tokyo", "Europe/Amsterdam", "2026-12-27T15:00:00Z", 1),
    ("Asia/Tokyo", "Europe/Amsterdam", "2026-12-27T23:00:00Z", 0),
    ("America/New_York", "Europe/Amsterdam", "2026-12-27T23:00:00Z", -1),
    ("America/New_York", "Europe/Amsterdam", "2026-12-28T05:00:00Z", 0),
    ("Pacific/Kiritimati", "Pacific/Pago_Pago", "2026-12-27T10:30:00Z", 2),
    ("Pacific/Pago_Pago", "Pacific/Kiritimati", "2026-12-27T10:30:00Z", -2),
    ("Asia/Tokyo", "Europe/Amsterdam", "2026-12-31T15:30:00Z", 1),
  ])
  func counts_the_days_between_dates(there: String, here: String, date: String, days: Int) throws {
    let difference = Difference(of: try zone(there), to: try zone(here), at: try moment(date))
    #expect(difference.days == days)
  }

  @Test func announces_a_change_that_lasts() throws {
    let (york, amsterdam) = (try zone("America/New_York"), try zone("Europe/Amsterdam"))
    let shift = Shift.next(of: york, to: amsterdam, after: try moment("2027-03-02T09:17:31Z"))
    #expect(shift == Shift(date: try moment("2027-03-14T07:00:00Z"), seconds: -18000))
    let back = Shift.next(of: york, to: amsterdam, after: try moment("2027-03-15T09:00:00Z"))
    #expect(back == Shift(date: try moment("2027-03-28T01:00:00Z"), seconds: -21600))
    #expect(
      Shift.next(of: york, to: amsterdam, after: try moment("2027-02-01T09:00:00Z")) == nil)
  }

  @Test func announces_a_change_up_to_its_last_second() throws {
    let (york, amsterdam) = (try zone("America/New_York"), try zone("Europe/Amsterdam"))
    let change = try moment("2027-03-28T01:00:00Z")
    for before in [1.0, 59, 60, 61, 3599, 3600, 3601, 86_399] {
      let shift = Shift.next(of: york, to: amsterdam, after: change.addingTimeInterval(-before))
      #expect(shift?.date == change, "\(before)")
    }
    #expect(Shift.next(of: york, to: amsterdam, after: change) == nil)
  }

  /// Lord Howe changes by half an hour, half an hour before Sydney does.
  @Test func announces_a_change_at_every_minute_of_looking() throws {
    let (howe, sydney) = (try zone("Australia/Lord_Howe"), try zone("Australia/Sydney"))
    let spring = Shift(date: try moment("2027-10-02T16:00:00Z"), seconds: 0)
    let autumn = Shift(date: try moment("2027-04-03T16:00:00Z"), seconds: 1800)
    for minutes in 40...160 {
      for shift in [spring, autumn] {
        let date = shift.date.addingTimeInterval(Double(-minutes) * 60 - 7)
        #expect(Shift.next(of: howe, to: sydney, after: date) == shift, "\(minutes) minutes before")
      }
    }
  }

  @Test func looks_exactly_two_weeks_ahead() throws {
    let (york, amsterdam) = (try zone("America/New_York"), try zone("Europe/Amsterdam"))
    let change = try moment("2027-03-14T07:00:00Z")
    let edge = change.addingTimeInterval(-14 * 86_400)
    #expect(Shift.next(of: york, to: amsterdam, after: edge) == nil)
    #expect(Shift.next(of: york, to: amsterdam, after: edge.addingTimeInterval(1))?.date == change)
  }

  /// Beirut changes 46 hours after Jerusalem. The hour of looking must not matter.
  @Test func announces_a_short_change_at_every_hour() throws {
    let (jerusalem, beirut) = (try zone("Asia/Jerusalem"), try zone("Asia/Beirut"))
    let change = try moment("2027-03-26T00:00:00Z")
    for hours in 1...200 {
      let date = change.addingTimeInterval(Double(-hours) * 3600 - 17)
      let shift = Shift.next(of: jerusalem, to: beirut, after: date)
      #expect(shift == Shift(date: change, seconds: 3600), "\(hours) hours before")
    }
  }

  @Test func is_silent_about_zones_that_change_in_the_same_night() throws {
    let (york, chicago) = (try zone("America/New_York"), try zone("America/Chicago"))
    let start = try moment("2027-03-13T07:30:00Z")
    // A day later is within the hour between the two changes.
    #expect(Shift.next(of: chicago, to: york, after: start) == nil)
    #expect(
      Shift.next(
        of: try zone("Europe/London"), to: try zone("Europe/Amsterdam"),
        after: try moment("2027-03-27T12:00:00Z")) == nil)
  }
}
