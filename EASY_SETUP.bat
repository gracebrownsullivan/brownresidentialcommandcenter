@echo off
title Brown Residential Command Center - Easy Setup

echo.
echo ========================================================
echo  BROWN RESIDENTIAL COMMAND CENTER - EASY SETUP
echo ========================================================
echo.
echo This will set up your command center for one-click updates.
echo.
echo Prerequisites:
echo - Node.js installed (if not, visit nodejs.org first)
echo - Supabase project created with API keys ready
echo.
pause

echo.
echo Step 1/4: Installing dependencies...
echo ----------------------------------------
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install dependencies.
    echo Please make sure Node.js is installed from nodejs.org
    pause
    exit /b 1
)

echo.
echo Step 2/4: Setting up Netlify connection...
echo ----------------------------------------
echo Opening browser for Netlify login...
call npx netlify login

echo.
echo Now we'll create your site...
call npx netlify init

echo.
echo Step 3/4: Environment Variables Setup
echo ----------------------------------------
echo.
echo Please enter your Supabase details:
echo (You can find these in your Supabase dashboard under Settings > API)
echo.

set /p SUPABASE_URL="Enter your Supabase URL (https://xxx.supabase.co): "
set /p SUPABASE_KEY="Enter your Supabase anon key: "

call npx netlify env:set NEXT_PUBLIC_SUPABASE_URL "%SUPABASE_URL%"
call npx netlify env:set NEXT_PUBLIC_SUPABASE_ANON_KEY "%SUPABASE_KEY%"

echo.
echo Step 4/4: First deployment...
echo ----------------------------------------
echo Building and deploying your site...
call npm run update

echo.
echo ========================================================
echo  🎉 SETUP COMPLETE!
echo ========================================================
echo.
echo Your Brown Residential Command Center is now live!
echo.
echo TO MAKE CHANGES IN THE FUTURE:
echo 1. Edit your workflow files
echo 2. Double-click UPDATE.bat
echo 3. Wait 2-3 minutes
echo 4. Your team has the updates!
echo.
echo Your site URL will be shown above.
echo Share that URL with your team - they can bookmark it
echo and will always see your latest updates automatically.
echo.
pause
