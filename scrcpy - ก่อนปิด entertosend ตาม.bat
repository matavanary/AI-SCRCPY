@echo off
title scrcpy - Thai Keyboard
cd /d "%~dp0"

echo ====================================
echo       scrcpy - Thai Keyboard
echo ====================================
echo.
echo Starting EnterToSend helper...
start "" "EnterToSend.ahk"

echo Connecting Android device...

adb.exe start-server
adb.exe devices

echo.
echo Starting scrcpy with UHID keyboard...
scrcpy.exe --keyboard=uhid --max-size=1200

echo.
echo scrcpy closed.
pause
