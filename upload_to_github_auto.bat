@echo off
echo ========================================
echo    New Osaka Event - GitHub 上傳工具
echo ========================================
echo.

set /p github_url="請輸入你的 GitHub 倉庫 URL: "

if "%github_url%"=="" (
    echo 錯誤：請提供 GitHub 倉庫 URL
    pause
    exit /b 1
)

echo.
echo 正在連接到 GitHub 倉庫...
git remote add origin %github_url%

echo 正在推送代碼到 GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ✅ 成功上傳到 GitHub！
    echo 你的專案現在可以在以下網址查看：
    echo %github_url%
) else (
    echo.
    echo ❌ 上傳失敗，請檢查：
    echo 1. GitHub 倉庫是否存在
    echo 2. 是否有權限訪問該倉庫
    echo 3. 網路連接是否正常
)

echo.
pause