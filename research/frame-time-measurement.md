# Frame statistics capture

## Purpose

`collect_frame_stats.bat` captures Android diagnostic output around a repeatable gameplay session.

## Requirements

- Windows and Android Platform Tools (ADB)
- USB debugging enabled and device authorized
- The game installed on the connected phone

## Procedure

1. Close unnecessary background apps.
2. Connect the phone and verify `adb devices`.
3. Run `collect_frame_stats.bat`.
4. Enter the exact package name and a capture duration between 30 and 600 seconds.
5. Start the same repeatable gameplay scene when prompted.
6. Keep graphics settings, scene, phone temperature, battery level, and charging state consistent between comparisons.
7. Review `oneplus_frame_stats.txt`.

## What is collected

- Device model and Android/OxygenOS build
- Display service summary
- Game Mode and intervention configuration
- Android HWUI `dumpsys gfxinfo` frame statistics and framestats
- SurfaceFlinger layer list

## Important limitations

Android `dumpsys gfxinfo` primarily reports frames rendered through Android's HWUI pipeline. Many games use native Vulkan or OpenGL rendering, so their actual game frames may not appear in these statistics. SurfaceFlinger layer listing is included to support further device-specific investigation; this script does not automatically calculate reliable FPS or 1% lows from every game.

For trustworthy comparisons, use the same scene and duration, and combine available device telemetry with an in-game FPS counter or a validated frame-time capture method. Do not treat display refresh rate as game FPS.

This is a read-only diagnostic script. It does not change Game Mode settings, CPU/GPU frequencies, or system configuration.
