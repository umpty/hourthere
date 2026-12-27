# Architecture

## Context

hourthere is a menu bar application. It reads the clock, the time zone and the language of the Mac, and the rules of all time zones from Foundation. It opens no network connection. The live tests look for one.

## Components

| Component | Responsible for | May depend on |
|---|---|---|
| `HourthereCore` | Values and rules: places, differences, days with 23 or 25 hours, the next moment that a clock reads differently, every text, the search for cities, preferences. No windows | Foundation |
| `HourthereInterface` | `ClockModel`, which knows what is shown and when it changes, the panel, the settings, and `Application`, which connects the parts | `HourthereCore`, AppKit, SwiftUI |
| `HourthereSystem` | The real alarm, clipboard, login item, and the messages of macOS | `HourthereInterface`, Dispatch, ServiceManagement |
| `HourthereApp` | The item in the menu bar, and the start | All |

The interface reaches the system only through `Surroundings`, so every rule is tested with a clock made for it.

## Concurrency

The main actor owns all state. There is one alarm, for the next moment at which something that is shown reads differently: the next minute, or the next second while seconds are shown and the display is on. When no place is in the menu bar and the panel is closed, there is none.

The alarm is a timer of the kernel on the clock of the wall. A task that sleeps and a timer of the run loop count the time that the Mac is awake, so after sleep, or when the clock is set, they are late or early. The timer of Dispatch is the only public one that is not, which is why there is a dispatch source here although the handbook avoids them. It is strict, because macOS puts off the timers of programs without a window.

When it fires, nothing is counted on: the clock is read again, the texts are made from it, and the next alarm follows from it. An alarm that is early or late puts itself right.

## Data

| What | Where | Format |
|---|---|---|
| Preferences | The defaults of `io.github.umpty.hourthere` | One key for each preference. One that cannot be read falls back alone |
| Places | `places` in the same defaults | JSON, one object for each place. One that cannot be read is left out, and the whole value is kept as `unreadablePlaces` |

The list of cities is part of the program and is only read while somebody searches.

## Flows

**A tick.** The alarm fires, `ClockModel.refresh` reads the clock, the time zone and the locale, and makes the text of the menu bar. The item is only touched when the text is another one.

**A change of the Mac.** The clock is set, the time zone or the language changes, the Mac or its display wakes up: macOS tells it, and the same refresh runs. Foundation keeps the time zone of the Mac in memory, so that is let go of first.

**A click.** Both buttons of the mouse open the panel and close it. There is no menu of the system: opened from a button, it takes the end of the click, and the button then waits for that end and holds up the whole program.

**Another moment.** The slider covers one day at home, from its first to its last quarter of an hour in time that really passes. So the hour that does not exist in spring cannot be chosen, and the hour that comes twice in autumn is there twice. The menu bar stays in the present, and closing the panel ends it.

**A search.** First everything that has the name itself: an offset from UTC or a short name of a time, then cities, countries and regions, each larger city first. When a name means several of these, one of each comes before the rest. After that other names, names that start with the text, and names of which every word fits. Case, accents, spaces, hyphens and apostrophes do not count.

**The shortcut.** It is registered with Carbon, the only public way that needs no permission. macOS refuses one that another program holds for itself alone, and one of macOS, and the settings say so. When the other program shares its keys, both get them.

**A changing difference.** The difference is looked at for every hour of the next 14 days. One that lasts a day or longer is announced with the date at home on which it starts. Zones that change in the same night differ for an hour or a few, and that is left out.

## Threats

| Asset | Entry point | Trust boundary | Threat | Defence |
|---|---|---|---|---|
| The trust in the time | Preferences on disk | Another program of the same user, or another version of macOS | A time zone that macOS does not know, shown as another one | No time at all, in the menu bar, in the panel and in a copied text |
| The menu bar | The label of a place | What is pasted into it | Line breaks, or characters that turn the text around | One line of 24 characters without them |
| The application | Preferences on disk | Another program of the same user | Values that make it fail | Each value and each place is checked on its own |
| The application | The search | What is pasted into it | A text of any length | The first 80 characters count |

Out of scope: a program that already runs as the same user, and a Mac whose own clock is wrong.

## Constraints

macOS 15, 26 and 27, on Apple silicon and Intel. The live tests run on Apple silicon.

New rules for time zones come with macOS. A program that runs keeps those it started with, so after such an update hourthere has to start again. An update of macOS itself does that.

| Budget | Target | Measured by |
|---|---|---|
| Wakes in two minutes without seconds | under 60 | `live/main.swift` |
| Processor in two minutes without seconds | under 0.1 s | `live/main.swift` |
| Seconds behind the clock of the Mac | under 100 ms for 57 of 60 | `live/main.swift` |
| Memory | under 60 MB | `live/main.swift` |
| A search | under 100 ms | A build with optimization, on Apple silicon |
| Disk image | under 4 MB | `make bundle` |

## Design tokens

`Sources/HourthereInterface/Theme.swift` has the sizes. Colours are those of the system.
