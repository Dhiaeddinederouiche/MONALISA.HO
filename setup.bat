@echo off
echo ===========================================
echo    MONALISA.HO - Social Network Setup
echo ===========================================
echo.

cd /d "%~dp0"

echo Step 1: Installing dependencies...
npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo Step 2: Creating uploads directory...
if not exist "uploads" mkdir uploads

echo.
echo Step 3: Setting up environment file...
if not exist ".env" (
    copy .env.example .env
    echo.
    echo IMPORTANT: Please edit .env file and add your Google Client ID
    echo Google Client ID: https://console.cloud.google.com/
    notepad .env
)

echo.
echo Step 4: Starting the server...
echo Server will run on http://localhost:3000
echo Press Ctrl+C to stop the server
echo.
npm start