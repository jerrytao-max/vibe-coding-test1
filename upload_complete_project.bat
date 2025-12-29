@echo off
echo ========================================
echo    New Osaka Event - GitHub 上傳工具
echo ========================================
echo.

echo 請按照以下步驟操作：
echo.
echo 1. 前往 https://github.com
echo 2. 點擊右上角 "+" 按鈕
echo 3. 選擇 "New repository"
echo 4. 輸入倉庫名稱：new-osaka-event
echo 5. 選擇 Public 或 Private
echo 6. 不要勾選 "Add a README file"
echo 7. 點擊 "Create repository"
echo.

set /p github_url="請輸入建立的 GitHub 倉庫 URL (例如: https://github.com/username/new-osaka-event.git): "

if "%github_url%"=="" (
    echo 錯誤：請提供 GitHub 倉庫 URL
    pause
    exit /b 1
)

echo.
echo 正在設定遠端倉庫...
git remote add origin %github_url%

echo 正在推送到 GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo           上傳成功！
    echo ========================================
    echo 你的專案現在可以在以下網址查看：
    echo %github_url:~0,-4%
    echo.
    echo 專案包含：
    echo - 前端 (Firebase Hosting)
    echo - 後端 (Node.js + Express)
    echo - 部署腳本
    echo - 圖片資源
    echo - 文檔說明
    echo.
) else (
    echo.
    echo ========================================
    echo           上傳失敗
    echo ========================================
    echo 可能的原因：
    echo 1. GitHub 倉庫不存在或 URL 錯誤
    echo 2. 沒有權限訪問該倉庫
    echo 3. 網路連接問題
    echo 4. 需要先登入 GitHub
    echo.
    echo 解決方案：
    echo 1. 檢查倉庫 URL 是否正確
    echo 2. 確認已登入 GitHub 帳號
    echo 3. 嘗試使用 Personal Access Token
    echo.
)

pause