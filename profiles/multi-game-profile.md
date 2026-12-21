# Multi-game profile — experimental

## Configuration

A common profile was applied to the following package IDs on the primary OnePlus 12R test device:

| Game / app | Package |
|---|---|
| Zenless Zone Zero | `com.HoYoverse.Nap` |
| Wuthering Waves | `com.kurogame.wutheringwaves.global` |
| Haak | `com.blingame.haaktestb` |
| Grimvalor | `com.direlight.grimvalor` |
| Dead Cells | `com.playdigious.deadcells.mobile` |
| Make More | `com.fingersoft.makemore` |
| One More Brick | `com.riftergames.onemorebrick` |
| Warline | `com.farlightgames.warline.gp.global` |

For each listed package, the following settings were applied:

```sh
adb shell cmd game set --fps 60 --downscale 0.85 PACKAGE_NAME
adb shell cmd game mode custom PACKAGE_NAME
```

The reported intervention output showed scaling 0.85 and FPS override 60 for each package.

## Important

This is a record of settings successfully applied, not proof that every game rendered at 60 FPS or benefited from the same scaling value. Different games have different rendering pipelines, native resolution behavior, frame caps, and performance bottlenecks.

Before applying to another device, verify the package name and inspect the existing configuration. Do not blindly copy the package list: app variants and regional versions may use different IDs.
