@echo off
REM SUBIBAJA Launcher for Windows

echo Starting SUBIBAJA...
python main.py

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Error running application!
    echo Make sure Python is installed and dependencies are met.
    echo Run: pip install -r requirements.txt
    pause
)
