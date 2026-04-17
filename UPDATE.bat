@echo off
echo.
echo ===============================================
echo  Brown Residential Command Center - UPDATE
echo ===============================================
echo.
echo Building latest changes...
call npm run build

echo.
echo Deploying to live site...
call netlify deploy --prod --message="Grace updated workflows - %DATE% %TIME%"

echo.
echo ===============================================
echo  ✅ UPDATE COMPLETE!
echo  Your team now has access to the latest version
echo  at the same URL they always use.
echo ===============================================
echo.
pause
