@echo off
title Smart Reporting System - Startup
color 0A
echo ============================================================
echo     EcoSmart City - Smart Reporting System
echo     Starting Frontend and Node Backend...
echo ============================================================
echo.

:: Kill anything on port 5000 first
echo [1/3] Clearing port 5000...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :5000 2^>nul') do (
    taskkill /F /PID %%a >nul 2>&1
)
echo       Done.
echo.

:: Start Backend in a new window
echo [2/3] Starting Backend (Port 5000)...
start "Backend - Node" cmd /k ""%~dp0backend" && npm install && npm run dev"
echo       Done.
echo.

:: Start Frontend in a new window
echo [3/3] Starting Frontend (Port 3000)...
start "Frontend - Vite" cmd /k ""%~dp0frontend" && if not exist node_modules (npm install) && npm run dev"
echo       Done.
echo.

echo ============================================================
echo   All services started!
echo   Open your browser at: http://localhost:3000
echo ============================================================
echo.
pause
