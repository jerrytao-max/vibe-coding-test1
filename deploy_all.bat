@echo off
setlocal

:: --- CONFIGURATION ---
:: PLEASE SET YOUR GOOGLE CLOUD PROJECT ID HERE
set PROJECT_ID=new-osaka-backend
set REGION=asia-east1
set SERVICE_NAME=new-osaka-backend
set IMAGE_NAME=gcr.io/%PROJECT_ID%/%SERVICE_NAME%

echo ========================================================
echo   New Osaka Event Page - Deployment Script (DevOps)
echo ========================================================
echo Project: %PROJECT_ID%
echo Service: %SERVICE_NAME%
echo Region: %REGION%
echo.

:: Check if gcloud is installed
gcloud version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Google Cloud CLI not found. Please install gcloud.
    pause
    exit /b 1
)

:: Check if firebase CLI is installed
firebase --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Firebase CLI not found. Please install firebase-tools.
    pause
    exit /b 1
)

echo [1/4] Building Docker Image...
cd backend
cmd /c "gcloud builds submit --tag %IMAGE_NAME%"
if %errorlevel% neq 0 (
    echo [ERROR] Build failed.
    pause
    exit /b %errorlevel%
)
cd ..

echo.
echo [2/4] Deploying to Cloud Run...
cmd /c "gcloud run deploy %SERVICE_NAME% --image %IMAGE_NAME% --region %REGION% --platform managed --allow-unauthenticated --port 8080 --memory 512Mi --cpu 1"
if %errorlevel% neq 0 (
    echo [ERROR] Cloud Run deploy failed.
    pause
    exit /b %errorlevel%
)

echo.
echo [3/4] Getting Cloud Run Service URL...
for /f "tokens=*" %%i in ('gcloud run services describe %SERVICE_NAME% --region %REGION% --format="value(status.url)"') do set SERVICE_URL=%%i
echo Backend URL: %SERVICE_URL%

echo.
echo [4/4] Deploying Frontend to Firebase Hosting...
cd frontend
cmd /c "firebase deploy --only hosting"
if %errorlevel% neq 0 (
    echo [ERROR] Firebase deploy failed.
    pause
    exit /b %errorlevel%
)
cd ..

echo.
echo ========================================================
echo   DEPLOYMENT SUCCESSFUL!
echo ========================================================
echo Backend: %SERVICE_URL%
echo Frontend: https://%PROJECT_ID%.web.app
echo.
pause
