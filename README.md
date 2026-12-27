# middle-finger

Middle click with a three-finger tap on a Mac trackpad.

**Status:** early. Taps are built but not yet proven in daily use, and there is no release yet. Three-finger presses come next.

- It stays out of the way of normal clicks: taps need no event tap, so macOS never waits for this app before delivering a click.
- It tells a tap from the start of a three-finger swipe, and does nothing when in doubt.
- Its menu bar icon has Pause, Start at Login and Quit. There are no other settings.

It needs macOS 15 or later on Apple silicon, and supports the built-in trackpad only.

## Build it

Install [Blood](https://github.com/anomalyco/blood) 0.0.24, then:

```sh
blood test
./build.sh
```

Open `build/middle-finger.app` and allow it under **System Settings → Privacy & Security → Accessibility**, which it needs to post clicks. If another app already turns three-finger taps into middle clicks, quit it first, or every tap clicks twice.

Without a signing certificate, macOS asks for that permission again after each rebuild. To avoid that, pass the name of a code signing certificate from your keychain:

```sh
SIGN_AS="My Certificate" ./build.sh
```

## How it's put together

| File in `src/` | What it does |
|---|---|
| `touch.blood` | The frame of finger positions every touch source reports |
| `trackpad.blood` | Reads the built-in trackpad. Another device is another `TouchSource` |
| `recogniser.blood` | Tells taps from everything else |
| `settings.blood` | The tap limits. Saved settings would be another `SettingsStore` |
| `session.blood` | Joins the parts, and holds the rules for when a tap may click |
| `click.blood` | Posts the middle click |
| `menu.blood` | The menu bar icon |

[GLOSSARY.md](GLOSSARY.md) explains the terms, `docs/adr/` records the decisions, and [testdata/](testdata/README.md) holds the recorded touches the tests replay.

## Licence

[GPL 3.0](LICENSE)
