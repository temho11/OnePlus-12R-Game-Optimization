@echo off
setlocal EnableExtensions
title OnePlus 12R - Game Mode Profile

echo ==========================================
echo OnePlus 12R - Android Game Mode Profile
echo ==========================================
echo.

where adb >nul 2>&1
if errorlevel 1 (
  echo ERROR: adb.exe was not found in PATH.
  echo Install Android Platform Tools or run this script from its folder.
  pause
  exit /b 1
)

adb get-state >nul 2>&1
if errorlevel 1 (
  echo ERROR: No authorized ADB device found.
  echo Connect the phone, unlock it, enable USB debugging and accept the prompt.
  adb devices
  pause
  exit /b 1
)

echo Select a known game:
echo 1. Zenless Zone Zero
echo 2. Wuthering Waves
echo 3. Haak
echo 4. Grimvalor
echo 5. Dead Cells
echo 6. Make More
echo 7. One More Brick
echo 8. Warline
echo 9. Enter package name manually
echo.
set /p choice=Choice (1-9): 

set "PACKAGE="
set "DEFAULT_SCALE=0.85"
if "%choice%"=="1" set "PACKAGE=com.HoYoverse.Nap"& set "DEFAULT_SCALE=0.90"
if "%choice%"=="2" set "PACKAGE=com.kurogame.wutheringwaves.global"
if "%choice%"=="3" set "PACKAGE=com.blingame.haaktestb"
if "%choice%"=="4" set "PACKAGE=com.direlight.grimvalor"
if "%choice%"=="5" set "PACKAGE=com.playdigious.deadcells.mobile"
if "%choice%"=="6" set "PACKAGE=com.fingersoft.makemore"
if "%choice%"=="7" set "PACKAGE=com.riftergames.onemorebrick"
if "%choice%"=="8" set "PACKAGE=com.farlightgames.warline.gp.global"
if "%choice%"=="9" set /p PACKAGE=Android package name: 

if not defined PACKAGE (
  echo ERROR: Invalid selection or empty package name.
  pause
  exit /b 1
)

echo.
echo Checking whether the package is installed...
adb shell pm path "%PACKAGE%" 2>nul | findstr /i "package:" >nul
if errorlevel 1 (
  echo ERROR: Package not found on the connected device: %PACKAGE%
  echo Check the package ID before continuing.
  pause
  exit /b 1
)

echo.
echo Recommended scale for this profile: %DEFAULT_SCALE%
set /p FPS=FPS override (30, 40, 45, 60, 90 or 120) [60]: 
if not defined FPS set "FPS=60"
if not "%FPS%"=="30" if not "%FPS%"=="40" if not "%FPS%"=="45" if not "%FPS%"=="60" if not "%FPS%"=="90" if not "%FPS%"=="120" (
  echo ERROR: Unsupported FPS value.
  pause
  exit /b 1
)

set /p SCALE=Downscale ratio (0.50-1.00) [%DEFAULT_SCALE%]: 
if not defined SCALE set "SCALE=%DEFAULT_SCALE%"
powershell -NoProfile -Command "$v=0.0; if (-not [double]::TryParse('%SCALE%', [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, [ref]$v) -or $v -lt 0.5 -or $v -gt 1.0) { exit 1 }" >nul 2>&1
if errorlevel 1 (
  echo ERROR: Scale must be a number from 0.50 to 1.00, for example 0.85.
  pause
  exit /b 1
)

echo.
echo Current mode and intervention:
adb shell cmd game list-modes "%PACKAGE%"
adb shell cmd game list-configs "%PACKAGE%"
echo.
echo About to apply:
echo Package: %PACKAGE%
echo FPS override: %FPS%
echo Downscale ratio: %SCALE%
echo.
echo NOTE: This changes Android Game Mode intervention settings for this package.
echo It does not overclock the CPU/GPU or guarantee the selected FPS.
set /p CONFIRM=Apply this profile? (Y/N): 
if /i not "%CONFIRM%"=="Y" (
  echo Cancelled. No changes made.
  pause
  exit /b 0
)

adb shell cmd game set --fps %FPS% --downscale %SCALE% "%PACKAGE%"
if errorlevel 1 (
  echo ERROR: Android Game Manager reported a failure.
  pause
  exit /b 1
)
adb shell cmd game mode custom "%PACKAGE%"
if errorlevel 1 (
  echo WARNING: Profile values were submitted, but setting Custom mode failed.
)

echo.
echo Verification:
adb shell cmd game list-modes "%PACKAGE%"
adb shell cmd game list-configs "%PACKAGE%"
echo.
echo Finished. Compare actual FPS and frame times in the same game scene.
pause
