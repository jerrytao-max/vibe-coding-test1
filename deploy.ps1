param (
    [Parameter(Mandatory=$true)]
    [string]$ProjectId
)

$ErrorActionPreference = "Stop"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "New Osaka Event - Automated Deployment" -ForegroundColor Cyan
Write-Host "Project ID: $ProjectId" -ForegroundColor Yellow
Write-Host "==========================================" -ForegroundColor Cyan

# 1. Backend Deployment
Write-Host "`n[1/4] Configuring Project..." -ForegroundColor Green
cmd /c gcloud config set project $ProjectId

Write-Host "`n[2/4] Building Backend Container..." -ForegroundColor Green
Set-Location "backend"
# Using cmd /c to avoid PowerShell script execution policy issues with gcloud shim
cmd /c gcloud builds submit --tag gcr.io/$ProjectId/new-osaka-backend

Write-Host "`n[3/4] Deploying to Cloud Run..." -ForegroundColor Green
cmd /c gcloud run deploy backend-service --image gcr.io/$ProjectId/new-osaka-backend --platform managed --region asia-east1 --allow-unauthenticated

# Get Service URL
$ServiceUrl = cmd /c gcloud run services describe backend-service --platform managed --region asia-east1 --format "value(status.url)"
Write-Host "`nBackend Deployed at: $ServiceUrl" -ForegroundColor Yellow

# 2. Frontend Deployment
Write-Host "`n[4/4] Deploying Frontend to Firebase..." -ForegroundColor Green
Set-Location "../frontend"

# Check if firebase is initialized
if (-not (Test-Path "firebase.json")) {
    Write-Host "Error: firebase.json not found. Please run 'firebase init hosting' manually first if this fails." -ForegroundColor Red
}

cmd /c firebase deploy --only hosting

Write-Host "`n==========================================" -ForegroundColor Cyan
Write-Host "Deployment Complete!" -ForegroundColor Cyan
Write-Host "Please verify the URL output above." -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
