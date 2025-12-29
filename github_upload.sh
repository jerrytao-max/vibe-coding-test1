#!/bin/bash
# GitHub 自動上傳腳本

echo "========================================="
echo "    New Osaka Event - GitHub 上傳工具"
echo "========================================="
echo ""

# 檢查是否有 GitHub CLI
if command -v gh &> /dev/null; then
    echo "使用 GitHub CLI 建立倉庫..."
    gh repo create new-osaka-event --public --description "《亂2》歲末累積儲值換好禮 - New Osaka Event Page"
    git remote add origin https://github.com/$(gh api user --jq .login)/new-osaka-event.git
    git push -u origin main
    echo "✅ 上傳完成！"
    echo "🌐 倉庫網址: https://github.com/$(gh api user --jq .login)/new-osaka-event"
else
    echo "請手動完成以下步驟："
    echo ""
    echo "1. 前往 https://github.com/new"
    echo "2. 倉庫名稱: new-osaka-event"
    echo "3. 選擇 Public"
    echo "4. 不勾選 'Add a README file'"
    echo "5. 點擊 'Create repository'"
    echo ""
    echo "6. 複製倉庫 URL 並執行："
    echo "   git remote add origin [你的倉庫URL]"
    echo "   git push -u origin main"
    echo ""
    echo "範例："
    echo "git remote add origin https://github.com/username/new-osaka-event.git"
    echo "git push -u origin main"
fi