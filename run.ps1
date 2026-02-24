# Task Chatbot - Setup and Run Script
# This script installs Python dependencies and runs the backend

Write-Host "🚀 Task Chatbot - Setup and Run" -ForegroundColor Green
Write-Host ""

# Check if Python is installed
Write-Host "📦 Checking Python installation..." -ForegroundColor Cyan
$pythonCmd = $null
$commands = @("python", "python3", "py")

foreach ($cmd in $commands) {
    try {
        $version = & $cmd --version 2>&1
        if ($version -match "Python") {
            $pythonCmd = $cmd
            Write-Host "✅ Python found: $version" -ForegroundColor Green
            break
        }
    } catch {}
}

if ($null -eq $pythonCmd) {
    Write-Host "❌ Python is not installed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Python from:" -ForegroundColor Yellow
    Write-Host "1. Microsoft Store: Search for 'Python 3.11'" -ForegroundColor White
    Write-Host "2. Or download from: https://www.python.org/downloads/" -ForegroundColor White
    Write-Host ""
    Write-Host "After installing Python, run this script again." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

# Navigate to backend directory
$backendPath = Join-Path $PSScriptRoot "backend"
Write-Host "`n📁 Navigating to: $backendPath" -ForegroundColor Cyan
Set-Location $backendPath

# Install dependencies
Write-Host "`n📦 Installing Python dependencies..." -ForegroundColor Cyan
& $pythonCmd -m pip install --upgrade pip
& $pythonCmd -m pip install -r requirements.txt

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to install dependencies!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "✅ Dependencies installed successfully!" -ForegroundColor Green

# Run the backend
Write-Host "`n🚀 Starting backend server..." -ForegroundColor Green
Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  Backend is running at:" -ForegroundColor Green
Write-Host "  👉 http://localhost:8000" -ForegroundColor Yellow
Write-Host ""
Write-Host "  API Docs: http://localhost:8000/docs" -ForegroundColor White
Write-Host "  Health Check: http://localhost:8000/health" -ForegroundColor White
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

& $pythonCmd app.py
