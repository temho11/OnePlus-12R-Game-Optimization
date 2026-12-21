# OnePlus 12R Gaming Optimization

**Language / Язык:** [English](README.md) · [Русский — полная инструкция](README_RU.md)

Open research into Android Game Mode and ADB-based per-game performance profiles, initially tested on the OnePlus 12R (CPH2585).

**Project status: experimental.** Results are device-, firmware-, game- and workload-dependent. This repository does not promise higher real-world FPS or lower temperatures.

## Tested device

- OnePlus 12R, model CPH2585
- Android 16
- OxygenOS build: CPH2585_16.0.5.1302 (EX01)
- Snapdragon 8 Gen 2 platform (SM8550)
- ADB shell access; no root
- Bootloader locked

## Documented experiments

- [Zenless Zone Zero profile](profiles/zenless-zone-zero.md)
- [Multi-game profile](profiles/multi-game-profile.md)
- [Device and test environment](device/device-info.md)
- [Android Game Mode research](research/android-game-mode.md)
- [ADB usage and safety](scripts/README.md)
- [Frame statistics capture](scripts/collect_frame_stats.bat)
- [Frame-time measurement notes](research/frame-time-measurement.md)

## Important distinction

Android's `cmd game` interventions can request an FPS override and render downscaling. They do not overclock the CPU/GPU, guarantee a stable frame rate, or force a game to render at a particular native resolution. Actual behavior depends on Android, the game, and OEM implementation.

## Safety

Commands in this repository modify per-game Game Mode intervention settings. Record the original state before experimenting. Do not apply settings to packages you have not verified. No root, bootloader unlocking, system partition modification, or kernel tuning is required for the documented tests.

## Contributing

Please include the exact device model, Android/OxygenOS build, game version, command output, in-game settings, test duration, and measured frame-time/FPS evidence. Clearly label unverified results.

## License

MIT. See [LICENSE](LICENSE).
