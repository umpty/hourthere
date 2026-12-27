<img src=".github/logo.svg" width="72" height="72" alt="">

# hourthere

Shows the time in other time zones in the macOS menu bar, for people who work with other countries.

Not released yet.

## Install and update

Needs macOS 15 or newer. Open the disk image and drag hourthere to Applications. To update, quit hourthere first and do the same.

The application is not signed with an Apple certificate. When the disk image was downloaded with a browser, macOS refuses the first start: open System Settings, Privacy & Security, and click Open Anyway.

## Usage

The first start asks for a place. Type a city, a country, a time zone or a short name such as `NYC` or `PST`, and press return. After that the menu bar has the times:

```
New York 10:30   Tokyo 00:30+1
```

The small `+1` is tomorrow and `-1` is yesterday, seen from the Mac.

A click opens all places, with how far they are ahead or behind. When clocks change somewhere within two weeks and the difference with them, the new difference and its first day are there too.

To see what time it is there when it is 15:00 here, drag the slider, type a time and a date, or use the keys:

| Keys | |
|---|---|
| ← → | A quarter of an hour, with ⇧ an hour |
| ⌘C | Copy all places, for a message |
| ⌘, | Settings |
| Escape | Close, and back to the present |

The button behind a time copies only that one: `00:30 Tokyo, Mon 28 Dec (UTC+9)`. The offset is there because in autumn one hour comes twice.

## Configuration

Settings, Places has the list: an own short label, whether it is in the menu bar, and the order, by dragging or with ⌥⌘↑ and ⌥⌘↓. ⌫ removes a place and ⌘Z brings it back.

Settings, General has 12 or 24 hours, seconds, the weekday or date in the menu bar, and opening at login. Without seconds hourthere wakes up once a minute, and not at all when there is nothing to show.

When the menu bar has no room, macOS hides the times. Open hourthere again from Applications for its settings, and choose fewer places or shorter labels.

The rules of every time zone are those of macOS. hourthere opens no network connection and asks for no permission.

## Development

```sh
make check
make bundle
```

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE). The list of cities is made from [GeoNames](https://www.geonames.org/), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), cut down to capitals and cities with at least 100,000 people.
