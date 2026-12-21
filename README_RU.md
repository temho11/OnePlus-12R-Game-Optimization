# Оптимизация игр на OnePlus 12R

Открытое исследование Android Game Mode и ADB-профилей для отдельных игр. Первоначальные испытания проведены на OnePlus 12R (CPH2585).

**Статус проекта: экспериментальный.** Результаты зависят от устройства, прошивки, игры и нагрузки. Репозиторий не обещает гарантированного роста FPS или снижения температуры.

## Проверенное устройство

- OnePlus 12R, модель CPH2585
- Android 16
- OxygenOS CPH2585_16.0.5.1302 (EX01)
- Платформа Snapdragon 8 Gen 2 (SM8550)
- ADB shell, без root
- Загрузчик заблокирован

## Документированные эксперименты

- [Профиль Zenless Zone Zero](profiles/zenless-zone-zero.md)
- [Общий игровой профиль](profiles/multi-game-profile.md)
- [Устройство и условия испытаний](device/device-info.md)
- [Исследование Android Game Mode](research/android-game-mode.md)
- [Использование ADB и безопасность](scripts/README.md)
- [Сбор статистики кадров](scripts/collect_frame_stats.bat)
- [Методика измерения времени кадров](research/frame-time-measurement.md)

## Важное уточнение

Команды `cmd game` позволяют задать для игры вмешательства Game Mode: ограничение/переопределение FPS и масштабирование рендеринга. Это не разгон CPU/GPU, не гарантия стабильного FPS и не принудительная установка конкретного нативного разрешения. Реальный эффект зависит от Android, игры и реализации производителя.

## Безопасность

Перед экспериментами записывайте исходную конфигурацию. Не применяйте настройки к неизвестным пакетам. Для описанных испытаний не требуются root, разблокировка загрузчика, изменение системных разделов или ядра.

## Участие

При публикации результатов указывайте модель устройства, точную сборку Android/OxygenOS, версию игры, вывод команд, внутриигровые настройки, длительность теста и измерения FPS/frame time. Непроверенные результаты обязательно помечайте.


## Полная документация на русском языке

- [Устройство и среда тестирования](device/device-info_RU.md)
- [Профиль Zenless Zone Zero](profiles/zenless-zone-zero_RU.md)
- [Общий игровой профиль](profiles/multi-game-profile_RU.md)
- [Исследование Android Game Mode](research/android-game-mode_RU.md)
- [Измерение времени кадров](research/frame-time-measurement_RU.md)
- [Инструкция по ADB-профилям](scripts/README_RU.md)

Англоязычные оригиналы сохранены рядом с русскими переводами.

## Поисковые запросы и ключевые слова

Проект посвящён исследованию производительности Android-игр на OnePlus 12R, настройке Android Game Mode и применению игровых профилей через ADB.

Русские поисковые фразы:

- оптимизация игр на Android и OnePlus 12R;
- как повысить стабильность FPS на OnePlus 12R;
- настройка игрового режима Android через ADB;
- Android Game Mode и Custom Mode;
- настройка FPS и downscale для Android-игр;
- оптимизация Snapdragon 8 Gen 2 без root;
- измерение времени кадра и frame pacing на Android;
- игровой профиль для Zenless Zone Zero;
- настройки производительности Wuthering Waves на Android;
- диагностика производительности игр через ADB.

English search terms:

- OnePlus 12R gaming optimization;
- Android gaming performance tuning;
- Android Game Mode ADB commands;
- per-game FPS override and downscaling;
- Snapdragon 8 Gen 2 gaming performance;
- Android frame time and frame pacing;
- Zenless Zone Zero OnePlus 12R settings;
- non-root Android game optimization;
- ADB game performance diagnostics.

> Важно: ключевые слова описывают содержание опубликованных исследований. Применение FPS override или downscale не гарантирует фактический FPS, улучшение frame pacing или снижение температуры. Результаты необходимо проверять отдельно для каждой игры, версии прошивки и устройства.
