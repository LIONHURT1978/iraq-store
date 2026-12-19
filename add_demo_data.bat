@echo off
cd /d "%~dp0"
node add_demo_data.js
echo.
echo If successful, restart the marketplace server.
pause
