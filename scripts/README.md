# ADB profile usage

## Requirements

- Android Platform Tools (ADB)
- USB debugging enabled
- Device connected and authorized
- Correct Android package name

## Inspect before changing

```sh
adb devices
adb shell cmd game list-modes PACKAGE_NAME
adb shell cmd game list-configs PACKAGE_NAME
```

## Apply an example profile

For Zenless Zone Zero:

```sh
adb shell cmd game set --fps 60 --downscale 0.9 com.HoYoverse.Nap
adb shell cmd game mode custom com.HoYoverse.Nap
```

For the multi-game profile, replace PACKAGE_NAME with one verified package ID and use the recorded ratio 0.85.

## Verify

```sh
adb shell cmd game list-modes PACKAGE_NAME
adb shell cmd game list-configs PACKAGE_NAME
```

## Safety and rollback

These commands alter per-game intervention settings. Before changing anything, save the output of `list-configs` and note the current mode.

This repository intentionally does not provide a universal rollback command: supported reset syntax and behavior can vary by Android build. Do not guess a reset command. Restore the previous values using syntax verified on the target device, or use the device's Game Mode settings where available.

Never run commands against an unverified package name.
