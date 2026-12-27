<img src=".github/logo.svg" width="72" height="72" alt="">

# hourthere

Shows the time in other time zones in the macOS menu bar, for people who work with other countries.

Not released yet.

## Install and update

```sh
curl -fsSL https://raw.githubusercontent.com/umpty/install/main/install.sh | sh -s -- hourthere
```

Run the same command again to update. With Homebrew: `brew install umpty/tap/hourthere` and `brew upgrade`.

## Usage

```sh
hourthere
hourthere umpty
```

```swift
import Hourthere

print(greet("umpty"))
```

## Development

```sh
make check
```

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
