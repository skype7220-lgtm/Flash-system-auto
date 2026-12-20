@echo off
echo Download Redmi / USB drivers and plug in your phone in fastboot mode.
pause

:wait_device
fastboot devices | findstr /r /c:"fastboot$" >nul
if errorlevel 1 (
    echo Phone not detected. Check USB cable/drivers and press any key to retry...
    pause >nul
    goto :wait_device
)

echo Device detected. Press any key to flash system.img (Ctrl+C to cancel)...
pause

fastboot flash system system.img
if errorlevel 1 (
    echo System not flashed!
    pause
    exit /b 1
)

echo System flashed successfully!
pause
