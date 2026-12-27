# middle-finger

Middle click with three fingers on a Mac trackpad: tap lightly, or press until it clicks.

- **It stays out of the way of normal clicks.** Taps need no event tap at all. Presses need one, but it's only on while three fingers rest on the trackpad, for half a second at most. If macOS ever finds it too slow, presses stay off until you turn them back on.
- **It tells a tap from the start of a three-finger swipe**, and does nothing when in doubt.
- **It's small.** The menu bar icon has Pause, Start at Login and Quit. There are no other settings.

It needs macOS 15 or later on Apple silicon, and supports the built-in trackpad only.

## Install it

1. Download `middle-finger.zip` from the [latest release](https://github.com/HugeLetters/middle-finger/releases/latest), unzip it and move the app to Applications.
2. Open it. macOS blocks it, because the app isn't notarised: that takes a paid Apple developer account.
3. Go to **System Settings → Privacy & Security**, scroll down to **Security** and click **Open Anyway**. The button is there for about an hour after you tried to open the app.
4. Allow it under **Privacy & Security → Accessibility**, which it needs to post clicks and to replace a press's ordinary click.

If another app already turns three-finger taps into middle clicks, quit it first, or every tap clicks twice.

## Build it

Install [Blood](https://github.com/anomalyco/blood) 0.0.24, then:

```sh
blood test
./build.sh
```

Open `build/middle-finger.app` and allow it under **System Settings → Privacy & Security → Accessibility**.

Without a signing certificate, macOS asks for that permission again after each rebuild. To avoid that, pass the name of a code signing certificate from your keychain:

```sh
SIGN_AS="My Certificate" ./build.sh
```

## How it's put together

| File in `src/` | What it does |
|---|---|
| `touch.blood` | The frame of finger positions every touch source reports |
| `trackpad.blood` | Reads the built-in trackpad. Another device is another `TouchSource` |
| `recogniser.blood` | Tells taps and possible presses from everything else |
| `hook.blood` | Replaces a press's ordinary click |
| `settings.blood` | The tap and press limits. Saved settings would be another `SettingsStore` |
| `session.blood` | Joins the parts, and holds the rules for when a tap may click |
| `click.blood` | Posts the middle click |
| `menu.blood` | The menu bar icon |

[GLOSSARY.md](GLOSSARY.md) explains the terms, `docs/adr/` records the decisions, and [testdata/](testdata/README.md) holds the recorded touches the tests replay.

## Licence

[GPL 3.0](LICENSE)
