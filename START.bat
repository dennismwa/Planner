@echo off
echo ========================================
echo    Starting PlannerFlow
echo ========================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed!
    echo Please run SETUP.bat first or install Node.js from https://nodejs.org
    pause
    exit /b 1
)

echo Starting Backend on http://localhost:8000...
start "PlannerFlow Backend" cmd /k "cd /d %~dp0backend && npm run dev"

timeout /t 3 /nobreak >nul

echo Starting Frontend on http://localhost:3000...
start "PlannerFlow Frontend" cmd /k "cd /d %~dp0frontend && npm run dev"

echo.
echo ========================================
echo    PlannerFlow is starting!
echo ========================================
echo.
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:8000/api
echo API Docs: http://localhost:8000/api/docs
echo.
echo Login credentials:
echo   Email:    admin@example.com
echo   Password: DemoPass123!
echo.
echo Press any key to open the site in your browser...
pause >nul

start http://localhost:3000

