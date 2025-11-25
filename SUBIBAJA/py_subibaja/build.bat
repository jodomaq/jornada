@echo off
REM Quick build script for SUBIBAJA

echo ============================================
echo  SUBIBAJA - Build to EXE
echo ============================================
echo.

REM Check if Python is available
python --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Error: Python not found!
    echo Please install Python 3.6 or higher.
    pause
    exit /b 1
)

REM Install/update requirements
echo Installing dependencies...
python -m pip install -r requirements.txt --quiet

REM Run build script
echo.
echo Starting build process...
echo.
python build.py

echo.
echo Build script completed!
pause
