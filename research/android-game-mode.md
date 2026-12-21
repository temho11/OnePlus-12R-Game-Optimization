# Android Game Mode — research notes

## What was tested

The Android Game Manager shell interface was used to inspect and configure per-game interventions:

```sh
adb shell cmd game list-modes PACKAGE_NAME
adb shell cmd game list-configs PACKAGE_NAME
adb shell cmd game set --fps 60 --downscale 0.9 PACKAGE_NAME
adb shell cmd game mode custom PACKAGE_NAME
```

Observed on the primary device:
- Zenless Zone Zero initially reported Performance mode and available modes including Standard and Custom.
- A custom intervention could be set with an FPS override and downscaling ratio.
- The multi-game profile reported Custom mode with scaling 0.85 and FPS override 60 for the tested package IDs.

## What this does not establish

These tests do not demonstrate:
- CPU or GPU frequency control.
- Thermal improvements.
- Guaranteed frame pacing or sustained 60 FPS.
- Identical behavior across games or firmware builds.
- A universal optimal downscaling ratio.

## Further experiments

For reproducible comparisons, capture:
1. Exact device and firmware build.
2. Game version and package name.
3. In-game graphics settings and frame cap.
4. Same gameplay scene and test duration.
5. Average FPS, 1% lows, frame-time graph, and temperature.
6. Battery level and charging state.
7. Baseline profile and intervention profile.

Change one variable at a time. Preserve command output and document how to restore the previous settings using a verified method for that Android build.
