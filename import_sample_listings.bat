@echo off
chcp 65001 >nul
title Iraqi Marketplace - Import Sample Listings
cd /d "%~dp0"

echo ==========================================
echo   Iraqi Marketplace - D1 Sample Import
echo ==========================================
echo.
echo This imports the original 3 listings and 30 demo display listings.
echo Existing rows are preserved; duplicate IDs are skipped.
echo.
echo Make sure Node.js is installed and Wrangler is authenticated.
echo.

where npx >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js/npm was not found. Install the current Node.js LTS first.
  pause
  exit /b 1
)

npx wrangler d1 execute iraqi-marketplace-db --remote --file migrations/0002_seed_sample_listings.sql
if errorlevel 1 (
  echo.
  echo IMPORT FAILED. Read the Wrangler error above and do not repeat blindly.
  pause
  exit /b 1
)

echo.
echo Import command completed. Verify the row count in D1 Console with:
echo SELECT COUNT(*) AS total_ads FROM properties;
echo Expected total: 33, if the database initially contained the one existing listing.
pause
