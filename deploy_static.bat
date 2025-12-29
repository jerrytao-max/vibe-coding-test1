@echo off
echo ========================================================
echo   New Osaka Event - Static Deployment / 靜態佈署
echo ========================================================
echo.

echo [1/1] Deploying to Firebase Hosting / 佈署到 Firebase Hosting...
cd frontend
firebase deploy --only hosting
if %errorlevel% neq 0 (
    echo [ERROR / 錯誤] Firebase deploy failed / Firebase 佈署失敗
    pause
    exit /b %errorlevel%
)
cd ..

echo.
echo ========================================================
echo   DEPLOYMENT SUCCESSFUL! / 佈署成功！
echo ========================================================
echo Frontend URL / 前端網址: https://new-osaka-backend.web.app
echo Type: Static Demo / 類型: 靜態示範
echo.
pause