# middle-finger

Middle click on a Mac trackpad: tap or press with three fingers.

Needs macOS 15 or later on Apple silicon. Works with the built-in trackpad only.

## Install

1. Download `middle-finger.zip` from the [latest release](https://github.com/HugeLetters/middle-finger/releases/latest), unzip it and move the app to Applications.
2. Open it. macOS will block it, because the app isn't notarised by Apple.
3. Go to **System Settings → Privacy & Security**, scroll down to **Security** and click **Open Anyway**.
4. Allow the app under **Privacy & Security → Accessibility**.

If you use another app for three-finger middle clicks, quit it first, or every tap clicks twice.

To open the app automatically, choose **Start at Login** in its menu bar menu.

You can hide the icon from the same menu. To bring it back, open the app again.

## Build

Install [Blood](https://github.com/anomalyco/blood) 0.0.24, then:

```sh
blood test
./build.sh
```

The app ends up in `build/middle-finger.app`.

macOS forgets the Accessibility permission after each rebuild unless you sign with your own certificate:

```sh
SIGN_AS="My Certificate" ./build.sh
```

## Licence

[GPL 3.0](LICENSE)
