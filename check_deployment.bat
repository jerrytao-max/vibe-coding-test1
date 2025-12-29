@echo off
echo ========================================
echo     佈署狀態檢查 / Deployment Status
echo ========================================
echo.

echo 檢查前端狀態...
echo Frontend URL: https://new-osaka-backend.web.app
curl -s -o nul -w "HTTP Status: %%{http_code}\n" https://new-osaka-backend.web.app

echo.
echo 檢查後端狀態...
echo Backend API: (需要先佈署)
echo 執行 deploy_all.bat 來完成佈署

echo.
echo 當前配置:
echo - Firebase 專案: new-osaka-backend
echo - Cloud Run 區域: asia-east1
echo - 服務名稱: new-osaka-backend

pause