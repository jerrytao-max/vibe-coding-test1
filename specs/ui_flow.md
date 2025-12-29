# UI Flow / 畫面流程

## Main Page (Landing) / 主頁（到達頁）

1.  **Header (頁首)**:

    - **Content**: Event Title, Date, "Guild Shared" Banner.
    - **內容**: 活動標題、日期、「組織共享」橫幅。

2.  **Calculator Section (試算區塊)**:

    - **Input**: "Enter Recharge Amount (TWD)"
    - **輸入**: 「輸入儲值金額 (TWD)」
    - **Output**: "You have X Points" + Progress Bar to next tier.
    - **輸出**: 「目前擁有 X 積分」+ 下一階級進度條。

3.  **Rewards Grid (獎勵列表)**:

    - **Display**: Cards for Copper, Silver, Gold tiers.
    - **顯示**: 銅、銀、金階級的卡片展示。
    - **Highlight**: "Guild Shared" items with special badge/border.
    - **高亮**: 「組織共享」道具需有特殊徽章或邊框。
    - **Action**: "Redeem" button (Active if points >= required).
    - **動作**: 「兌換」按鈕（積分 >= 需求時啟用）。

4.  **Footer (頁尾)**:
    - **Content**: Rules text.
    - **內容**: 規則說明文字。

## Interaction Logic / 互動邏輯

- **Hover (游標懸停)**:

  - Cards scale up, show "1 Person pays, 100 People win" tooltip for Guild items.
  - 卡片放大，組織道具顯示「一人儲值，百人同享」提示框。

- **Click Redeem (點擊兌換)**:
  - **Check**: Check Points.
  - **檢查**: 檢查積分是否足夠。
  - **Success**: Show "Redemption Code / Success Alert".
  - **成功**: 顯示「兌換碼 / 成功提示」。
  - **Fail**: Show "Insufficient Points" & Amount needed.
  - **失敗**: 顯示「積分不足」及所缺金額。
