@echo off
echo Starting New Osaka Event - Local Development
echo.

echo [1/2] Starting Backend Server...
start "Backend" cmd /k "cd backend && npm start"

timeout /t 3 /nobreak > nul

echo [2/2] Starting Frontend Server...
start "Frontend" cmd /k "cd frontend && firebase serve --host 0.0.0.0 --port 5000"

echo.
echo Development servers starting...
echo Backend: http://localhost:8080
echo Frontend: http://localhost:5000
echo.
pause