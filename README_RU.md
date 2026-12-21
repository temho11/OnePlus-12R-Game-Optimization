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

- [Профиль Zenless Zone Zero](profiles/zenless-zone-zero_RU.md)
- [Общий игровой профиль](profiles/multi-game-profile_RU.md)
- [Устройство и условия испытаний](device/device-info_RU.md)
- [Исследование Android Game Mode](research/android-game-mode_RU.md)
- [Использование ADB и безопасность](scripts/README_RU.md)
- [Сбор статистики кадров](scripts/collect_frame_stats.bat)
- [Методика измерения времени кадров](research/frame-time-measurement_RU.md)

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


## Русская инструкция: как применить игровой профиль

Инструкция рассчитана на Windows-компьютер с установленными Android Platform Tools и телефон с включённой отладкой по USB. Root и разблокировка загрузчика не требуются.

### 1. Подготовка

1. Установите Android Platform Tools на компьютер.
2. На телефоне включите параметры разработчика и отладку по USB.
3. Подключите телефон кабелем, разблокируйте экран и подтвердите запрос RSA-авторизации.
4. Откройте терминал в папке, где доступна команда `adb`.
5. Проверьте подключение:

```sh
adb devices
```

В списке устройство должно иметь статус `device`, а не `unauthorized`.

### 2. Найдите пакет нужной игры

Используйте точный идентификатор пакета из таблицы [общего игрового профиля](profiles/multi-game-profile_RU.md). Не вводите название игры вместо package name.

### 3. Сохраните исходные настройки

Перед изменениями выполните:

```sh
adb shell cmd game list-modes PACKAGE_NAME
adb shell cmd game list-configs PACKAGE_NAME
```

Замените `PACKAGE_NAME` на идентификатор игры. Сохраните вывод команд, чтобы знать исходный режим и конфигурацию.

### 4. Примените профиль

Пример для Zenless Zone Zero:

```sh
adb shell cmd game set --fps 60 --downscale 0.9 com.HoYoverse.Nap
adb shell cmd game mode custom com.HoYoverse.Nap
```

Пример общего профиля с коэффициентом 0.85:

```sh
adb shell cmd game set --fps 60 --downscale 0.85 PACKAGE_NAME
adb shell cmd game mode custom PACKAGE_NAME
```

Эти команды задают Android Game Mode вмешательство для выбранного приложения. Они не разгоняют процессор или видеоядро и не гарантируют фактические 60 FPS.

### 5. Проверьте результат

```sh
adb shell cmd game list-modes PACKAGE_NAME
adb shell cmd game list-configs PACKAGE_NAME
```

Затем запустите игру и сравните одинаковую игровую сцену при одинаковых настройках. Обращайте внимание на плавность, качество изображения, нагрев и расход аккумулятора.

### 6. Важные ограничения и возврат

Не применяйте настройки к неизвестным пакетам. Коэффициент downscale может ухудшить чёткость изображения; оптимальное значение зависит от игры.

Универсальная команда сброса в проекте не приводится, поскольку поддерживаемый синтаксис может различаться между версиями Android. Для возврата используйте сохранённую исходную конфигурацию и способ восстановления, проверенный именно на вашей сборке, либо настройки Game Mode на устройстве. Не угадывайте команду сброса.

### 7. Инструменты Windows

- [Скрипт применения профиля](scripts/apply_game_profile.bat)
- [Скрипт сбора диагностики](scripts/collect_game_diagnostics.bat)
- [Скрипт сбора статистики кадров](scripts/collect_frame_stats.bat)

Скрипты опубликованы, но требуют проверки на реальном Windows-компьютере. Сбор `gfxinfo` может не отображать кадры игр, использующих собственный рендеринг Vulkan или OpenGL.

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
