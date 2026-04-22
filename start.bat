@echo off
setlocal
cd /d "%~dp0"

echo Starting DJI RC-N1 emulator...
echo Make sure RC-N1 is powered on and connected via the BOTTOM USB-C port.
echo.

where py >nul 2>&1
if %errorlevel%==0 (
	py main.py --profile kamikaze --output xinput
) else (
	where python >nul 2>&1
	if %errorlevel%==0 (
		python main.py --profile kamikaze --output xinput
	) else (
		echo Python was not found in PATH.
		echo Install Python 3 and try again.
		pause
		exit /b 1
	)
)

if not %errorlevel%==0 (
	echo.
	echo Emulator exited with an error.
	echo If auto-detect fails, run: python main.py --list-ports
	pause
)