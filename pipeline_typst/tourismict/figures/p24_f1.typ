// =====================================================================
// p24_f1 —— 酒店/旅游评论词云（CeTZ 手工排版重绘）
// 原图：pipeline_typst/tourismict/figures/p24_f1.png（978×591 px）
// 所有词语、字号层级与大致位置按原图逐一量取；最大词为
// experience / food / culture / tourism，其余按视觉权重递减。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 978×591，宽 15.5 cm
#let u = 15.5 / 978
#set page(width: 15.5cm, height: 591 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#2f2f2f")

// 词表：(x, y, 文本, 字号)
#let words = (
  // ---- 上半部 ----
  (383, 115, "light", 6.2), (453, 115, "starving", 6.2), (560, 102, "religion", 7.0),
  (620, 150, "plates", 6.2), (700, 160, "peaceful", 6.8), (763, 150, "real", 6.2),
  (383, 190, "enjoyment", 7.2), (480, 200, "drive", 6.8), (547, 200, "climate", 7.2),
  (223, 220, "suitcase", 7.0), (313, 220, "holiday", 7.6),
  (617, 220, "arrivals", 7.0), (700, 220, "celebration", 7.4),
  (850, 197, "honeymoon", 7.4), (480, 265, "beach", 8.0),
  (567, 265, "attractions", 8.0), (670, 265, "aesthetics", 8.0),
  (767, 260, "tropical", 9.8), (873, 245, "historical", 7.4),
  (167, 285, "meetings", 7.0), (267, 290, "fish", 7.4),
  (327, 265, "designs", 7.4), (383, 270, "breathless", 7.4), (867, 300, "desert", 7.4),
  (407, 320, "beaches", 7.0), (520, 318, "accommodation", 7.0),
  (660, 318, "wildlife", 8.8), (740, 318, "lovers", 7.8), (793, 318, "Scenes", 8.8),
  (100, 350, "reignite", 7.4), (167, 380, "domestic", 7.4),
  (267, 360, "dinner", 7.0), (330, 365, "beautiful", 7.8),
  (30, 410, "temples", 6.6), (113, 435, "international", 7.0),
  (233, 430, "dying", 7.0), (327, 420, "women", 8.8),
  (427, 410, "experience", 13.4), (633, 410, "food", 13.4),
  (747, 415, "game", 6.6), (813, 382, "history", 8.8), (867, 405, "family", 7.4),
  // ---- 下半部 ----
  (43, 313, "tourist", 6.2), (150, 312, "Mosque", 7.4), (233, 318, "exhibition", 7.0),
  (317, 305, "intricate", 6.6), (433, 312, "adventure", 9.8),
  (747, 315, "friends", 7.4), (813, 312, "dance", 7.0),
  (63, 350, "workshop", 6.6), (173, 342, "handicrafts", 6.6), (267, 342, "views", 7.0),
  (360, 342, "games", 9.2), (497, 330, "relax", 6.6), (413, 350, "art", 7.8),
  (613, 330, "culture", 13.4), (737, 340, "Lamu", 6.6),
  (827, 335, "destination", 9.8), (927, 340, "epic", 6.0),
  (163, 365, "heritage", 6.8), (227, 360, "lover", 6.8),
  (310, 385, "leather", 6.6), (403, 378, "industry", 9.8),
  (557, 368, "tourism", 13.4), (673, 355, "deals", 6.6), (740, 355, "nature", 9.8),
  (847, 375, "perfect", 9.8), (137, 393, "races", 6.6), (213, 393, "holidays", 6.8),
  (283, 395, "market", 6.8), (703, 395, "business", 9.8),
  (440, 402, "Safari", 9.8), (497, 390, "city", 6.6), (593, 392, "island", 6.8),
  (163, 422, "Sahara", 6.6), (270, 422, "hospitality", 6.8), (343, 422, "peace", 6.8),
  (467, 435, "Architecture", 9.8), (573, 425, "Dances", 7.0), (743, 422, "events", 7.0),
  (830, 420, "flight", 9.8), (220, 452, "partners", 6.8), (327, 450, "iconic", 6.8),
  (673, 442, "economy", 8.4), (753, 455, "Souk", 6.2), (847, 452, "recipe", 6.2),
  (577, 470, "mountains", 6.2), (430, 485, "Maasai Mara", 8.4),
  (657, 475, "pools", 6.2), (737, 475, "Wildebeest", 6.8),
  (840, 490, "networking", 6.8), (307, 495, "promote", 8.4),
)

#context canvas({
  draw.rect(P(0, 0), P(978, 591), fill: white, stroke: none)
  for (x, y, w, fs) in words {
    draw.content(P(x, y), anchor: "center",
      text(size: fs * 1pt, weight: "bold", fill: ink, w))
  }
})
