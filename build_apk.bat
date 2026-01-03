@echo off
echo ========================================
echo   Nasheed Alarm App - Build Script
echo ========================================
echo.

echo [1/4] Cleaning project...
call flutter clean

echo.
echo [2/4] Getting dependencies...
call flutter pub get

echo.
echo [3/4] Building APK (Release)...
call flutter build apk --release

echo.
echo [4/4] Build complete!
echo.
echo APK location: build\app\outputs\flutter-apk\app-release.apk
echo.
pause
