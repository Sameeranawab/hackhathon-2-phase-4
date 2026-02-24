@echo off
echo ===============================================
echo   Task Chatbot - Quick Start
echo ===============================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed!
    echo.
    echo Please install Python from:
    echo 1. Microsoft Store: Search for "Python 3.11"
    echo 2. Or download from: https://www.python.org/downloads/
    echo.
    pause
    exit /b 1
)

echo [OK] Python found!
echo.

REM Navigate to backend directory
cd /d "%~dp0backend"

REM Install dependencies
echo Installing dependencies...
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

if %errorlevel% neq 0 (
    echo [ERROR] Failed to install dependencies!
    pause
    exit /b 1
)

echo.
echo ===============================================
echo   Backend Server Started!
echo ===============================================
echo.
echo   Open in browser:
echo   ^>^> http://localhost:8000
echo.
echo   API Docs: http://localhost:8000/docs
echo   Health:   http://localhost:8000/health
echo.
echo   Press Ctrl+C to stop
echo ===============================================
echo.

REM Run the backend
python app.py
