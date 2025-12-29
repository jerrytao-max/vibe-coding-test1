const express = require("express");
const cors = require("cors");
const app = express();
const port = process.env.PORT || 8080;

// CORS Configuration for Firebase Hosting
const corsOptions = {
  origin: [
    'http://localhost:3000',
    'http://localhost:5000', 
    'https://vibe-coding-jerry.web.app',
    'https://vibe-coding-jerry.firebaseapp.com'
  ],
  credentials: true
};
app.use(cors(corsOptions));
app.use(express.json());

// Mock Data (Moved from Frontend)
// Real Data from DOCX
const CONFIG = {
    title: "《亂2》歲末累積儲值換好禮",
    date: "2025/12/26 12:00 ~ 2026/01/15 10:00",
    exchange_rate: 1000,
    tiers: [
        {
            id: "copper_box",
            name: "歲末寶箱(銅)",
            points: 100,
            price_twd: 100000,
            description: "隨機獲得以下其一組織寶箱：街頭鬥牛(墨綠/藍/黃/亮綠)、復古運動(墨綠)。",
            is_guild: false,
            image_ref: "copper_box.png",
            contents: [
                { name: "街頭鬥牛服裝(墨綠)", imgs: ["real/image1.jpeg", "real/image2.jpeg"] },
                { name: "街頭鬥牛服裝(藍)", imgs: ["real/image3.jpeg", "real/image4.jpeg"] },
                { name: "街頭鬥牛服裝(黃)", imgs: ["real/image5.jpeg", "real/image6.jpeg"] },
                { name: "街頭鬥牛服裝(亮綠)", imgs: ["real/image7.jpeg", "real/image8.jpeg"] },
                { name: "復古運動服裝(墨綠)", imgs: ["real/image9.jpeg", "real/image10.jpeg"] }
            ]
        },
        {
            id: "silver_box",
            name: "歲末寶箱(銀)",
            points: 300,
            price_twd: 300000,
            description: "隨機獲得以下其一組織寶箱：瑾美、到江、中倫、旺方、北依學生制服。",
            is_guild: false,
            image_ref: "copper_box.png",
            contents: [
                { name: "瑾美學生制服", imgs: ["real/image11.jpeg", "real/image12.jpeg"] },
                { name: "到江學生制服", imgs: ["real/image13.jpeg", "real/image14.jpeg"] },
                { name: "中倫學生制服", imgs: ["real/image15.jpeg", "real/image16.jpeg"] },
                { name: "旺方學生制服", imgs: ["real/image17.jpeg", "real/image18.jpeg"] },
                { name: "北依學生制服", imgs: ["real/image19.jpeg", "real/image20.jpeg"] }
            ] 
        },
        {
            id: "gold_box",
            name: "歲末寶箱(金)",
            points: 1000,
            price_twd: 1000000,
            description: "隨機獲得以下其一稀有服裝：聖誕服裝、夢幻聖誕樹、夢幻聖誕、聖誕巡禮。",
            is_guild: false, 
            guild_desc: "★ 內含稀有服裝 (Rare Costumes) ★", 
            image_ref: "gold_box.png",
            contents: [
                { name: "聖誕服裝", imgs: ["real/image21.jpeg", "real/image22.jpeg"] },
                { name: "夢幻聖誕樹服裝", imgs: ["real/image23.jpeg", "real/image24.jpeg"] },
                { name: "夢幻聖誕服裝", imgs: ["real/image25.jpeg", "real/image26.jpeg"] },
                { name: "聖誕巡禮服裝", imgs: ["real/image27.jpeg", "real/image28.jpeg"] }
            ],
            // Keep concept art as 'Exclusive Preview'
            costumes: [
                { name: "新大阪特攻服 (男) - 概念圖", img: "costume_male.png", desc: "Concept Art" },
                { name: "新大阪特攻服 (女) - 概念圖", img: "costume_female.png", desc: "Concept Art" }
            ]
        }
    ]
};

// API: Get Config
app.get("/api/config", (req, res) => {
  res.json(CONFIG);
});

// API: Redeem (Mock)
app.post("/api/redeem", (req, res) => {
  const { itemId, points } = req.body;

  // Simple verification
  if (!itemId || !points) {
    return res
      .status(400)
      .json({ success: false, message: "Missing parameters" });
  }

  // Mock Success
  res.json({
    success: true,
    message: `Redemption of ${itemId} successful! (Mock Backend)`,
  });
});

app.listen(port, () => {
  console.log(`New Osaka Backend listening on port ${port}`);
});
