@echo off
:: Removes the GoodbyeDPI service and the WinDivert driver service. Run as administrator.
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo This script must be run as administrator.
    pause
    exit /b 1
)

echo Stopping and removing GoodbyeDPI service...
sc stop "GoodbyeDPI"
sc delete "GoodbyeDPI"

:: Make sure no stray instance keeps the driver loaded
taskkill /f /im goodbyedpi.exe >nul 2>&1

echo Stopping and removing WinDivert driver services...
sc stop "WinDivert"
sc delete "WinDivert"
sc stop "WinDivert14"
sc delete "WinDivert14"

echo.
echo Done. If a service shows "marked for deletion", reboot to finish removing it.
pause
