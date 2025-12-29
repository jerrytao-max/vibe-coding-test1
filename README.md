# New Osaka Event - 前後端整合專案

## 專案結構
```
├── backend/          # Node.js Express API
├── frontend/         # 靜態前端 (Firebase Hosting)
├── specs/           # 專案規格文件
├── deploy_all.bat   # 一鍵佈署腳本
├── start_dev.bat    # 本地開發啟動
└── test_apis.bat    # API 測試腳本
```

## 快速開始

### 本地開發
1. 安裝依賴：
   ```bash
   cd backend && npm install
   ```

2. 啟動開發環境：
   ```bash
   start_dev.bat
   ```

3. 訪問：
   - 前端：http://localhost:5000
   - 後端 API：http://localhost:8080

### 佈署到生產環境
1. 確保已安裝 Google Cloud CLI 和 Firebase CLI
2. 執行佈署：
   ```bash
   deploy_all.bat
   ```

## API 端點
- `GET /api/config` - 獲取活動配置
- `POST /api/redeem` - 兌換獎勵

## 技術棧
- **後端**: Node.js + Express + CORS
- **前端**: HTML5 + CSS3 + Vanilla JavaScript
- **佈署**: Google Cloud Run + Firebase Hosting
- **容器化**: Docker

## 環境配置
- 開發環境：localhost
- 生產環境：Firebase Hosting + Cloud Run
- API 自動偵測環境並切換端點

## 測試
執行 `test_apis.bat` 檢查所有服務狀態。