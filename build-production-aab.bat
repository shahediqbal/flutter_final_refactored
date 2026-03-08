@echo off
echo Building PRODUCTION AAB (tradezentrum.com)...
flutter build appbundle --release --dart-define=ENV=production
echo.
echo AAB: build\app\outputs\bundle\release\app-release.aab
pause
