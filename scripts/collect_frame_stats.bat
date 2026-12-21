@echo off
setlocal EnableExtensions
title OnePlus 12R - Frame Statistics Capture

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

set /p PACKAGE=Enter Android package name: 
if not defined PACKAGE (
  echo ERROR: Package name is required.
  pause
  exit /b 1
)

set /p DURATION=Capture duration in seconds (30-600) [120]: 
if not defined DURATION set "DURATION=120"
powershell -NoProfile -Command "$n=0; if (-not [int]::TryParse('%DURATION%', [ref]$n) -or $n -lt 30 -or $n -gt 600) { exit 1 }" >nul 2>&1
if errorlevel 1 (
  echo ERROR: Duration must be an integer from 30 to 600 seconds.
  pause
  exit /b 1
)

adb shell pm path "%PACKAGE%" 2>nul | findstr /i "package:" >nul
if errorlevel 1 (
  echo ERROR: Package not found: %PACKAGE%
  pause
  exit /b 1
)

set "REPORT=oneplus_frame_stats.txt"
> "%REPORT%" echo OnePlus 12R - Frame Statistics Capture
>> "%REPORT%" echo Date: %DATE% %TIME%
>> "%REPORT%" echo Package: %PACKAGE%
>> "%REPORT%" echo Duration: %DURATION% seconds
>> "%REPORT%" echo.
>> "%REPORT%" echo DEVICE
adb shell getprop ro.product.model >> "%REPORT%"
adb shell getprop ro.build.version.release >> "%REPORT%"
adb shell getprop ro.build.display.id >> "%REPORT%"
>> "%REPORT%" echo.
>> "%REPORT%" echo DISPLAY SUMMARY BEFORE TEST
adb shell dumpsys display >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo GAME MODE BEFORE TEST
adb shell cmd game list-modes "%PACKAGE%" >> "%REPORT%" 2>&1
adb shell cmd game list-configs "%PACKAGE%" >> "%REPORT%" 2>&1

echo.
echo Prepare the same repeatable gameplay scene now.
echo Keep the phone unplugged or plugged in consistently across comparisons.
echo Launch the game and enter the scene before continuing.
pause

echo.
echo Resetting Android HWUI frame counters...
adb shell dumpsys gfxinfo "%PACKAGE%" reset >nul 2>&1

echo Capturing for %DURATION% seconds. Play the same scene.
timeout /t %DURATION% /nobreak >nul

>> "%REPORT%" echo.
>> "%REPORT%" echo HWUI FRAME STATS
adb shell dumpsys gfxinfo "%PACKAGE%" >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo HWUI FRAME STATS WITH FRAME TIMESTAMPS
adb shell dumpsys gfxinfo "%PACKAGE%" framestats >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo SURFACEFLINGER LAYER LIST
adb shell dumpsys SurfaceFlinger --list >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo DISPLAY SUMMARY AFTER TEST
adb shell dumpsys display >> "%REPORT%" 2>&1
>> "%REPORT%" echo.
>> "%REPORT%" echo GAME MODE AFTER TEST
adb shell cmd game list-modes "%PACKAGE%" >> "%REPORT%" 2>&1
adb shell cmd game list-configs "%PACKAGE%" >> "%REPORT%" 2>&1

echo.
echo Capture complete. Report: %REPORT%
echo IMPORTANT: gfxinfo may not include native Vulkan/OpenGL game frames.
echo Treat this as diagnostic evidence, not a universal FPS benchmark.
echo Review and redact identifiers before sharing the report.
pause
