@echo off
title Smart Reporting System - Frontend
color 0A

rem Change to the frontend directory
cd /d "%~dp0frontend"

rem Install npm dependencies if needed
if not exist "node_modules" (
    echo Installing npm dependencies...
    call npm install
)

rem Launch the Vite development server
echo Starting frontend development server...
call npm run dev

pause
