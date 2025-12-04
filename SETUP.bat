@echo off
echo ========================================
echo    PlannerFlow Setup Script
echo ========================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed!
    echo.
    echo Please install Node.js first:
    echo   1. Go to https://nodejs.org
    echo   2. Download and install the LTS version
    echo   3. Restart this script after installation
    echo.
    pause
    exit /b 1
)

echo [OK] Node.js found!
echo.

REM Setup Backend
echo Setting up Backend...
cd backend

REM Create .env file with YOUR database credentials
echo NODE_ENV=development > .env
echo PORT=8000 >> .env
echo DATABASE_URL=postgresql://vxjtgclw_planner:asEW~8DtkNJ2z07M@localhost:5432/vxjtgclw_planner?schema=public >> .env
echo JWT_SECRET=plannerflow-jwt-secret-key-2024-secure >> .env
echo JWT_REFRESH_SECRET=plannerflow-refresh-secret-key-2024-secure >> .env
echo JWT_EXPIRES_IN=15m >> .env
echo JWT_REFRESH_EXPIRES_IN=7d >> .env
echo CORS_ORIGINS=http://localhost:3000,http://localhost:5173 >> .env
echo SENDGRID_API_KEY=stub >> .env
echo EMAIL_FROM=noreply@plannerflow.io >> .env

echo [OK] Backend .env created
call npm install
echo [OK] Backend dependencies installed

REM Generate Prisma client
call npx prisma generate
echo [OK] Prisma client generated

cd ..

REM Setup Frontend
echo.
echo Setting up Frontend...
cd frontend

REM Create .env file
echo VITE_API_URL=http://localhost:8000/api > .env

call npm install
echo [OK] Frontend dependencies installed

cd ..

echo.
echo ========================================
echo    Setup Complete!
echo ========================================
echo.
echo To start the application:
echo   1. Run START.bat
echo.
echo Or manually:
echo   Backend:  cd backend ^& npm run dev
echo   Frontend: cd frontend ^& npm run dev
echo.
echo Visit: http://localhost:3000
echo Login: admin@example.com / DemoPass123!
echo.
pause

