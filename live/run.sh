#!/usr/bin/env bash
set -euo pipefail

if [ "${GITHUB_ACTIONS:-}" != true ]; then
  echo "live tests change the clock and take over the screen, so they only run on a worker of GitHub" >&2
  exit 2
fi

# usage: live/run.sh <image> <directory for the pictures> [minutes of a long test]
image=$1
out=$2
mkdir -p "$out"
sw_vers

mount=$(mktemp -d)
hdiutil attach -quiet -nobrowse -mountpoint "$mount" "$image"
cp -R "$mount/hourthere.app" /Applications/
hdiutil detach -quiet "$mount"
codesign --verify --strict /Applications/hourthere.app
lipo -archs /Applications/hourthere.app/Contents/MacOS/hourthere
du -sh /Applications/hourthere.app "$image"
swiftc -swift-version 5 -suppress-warnings live/*.swift -o "$RUNNER_TEMP/driver"

if [ -n "${3:-}" ]; then
  exec "$RUNNER_TEMP/driver" "$out" "$3"
fi

# The first picture can make macOS ask for something, which would take the keyboard from the first test.
screencapture -x "$out/first.png" || true
sleep 3
pkill -x UserNotificationCenter || true
sleep 1

status=0
for look in light dark; do
  if [ "$look" = dark ]; then
    osascript -e 'tell application "System Events" to tell appearance preferences to set dark mode to true'
    sleep 2
  fi
  mkdir -p "$out/$look"
  "$RUNNER_TEMP/driver" "$out/$look" | tee "$out/$look/result.txt" || status=1
done

open /Applications/hourthere.app
sleep 5
if lsof -nP -a -i -p "$(pgrep -x hourthere)"; then
  echo "it opened a network connection" >&2
  status=1
fi
exit "$status"
