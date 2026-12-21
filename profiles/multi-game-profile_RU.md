# Общий игровой профиль — эксперимент

## Конфигурация

На основном тестовом OnePlus 12R общий профиль был применён к следующим пакетам:

| Игра / приложение | Идентификатор пакета |
|---|---|
| Zenless Zone Zero | `com.HoYoverse.Nap` |
| Wuthering Waves | `com.kurogame.wutheringwaves.global` |
| Haak | `com.blingame.haaktestb` |
| Grimvalor | `com.direlight.grimvalor` |
| Dead Cells | `com.playdigious.deadcells.mobile` |
| Make More | `com.fingersoft.makemore` |
| One More Brick | `com.riftergames.onemorebrick` |
| Warline | `com.farlightgames.warline.gp.global` |

Для каждого указанного пакета применялись команды:

```sh
adb shell cmd game set --fps 60 --downscale 0.85 PACKAGE_NAME
adb shell cmd game mode custom PACKAGE_NAME
```

В выводе системы для проверенных пакетов отображались масштабирование 0.85 и FPS override 60.

## Важно

Это запись о том, что настройки удалось применить. Это не доказывает, что каждая игра действительно работала при 60 FPS или получила одинаковую пользу от одного коэффициента масштабирования.

У игр различаются графические движки, нативное разрешение, ограничения кадров и узкие места производительности.

Перед применением на другом устройстве проверьте идентификатор пакета и текущую конфигурацию. Не копируйте список пакетов вслепую: региональные версии и варианты приложений могут иметь другие идентификаторы.
