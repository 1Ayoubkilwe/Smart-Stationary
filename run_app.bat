@echo off
title Smart Stationery Launcher
echo ===================================================
echo   Starting Smart Stationery Management System
echo ===================================================

:: 1. Start MongoDB (Ignore error if already running)
echo.
echo [1/4] Checking MongoDB Service...
net start MongoDB 2>nul
if %errorlevel% equ 0 (
    echo MongoDB started successfully.
) else (
    echo MongoDB might already be running or needs Admin access. Continuing...
)

:: 2. Start Backend API
echo.
echo [2/4] Starting Backend Server (ASP.NET Core)...
start "Stationery Backend API" cmd /k "cd StationeryApi && "C:\Program Files\dotnet\dotnet.exe" run"

:: 3. Start Frontend
echo.
echo [3/4] Starting Frontend (React)...
start "Stationery Frontend" cmd /k "cd stationery-web && npm run dev"

:: 4. Open Browser
echo.
echo [4/4] Opening Application in Browser...
echo Waiting 10 seconds for servers to initialize...
timeout /t 10 /nobreak >nul
start http://localhost:5173/login

echo.
echo ===================================================
echo   System Started! 
echo   - Backend: http://localhost:5112
echo   - Frontend: http://localhost:5173
echo   - Login: admin / password
echo ===================================================
pause
