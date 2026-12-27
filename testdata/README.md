# Recorded touches

Real touches from the built-in trackpad of a MacBook, 30 seconds each, used by `src/replay_tests.blood`.

| File | What was done |
|---|---|
| `taps.txt` | Three-finger taps |
| `presses.txt` | Pushing the trackpad down with three fingers |
| `swipes.txt` | Three-finger swipes in all directions, including short ones |
| `other.txt` | Scrolling, pinching, clicking and resting a hand |

Each line is one frame: the time in ms, then `id,x,y` for each finger touching, in hundredths of a millimetre. A line with only a time means that every finger has lifted.

| | Touches | Length | Average movement |
|---|---|---|---|
| Taps | 32 | 48–88 ms | up to 0.8 mm |
| Presses | 24 | 144–384 ms | up to 1.2 mm |
| Swipes | 52 | 80–184 ms | at least 5.5 mm |

`taps.txt` also holds two touches that moved 7 and 18 mm. They don't count as taps.
