# Brief

| Field | Value |
|---|---|
| Size | application |
| Blueprint | [desktop-app.md](https://github.com/umpty/handbook/blob/main/blueprints/desktop-app.md) |
| Stack | swift |
| Owner | ssl |

## Problem

Whoever works with people in other countries calculates all day: what time is it there, is it tomorrow already, and what will 15:00 here be for them. The clock of macOS shows one time zone. The mistakes come in the weeks in which one country has summer time and the other does not, and with the countries that are half an hour off.

## Users

People with colleagues, customers or family in two to ten places. They want to see the time there without a click, and to put a time in a message that cannot be read wrong.

## Prior art

The three open ones were installed on a worker with macOS 27 and measured for 90 seconds without anybody touching them. Their panels were judged from their pages and their issues.

| Tool | Used or read | Gets right | Gets wrong | We take |
|---|---|---|---|---|
| Clocker 26.13 | Used | The best known one. A slider, labels, seconds | Starts with a setup in three steps. Its issues are full of processor use (4, 8, 41, 126, 133), of times that stand still (33, 83) and of a slider that stayed in the future (17). 10 MB | Its issues, as a list of faults to test |
| Clock Tower 1.1.0 (MIT) | Used | Native, offline, quiet: 5 wakes in 90 s, 20 MB of memory. Its slider covers a day with 23 or 25 hours | Letting go of the slider ends it, so the chosen time cannot be copied. No other day than today. 12 MB | How quiet a clock has to be at least |
| ZoneBar 0.5.4 (MIT) | Used | 19 wakes in 90 s, 18 MB of memory. Times in the menu bar at once | Calendar, Focus and an updater around the clock. 176 cities | Times in the menu bar without a setup |
| Hour, Zone Bar | Read, their pages in the App Store | A slider next to the menu bar clock | Paid, or with purchases inside | |

## What makes this one worth using

- **It tells that a difference is about to change.** `6 h behind from 28 Mar` stands under a place two weeks before, in the weeks in which meetings go wrong. None of these names it on its page.
- **A chosen time goes into a message.** Any time on any day, dragged or typed, copied for one place or all, with the date and the offset, so that also the hour that comes twice can be read in one way only.

## Stack

Swift, because it is an application for macOS only that has to feel like a part of it. Everything it needs is in the system, so it has no dependencies.

## Scope

- One or more places in the menu bar, each with its name, an own short text or only the time.
- 12 or 24 hours, seconds, the weekday or the date, and a mark for another day.
- A panel with all places, their difference, and the change of it.
- A slider and a field for another time and day.
- Copying one time or all of them.
- 8,180 cities and every time zone of macOS, found by name, other names in many languages, country, region, short name or offset, without a network.
- A shortcut that opens the panel from every program, none by default.
- Opening at login.

## Non goals

- Calendars, meetings, weather, sunrise.
- Own formats for each place.
- Analogue faces, widgets, colours.
- Replacing the clock of macOS, which cannot be hidden.

## Worst faults

| Fault | Test |
|---|---|
| A wrong hour around the change to summer time | `agrees_with_macos_around_every_change_of_every_zone` compares with `zdump` for all zones to 2036. `live/main.swift` sets the clock of a Mac to ten seconds before the change |
| Offsets of 30 or 45 minutes | `shows_the_right_time_around_changes_and_with_odd_offsets` |
| The Mac changes time zone or its clock is set | `follows_a_mac_that_travels`, `hears_everything_that_changes_the_time`, `live/main.swift` |
| The Mac wakes from sleep | `a_wake_that_comes_too_early_or_too_late_is_put_right` |
| A second behind the clock of the Mac | `changes_at_the_minute_itself`, and the lag of 60 seconds in `live/main.swift` |
| Waking each second for nothing | `wakes_once_a_minute_without_seconds`, `never_wakes_when_nothing_is_shown`, and the wakes in `live/main.swift` |
| Another place is added than the one that was typed | `every_city_finds_itself_first`, `every_country_finds_itself_first`, `return_adds_the_place_that_stands_first` |
| The chosen time is taken for the present | `looks_at_another_moment_without_touching_the_menu_bar` |

## Updates

A new version is a disk image over the old one, as [desktop-app.md](https://github.com/umpty/handbook/blob/main/blueprints/desktop-app.md) says for programs without a certificate. The copy that is opened last ends the older one. Places and preferences are in the defaults of the user, each under its own key.

## Budgets

They are in [architecture.md](architecture.md#constraints).

## Entry points

They are in [architecture.md](architecture.md#threats).

## Deviations

- **No Xcode project.** Swift Package Manager builds the program, and `make bundle` puts it into an application. There is no store to satisfy, no real identity to sign with and no asset that needs Xcode.
- **No App Sandbox.** Without a certificate every version has another signature, and macOS then asks the user whether the new one may open the container of the old one. The program also ends an older copy of itself, which the sandbox forbids. It reads no files and has no network code.
- **A dispatch source** for the alarm. The reason is in [architecture.md](architecture.md#concurrency).
- **Coverage of 80 percent** instead of 90. The item in the menu bar and the panel on the screen cannot run in `make check`. The live tests cover them.

## Done

- Every test under Worst faults passes, also the live ones on macOS 15, 26 and 27.
- The budgets are met on a worker of GitHub.
- Every view is right in light and dark, with the longest labels and with none.
- Everything works with the keyboard alone.
