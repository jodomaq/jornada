@echo off
REM ComeSesos - Windows Launch Script
REM Double-click this file to run the application

echo ========================================
echo ComeSesos - Quiz Game Application
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.8 or higher from python.org
    echo.
    pause
    exit /b 1
)

echo Python detected:
python --version
echo.

REM Check if dependencies are installed
echo Checking dependencies...
python -c "import pygame, pandas, openpyxl, PIL" >nul 2>&1
if errorlevel 1 (
    echo.
    echo Dependencies not found. Installing...
    echo.
    python -m pip install -r requirements.txt
    if errorlevel 1 (
        echo.
        echo ERROR: Failed to install dependencies
        echo Please run: pip install -r requirements.txt
        echo.
        pause
        exit /b 1
    )
    echo.
    echo Dependencies installed successfully!
    echo.
)

echo Starting ComeSesos...
echo.

REM Run the application
python main.py

if errorlevel 1 (
    echo.
    echo ERROR: Application crashed
    echo.
    pause
)
