@echo off
echo ===================================================
echo       Starting 3D Blueprint Designer
echo ===================================================
echo.
echo Checking if ports are available...

:: Check if port 3000 is in use
netstat -ano | find "3000" > nul
if %errorlevel% equ 0 (
    echo Port 3000 is already in use! Please close the application using it.
    pause
    exit /b 1
)

:: Check if port 5000 is in use
netstat -ano | find "5000" > nul
if %errorlevel% equ 0 (
    echo Port 5000 is already in use! Please close the application using it.
    pause
    exit /b 1
)

echo Ports are available!
echo.
echo Frontend URL: http://localhost:3000
echo Backend URL:  http://localhost:5000
echo.
echo Starting servers...
echo.

:: Start the backend server
start "3D Blueprint Backend" cmd /k "cd backend && python app.py"

:: Wait for backend to start
timeout /t 5 /nobreak > nul

:: Install frontend dependencies if needed
cd frontend
if not exist node_modules (
    echo Installing frontend dependencies...
    call npm install
)

:: Start the frontend server
start "3D Blueprint Frontend" cmd /k "npm start"

echo.
echo ===================================================
echo Servers are starting... Please wait a moment.
echo The application will open in your browser shortly.
echo ===================================================