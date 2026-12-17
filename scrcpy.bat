@echo off
title scrcpy - Thai Keyboard
cd /d "%~dp0"

echo ====================================
echo       scrcpy - Thai Keyboard
echo ====================================
echo.

powershell -NoProfile -Command "Get-CimInstance Win32_Process | Where-Object { $_.Name -like 'AutoHotkey*' -and $_.CommandLine -like '*EnterToSend.ahk*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }"

if exist "EnterToSend.ahk" (
    echo Starting EnterToSend helper...
    start "" "EnterToSend.ahk"
)

echo Connecting Android device...
adb.exe start-server
adb.exe devices

echo.
echo Starting scrcpy with UHID keyboard...
scrcpy.exe --keyboard=uhid --max-size=1200

echo.
echo Closing EnterToSend helper...
powershell -NoProfile -Command "Get-CimInstance Win32_Process | Where-Object { $_.Name -like 'AutoHotkey*' -and $_.CommandLine -like '*EnterToSend.ahk*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }"
