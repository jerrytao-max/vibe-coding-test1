# Data Model / 資料結構

## EventConfig / 活動設定

```json
{
  "title": "《亂2》歲末累積儲值換好禮",
  "date_range": "2025/12/26 12:00 ~ 2026/01/15 10:00",
  "exchange_rate": 1000,
  // 1000 TWD = 1 Point
  // 1000 台幣 = 1 積分
  "currency": "TWD"
}
```

## RewardItem / 獎勵道具

```json
{
  "id": "string",
  "name": "string",
  // e.g., "歲末寶箱(銅)"
  // 例如："歲末寶箱(銅)"
  "description": "string",
  "tier": "copper | silver | gold",
  "required_points": "number",
  // 100, 300, 1000
  "is_guild_shared": "boolean",
  // True for Guild Boxes
  // 組織寶箱為 True
  "max_beneficiaries": 100
  // Default 100 for guild items
  // 組織道具預設 100 人
}
```

## UserState (Frontend only) / 使用者狀態（僅前端）

```json
{
  "current_recharge_twd": "number",
  "current_points": "number",
  // derived: floor(recharge / 1000)
  // 計算得出：floor(儲值金額 / 1000)
  "redeemed_items": ["string"]
  // list of item IDs
  // 兌換過的道具 ID 列表
}
```
