<img src=".github/logo.svg" width="72" height="72" alt="">

# hourthere

Shows the time in other time zones in the macOS menu bar, for people who work with other countries.

## Install and update

Needs macOS 15 or newer, on Apple silicon or Intel. Get the disk image from the [latest release](https://github.com/umpty/hourthere/releases/latest), or in the terminal:

```sh
gh release download --repo umpty/hourthere --pattern '*.dmg'
```

Open it and drag hourthere to Applications. To update, quit hourthere first and do the same. Places and settings stay.

The application is not signed with an Apple certificate. When the disk image was downloaded with a browser, macOS refuses the first start: open System Settings, Privacy & Security, and click Open Anyway.

## Usage

The first start asks for a place. Type a city, a country or a time zone, and press return. `portland, me`, `Den Haag`, `東京`, `NYC`, `PST` and `UTC+5:30` work too. When a name means several places, all of them are at the top with their country and time. After that the menu bar has the times:

```
New York 10:30   Tokyo 00:30+1
```

The small `+1` is tomorrow and `-1` is yesterday, seen from the Mac.

A click with either button opens all places, with how far they are ahead or behind. When clocks change somewhere within two weeks and the difference with them, the new difference and its first day are there too.

To see what time it is there when it is 15:00 here, drag the slider, type a time and a date, or use the keys:

| Keys | |
|---|---|
| ← → | A quarter of an hour, with ⇧ an hour |
| ⌘C | Copy all places, for a message |
| ⌘, | Settings |
| Escape | Close, and back to the present |

The button behind a time copies only that one: `00:30 Tokyo, Mon 28 Dec (UTC+9)`. The offset is there because in autumn one hour comes twice. A date in another year has its year.

## Configuration

Settings, Places has the list: what stands before the time in the menu bar, whether it is there at all, and the order, by dragging or with ⌥⌘↑ and ⌥⌘↓. ⌫ removes a place and ⌘Z brings it back.

Before the time stands the name of the place, an own text of up to 24 characters, or nothing. The panel and VoiceOver always have the name.

Settings, General has 12 or 24 hours, seconds, the weekday or date in the menu bar, opening at login, and a shortcut that opens the panel from every program. There is none until you choose one. Without seconds hourthere wakes up once a minute, and not at all when there is nothing to show.

When the menu bar has no room, macOS hides the times. Open hourthere again from Applications for its settings, and choose fewer places or shorter labels.

The rules of every time zone are those of macOS. hourthere opens no network connection and asks for no permission.

Tried on Apple silicon with macOS 15, 26 and 27. Not tried yet: a Mac with an Intel processor, and a Mac that really slept.

## Development

```sh
make check
make bundle
```

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE). The list of cities is made from [GeoNames](https://www.geonames.org/), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), cut down as [packaging/GEONAMES.txt](packaging/GEONAMES.txt) says.
