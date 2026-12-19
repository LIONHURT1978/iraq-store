@echo off
cd /d "%~dp0"
REM غيّر كلمة مرور المدير قبل تشغيل الموقع على شبكة عامة
set ADMIN_PASSWORD=admin123
set PORT=3000
where node >nul 2>nul
if errorlevel 1 goto nonode
echo Starting Iraqi Marketplace...
echo Marketplace: http://localhost:%PORT%
echo Admin panel: http://localhost:%PORT%/admin
echo Keep this window open while using the marketplace.
echo.
start "" http://localhost:%PORT%
node server.js
echo.
echo The server stopped. Read the error message above.
pause
exit /b
:nonode
echo Node.js is not installed. Install Node.js LTS from https://nodejs.org
pause
