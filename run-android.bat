@echo off
REM Start Android Emulator
echo Starting Android Emulator...
start "" "%ANDROID_HOME%\emulator\emulator.exe" -avd Pixel_3a_API_34

REM Wait for emulator to boot longer
echo Waiting for emulator to boot (120 seconds)...
timeout /t 120 /nobreak

REM Check ADB connection
adb devices

REM Run Flutter on Android with device timeout
echo Running Flutter app on Android...
flutter run --device-timeout 120

pause
