@echo off
REM ======================================
REM G-Code Generator - Windows Build Script
REM ======================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo Error: Python is not installed or not in PATH.
    echo Please install Python 3 from https://www.python.org/
    pause
    exit /b 1
)

echo Step 1: Installing PyInstaller...
python -m pip install --upgrade pip
python -m pip install pyinstaller>=6.0.0

echo.
echo Step 2: Building Windows executable...
pyinstaller gcode_generator_windows.spec --clean

echo.
echo ======================================
echo Build Complete!
echo ======================================
echo.
echo Your Windows executable is located at:
echo dist\GCode Generator.exe
echo.
echo You can now:
echo 1. Test it by double-clicking the .exe
echo 2. Distribute it to other Windows users
echo 3. No Python installation needed on target machines!
echo.
pause
