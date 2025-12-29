@echo off
echo Testing New Osaka Event APIs...
echo.

echo [1] Testing Local Backend (if running)...
curl -s http://localhost:8080/api/config > nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Local Backend: OK
) else (
    echo ✗ Local Backend: Not running
)

echo.
echo [2] Testing Production Backend...
curl -s https://new-osaka-backend-573072747248.asia-east1.run.app/api/config > nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Production Backend: OK
) else (
    echo ✗ Production Backend: Failed
)

echo.
echo [3] Testing Firebase Hosting...
curl -s https://vibe-coding-jerry.web.app > nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Firebase Hosting: OK
) else (
    echo ✗ Firebase Hosting: Failed
)

echo.
pause