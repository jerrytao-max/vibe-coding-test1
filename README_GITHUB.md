# New Osaka Event - 《亂2》歲末累積儲值換好禮

## 🎮 專案簡介
這是一個為《亂2》遊戲設計的歲末活動頁面，採用前後端分離架構，支援儲值計算、獎勵展示和圖片放大功能。

## 🌐 線上展示
- **主要網址**: https://new-osaka-backend.web.app
- **備用網址**: https://new-osaka-backend.firebaseapp.com

## 🏗️ 專案架構
```
├── backend/          # Node.js Express API
├── frontend/         # 靜態前端 (Firebase Hosting)
├── specs/           # 專案規格文件
├── deploy_all.bat   # 一鍵佈署腳本
├── start_dev.bat    # 本地開發啟動
└── test_apis.bat    # API 測試腳本
```

## ✨ 主要功能
- 🧮 **儲值計算器**: 即時計算積分和進度
- 📊 **進度條**: 視覺化顯示達成進度
- 🎁 **獎勵展示**: 網格佈局展示寶箱
- 🔍 **圖片放大**: 點擊圖片全螢幕查看
- 📱 **響應式設計**: 支援各種裝置
- 🎨 **New Osaka 主題**: 暗色街頭風格

## 🚀 快速開始

### 本地開發
```bash
cd backend && npm install
start_dev.bat
```

### 佈署到生產環境
```bash
deploy_all.bat
```

## 🛠️ 技術棧
- **前端**: HTML5 + CSS3 + Vanilla JavaScript
- **後端**: Node.js + Express + CORS
- **佈署**: Google Cloud Run + Firebase Hosting
- **容器化**: Docker

## 📋 環境配置
- 開發環境：localhost
- 生產環境：Firebase Hosting + Cloud Run
- API 自動偵測環境並切換端點

## 🎯 新增功能
### 圖片放大功能 (v2.0)
- 點擊寶箱內容物圖片可放大查看
- 全螢幕覆蓋顯示
- 動畫效果和主題一致的邊框
- 支援所有裝置

## 📝 API 端點
- `GET /api/config` - 獲取活動配置
- `POST /api/redeem` - 兌換獎勵

## 🧪 測試
執行 `test_apis.bat` 檢查所有服務狀態。

## 📄 授權
© 2025 New Osaka Project. All rights reserved.

## 🤝 貢獻
歡迎提交 Issue 和 Pull Request！