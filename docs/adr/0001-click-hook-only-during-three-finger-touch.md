# The click hook is off except during a three-finger touch, and stays off after a timeout

An active event tap makes macOS wait for the app before delivering a click, so a stalled app can stall every click. Taps don't need one: the app reads raw touches and posts a middle click. A press does, because macOS makes an ordinary left click of it that has to be replaced. We decided to enable the tap only while three fingers rest on the trackpad, and not to re-enable it after macOS disables it for a timeout until the user asks. Presses then become ordinary clicks, which is better than blocking all clicks.

## Considered options

- **An event tap that is always on and re-enabled after a timeout.** Rejected: every click waits for the app, and each re-enabling can start another stall.
- **Taps only, with no active event tap.** The safest choice, but presses should work too.

## Consequences

- Taps ship first. Presses ship only after passing a test under heavy load.
- If the app stalls while the tap is enabled, a click can still be held until macOS disables the tap.
