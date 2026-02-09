@echo off
REM ======================================
REM G-Code Generator - Windows Build Script (User Space, No Admin)
REM ======================================
REM This script builds in user space without requiring admin privileges
REM Best for work machines or restricted environments
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo Error: Python is not installed or not in PATH.
    echo.
    echo Please install Python from:
    echo - Microsoft Store (recommended, no admin needed)
    echo - https://www.python.org/downloads/
    echo.
    pause
    exit /b 1
)

echo Step 1: Creating virtual environment in user space...
if exist .venv (
    echo Virtual environment already exists, skipping creation.
) else (
    python -m venv .venv
    if errorlevel 1 (
        echo Error: Failed to create virtual environment.
        echo Make sure you have write permissions in this directory.
        pause
        exit /b 1
    )
)

echo.
echo Step 2: Activating virtual environment...
call .venv\Scripts\activate.bat
if errorlevel 1 (
    echo Error: Failed to activate virtual environment.
    pause
    exit /b 1
)

echo.
echo Step 3: Upgrading pip...
python -m pip install --upgrade pip --quiet

echo.
echo Step 4: Installing dependencies...
python -m pip install -r requirements.txt --quiet
if errorlevel 1 (
    echo Error: Failed to install requirements.
    echo Check that requirements.txt exists and you have internet access.
    pause
    exit /b 1
)

echo.
echo Step 5: Installing PyInstaller...
python -m pip install pyinstaller>=6.0.0 --quiet

echo.
echo Step 6: Building Windows executable...
pyinstaller gcode_generator_windows.spec --clean --noconfirm

if errorlevel 1 (
    echo.
    echo Error: Build failed!
    echo Check the error messages above.
    pause
    exit /b 1
)

echo.
echo ======================================
echo Build Complete!
echo ======================================
echo.
echo Your Windows executable is located at:
echo dist\GCode Generator.exe
echo.
echo This executable is self-contained and can be:
echo - Tested by double-clicking
echo - Distributed to other Windows users
echo - Run without Python installed
echo.
echo Note: Windows Defender may show a warning (false positive).
echo Users can click "More info" then "Run anyway".
echo.
pause
