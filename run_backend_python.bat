@echo off
title Smart Reporting System - Backend (Python)
color 0A

rem Change to the backend-python directory
cd /d "%~dp0backend-python"

rem Create virtual environment if it doesn't exist
if not exist "venv\Scripts\activate.bat" (
    echo Creating virtual environment... 
    python -m venv venv
)

rem Activate the virtual environment
call venv\Scripts\activate.bat

rem Install Python dependencies if requirements.txt exists
if exist "requirements.txt" (
    echo Upgrading pip, setuptools, wheel...
    python -m pip install --upgrade pip setuptools wheel
    echo Installing Pillow separately (pre‑built wheel)...
    pip install --prefer-binary Pillow==10.2.0
    echo Installing Python dependencies...
    pip install --prefer-binary -r requirements.txt
) else (
    echo No requirements.txt found.
)

rem Start the Flask server
echo Starting Flask server...
python app.py

pause
