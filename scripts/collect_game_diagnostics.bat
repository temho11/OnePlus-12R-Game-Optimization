@echo off
setlocal EnableExtensions
title OnePlus 12R - Game Mode Diagnostics

where adb >nul 2>&1
if errorlevel 1 (
  echo ERROR: adb.exe was not found in PATH.
  pause
  exit /b 1
)

adb get-state >nul 2>&1
if errorlevel 1 (
  echo ERROR: No authorized ADB device found.
  adb devices
  pause
  exit /b 1
)

set "REPORT=oneplus_game_diagnostics.txt"
set /p PACKAGE=Enter Android package name to inspect: 
if not defined PACKAGE (
  echo ERROR: Package name is required.
  pause
  exit /b 1
)

> "%REPORT%" echo OnePlus 12R Game Mode Diagnostics
>> "%REPORT%" echo Generated: %DATE% %TIME%
>> "%REPORT%" echo.
>> "%REPORT%" echo Device model:
adb shell getprop ro.product.model >> "%REPORT%"
>> "%REPORT%" echo Android version:
adb shell getprop ro.build.version.release >> "%REPORT%"
>> "%REPORT%" echo OxygenOS build:
adb shell getprop ro.build.display.id >> "%REPORT%"
>> "%REPORT%" echo OTA version:
adb shell getprop ro.build.version.ota >> "%REPORT%"
>> "%REPORT%" echo.
>> "%REPORT%" echo Package:
>> "%REPORT%" echo %PACKAGE%
>> "%REPORT%" echo.
>> "%REPORT%" echo Package installation path:
adb shell pm path "%PACKAGE%" >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo Game modes:
adb shell cmd game list-modes "%PACKAGE%" >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo Game interventions:
adb shell cmd game list-configs "%PACKAGE%" >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo SurfaceFlinger display information:
adb shell dumpsys SurfaceFlinger --display-id >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo Current display service summary:
adb shell dumpsys display >> "%REPORT%" 2>&1

echo.
echo Report saved to %REPORT%
echo Review it and redact personal or device-specific identifiers before sharing.
echo This script only reads information; it does not change Game Mode settings.
pause
