# Contributing

This project follows the [umpty handbook](https://github.com/umpty/handbook). Read `process.md` there before the first change.

```sh
make check
```

runs the lint, tests and audit of CI. `make fmt` formats. A change is ready when `make check` passes.

`make bundle` puts the application and a disk image into `dist`.

## Requirements

- macOS with Xcode, for the version of Swift in `.swift-version` or newer
- make, curl, git, jq and openssl
- `make setup` installs the remaining tools

## Views

The tests draw every view without a screen. To look at them:

```sh
mkdir -p /tmp/views && HOURTHERE_PICTURES=/tmp/views swift test
```

## Cities

`Sources/HourthereCore/CityList.swift` is made from the files `cities15000.txt` and `admin1CodesASCII.txt` of [GeoNames](https://download.geonames.org/export/dump/):

```sh
swiftc -package-name hourthere -o .build/cities tools/cities/main.swift Sources/HourthereCore/SearchText.swift
.build/cities cities15000.txt admin1CodesASCII.txt > Sources/HourthereCore/CityList.swift
```

## Old names of time zones

`Sources/HourthereCore/ZoneLinks.swift` has the lines of the file `backward` in the [time zone database](https://www.iana.org/time-zones), old name first:

```sh
awk '/^Link/ {print "    " $3 " " $2}' backward | sort
```

## Live tests

`live/run.sh` installs the disk image and uses it with real keys and a real mouse. It sets the clock and the time zone of the machine, so it only runs on a worker of GitHub, in `live.yml`. Its pictures are an artifact of the run.

Before a release, `soak.yml` uses the panel and the settings for 30 minutes with ten places and seconds, and fails when memory grows. The same without a screen, about 500 seconds shown per minute:

```sh
HOURTHERE_SOAK=30 swift test --filter memory_stays_flat
```

## Deviations

- `release.yml` is not the shared one. It ships the disk image and no archive with the program alone, because without its application the program cannot open at login.
- Coverage is 80 percent. The symbol in the menu bar, the panel on the screen and opening at login are a thin shell that `make check` cannot run. The live tests cover the first two.
- There is no Xcode project and no App Sandbox. The reasons are in [docs/brief.md](docs/brief.md#deviations).
- `.github/platforms` has macOS only, because everything here builds on its frameworks.
