# Zenless Zone Zero — ADB Game Mode profile

## Device and game

- Device: OnePlus 12R CPH2585
- Android: 16
- Game package: `com.HoYoverse.Nap`
- In-game target: 60 FPS
- Reported in-game graphics preset: Low
- Reported priority: Balanced

## Applied configuration

The following command was applied during testing:

```sh
adb shell cmd game set --fps 60 --downscale 0.9 com.HoYoverse.Nap
adb shell cmd game mode custom com.HoYoverse.Nap
```

The device reported a custom intervention with downscaling ratio 0.9 and FPS override 60. The user reported that the result worked well.

## Interpretation and limitations

- `--fps 60` configures an Android Game Mode FPS intervention; it does not guarantee that the game sustains 60 FPS.
- `--downscale 0.9` requests render downscaling through the Android game intervention framework; visual quality and actual implementation are game/device dependent.
- A later value of 0.2 was briefly tested, but it is not the recommended profile and should not be copied as a normal quality setting.
- The reported positive result is a user observation, not a controlled benchmark.

## Reproduction

First inspect the current mode and interventions:

```sh
adb shell cmd game list-modes com.HoYoverse.Nap
adb shell cmd game list-configs com.HoYoverse.Nap
```

Then apply the configuration above and verify the output. Record game version, scene, duration, frame-time data, and visual quality for future comparisons.
