# GitHub 上傳指南

## 步驟 1: 在 GitHub 建立新倉庫
1. 前往 https://github.com
2. 登入你的帳號
3. 點擊右上角的 "+" 按鈕
4. 選擇 "New repository"
5. 輸入倉庫名稱，例如：new-osaka-event
6. 選擇 Public 或 Private
7. **不要勾選** "Add a README file"
8. 點擊 "Create repository"

## 步驟 2: 複製倉庫 URL
建立倉庫後，GitHub 會顯示倉庫 URL，格式如下：
https://github.com/你的用戶名/new-osaka-event.git

## 步驟 3: 執行上傳命令
在專案目錄中執行以下命令（替換 YOUR_GITHUB_URL）：

```bash
git remote remove origin
git remote add origin YOUR_GITHUB_URL
git push -u origin main
```

## 範例：
如果你的 GitHub 用戶名是 "myusername"，倉庫名是 "new-osaka-event"：
```bash
git remote remove origin
git remote add origin https://github.com/myusername/new-osaka-event.git
git push -u origin main
```

## 注意事項：
- 確保你已經登入 GitHub
- 如果是第一次使用 Git，可能需要輸入 GitHub 用戶名和密碼
- 建議使用 Personal Access Token 而不是密碼