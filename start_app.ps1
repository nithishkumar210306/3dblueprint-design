# 3D Blueprint Designer - Automated Startup Script
# This script starts both backend and frontend servers automatically

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "    3D Blueprint Designer - Automated Startup" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Check MongoDB configuration
Write-Host "Checking MongoDB configuration..." -ForegroundColor Yellow

# Check for environment variable first
if ($env:MONGO_URI) {
    Write-Host "MongoDB URI found in environment variable" -ForegroundColor Green
} else {
    Write-Host "Tip: Set MONGO_URI environment variable for quick setup" -ForegroundColor Cyan
}

$configFile = "backend\config.py"
if (Test-Path $configFile) {
    $configContent = Get-Content $configFile -Raw
    if ($configContent -match "your_username|cluster0.xxxxx" -and -not $env:MONGO_URI) {
        Write-Host "MongoDB configuration needs to be updated!" -ForegroundColor Yellow
        Write-Host "The app will run in demo mode (data won't persist)" -ForegroundColor Gray
        Write-Host ""
        Start-Sleep -Seconds 2
    } else {
        Write-Host "MongoDB configuration ready" -ForegroundColor Green
    }
}

# Start Backend Server
Write-Host ""
Write-Host "Starting Backend Server..." -ForegroundColor Green
$backendPath = Join-Path $PSScriptRoot "backend"
Set-Location $backendPath

# Check if virtual environment exists
if (-not (Test-Path "venv")) {
    Write-Host "Creating Python virtual environment..." -ForegroundColor Yellow
    python -m venv venv
}

# Activate virtual environment and start server
Write-Host "Activating virtual environment..." -ForegroundColor Yellow
& "venv\Scripts\python.exe" -m pip install -q -r requirements.txt 2>&1 | Out-Null

Write-Host "Starting Flask server on http://localhost:5000..." -ForegroundColor Cyan
$backendCmd = "cd '$backendPath'; .\venv\Scripts\python.exe app.py"
Start-Process powershell -ArgumentList "-NoExit", "-Command", $backendCmd -WindowStyle Normal

# Wait for backend to start
Start-Sleep -Seconds 5

# Test backend connection
try {
    $response = Invoke-WebRequest -Uri "http://localhost:5000/api/health" -UseBasicParsing -TimeoutSec 5 -ErrorAction SilentlyContinue
    Write-Host "Backend server is running!" -ForegroundColor Green
} catch {
    Write-Host "Backend server is starting..." -ForegroundColor Yellow
}

# Start Frontend Server
Write-Host ""
Write-Host "Starting Frontend Server..." -ForegroundColor Green
$frontendPath = Join-Path $PSScriptRoot "frontend"
Set-Location $frontendPath

# Check if node_modules exists
if (-not (Test-Path "node_modules")) {
    Write-Host "Installing npm dependencies (this may take a few minutes)..." -ForegroundColor Yellow
    npm install --legacy-peer-deps
}

Write-Host "Starting React development server on http://localhost:3000..." -ForegroundColor Cyan
$frontendCmd = "cd '$frontendPath'; npm start"
Start-Process powershell -ArgumentList "-NoExit", "-Command", $frontendCmd -WindowStyle Normal

# Wait for frontend to start compiling
Start-Sleep -Seconds 10

# Return to root directory
Set-Location $PSScriptRoot

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "                    Setup Complete!" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Backend Server: http://localhost:5000" -ForegroundColor Green
Write-Host "Frontend Server: http://localhost:3000" -ForegroundColor Green
Write-Host ""
Write-Host "Note: Frontend takes 15-30 seconds to compile on first run" -ForegroundColor Yellow
Write-Host "Open your browser and navigate to: http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "To stop servers, close the PowerShell windows" -ForegroundColor Yellow
Write-Host ""

# Open browser automatically after delay
Start-Sleep -Seconds 5
Write-Host "Opening browser..." -ForegroundColor Cyan
Start-Process "http://localhost:3000"
