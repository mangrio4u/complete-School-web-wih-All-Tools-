@echo off
setlocal
echo.
echo ==========================================
echo   GBELS Digital Hub - FORCE Fix & Deploy
echo ==========================================
echo.

:: Check for Node.js
where npm >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js/NPM is not installed! 
    echo Please install it from https://nodejs.org
    pause
    exit /b
)

echo 1. Cleaning local build files...
if exist dist rd /s /q dist
if exist node_modules rd /s /q node_modules
echo.

echo 2. Re-installing clean dependencies...
call npm install
echo.

echo 3. Building for production...
call npm run build
if %errorlevel% neq 0 (
    echo [ERROR] Build failed! Check the errors above.
    pause
    exit /b
)
echo.

echo 4. Deploying to Vercel (WITH FORCE CACHE CLEAR)...
echo (This will clear all old errors from Vercel's memory)
npx vercel --prod --force --yes
echo.
echo 5. Deployment finished.
echo If it still fails, please check your Vercel Dashboard Settings
echo and ensure 'Framework Preset' is set to 'Vite'.
echo.
pause
