@echo off
echo ========================================
echo   使用 Microsoft Edge 完成 GitHub 上傳
echo ========================================
echo.

echo 步驟 1: 開啟 GitHub 建立倉庫頁面...
start msedge "https://github.com/new"

echo.
echo 請在 Edge 瀏覽器中完成以下操作：
echo.
echo 1. 登入你的 GitHub 帳號 (如果尚未登入)
echo 2. 倉庫名稱輸入: new-osaka-event
echo 3. 選擇 Public
echo 4. 不要勾選 "Add a README file"
echo 5. 點擊 "Create repository"
echo.

pause

echo.
echo 步驟 2: 複製倉庫 URL...
echo 建立倉庫後，GitHub 會顯示類似這樣的 URL:
echo https://github.com/你的用戶名/new-osaka-event.git
echo.

set /p repo_url="請貼上你的倉庫 URL: "

if "%repo_url%"=="" (
    echo 錯誤：請提供倉庫 URL
    pause
    exit /b 1
)

echo.
echo 步驟 3: 上傳專案到 GitHub...
git remote add origin %repo_url%
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo           上傳成功！
    echo ========================================
    echo.
    echo 正在開啟你的 GitHub 倉庫...
    start msedge "%repo_url:~0,-4%"
    echo.
    echo 🎉 專案已成功上傳到 GitHub！
    echo 📁 倉庫網址: %repo_url:~0,-4%
    echo 🌐 線上展示: https://new-osaka-backend.web.app
    echo.
) else (
    echo.
    echo ❌ 上傳失敗，請檢查：
    echo 1. 倉庫 URL 是否正確
    echo 2. 是否有權限訪問該倉庫
    echo 3. 網路連接是否正常
)

pause