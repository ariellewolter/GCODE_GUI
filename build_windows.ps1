# G-Code Generator - Windows Build Script (PowerShell)
# ======================================

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "G-Code Generator - Windows Build Script" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
try {
    $pythonVersion = python --version 2>&1
    Write-Host "Found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "Error: Python is not installed or not in PATH." -ForegroundColor Red
    Write-Host "Please install Python 3 from https://www.python.org/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Step 1: Installing PyInstaller..." -ForegroundColor Yellow
python -m pip install --upgrade pip
python -m pip install pyinstaller>=6.0.0

Write-Host ""
Write-Host "Step 2: Building Windows executable..." -ForegroundColor Yellow
pyinstaller gcode_generator_windows.spec --clean

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Build Complete!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Your Windows executable is located at:" -ForegroundColor Green
Write-Host "dist\GCode Generator.exe" -ForegroundColor White
Write-Host ""
Write-Host "You can now:" -ForegroundColor Yellow
Write-Host "1. Test it by double-clicking the .exe"
Write-Host "2. Distribute it to other Windows users"
Write-Host "3. No Python installation needed on target machines!"
Write-Host ""
Read-Host "Press Enter to exit"
