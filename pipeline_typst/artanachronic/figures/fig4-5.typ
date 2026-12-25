// =====================================================================
// 图 4-5 —— 钉在白色画布/墙面上的抽象风景绘画，左下为双联电灯开关。
// 原图：figures/fig4-5.png（642×591 px）
// 说明：原作为照片，绘画的笔触与颜料质感以多边形色块与线条矢量示意，
// 色块分布（左上深褐岩石、右上橄榄色坡地、中部蓝紫水流、白色斜向留白、
// 底部黄褐与深蓝笔触）与画面布局对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 642
#let H = 591
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f3f2f0"), stroke: none)

  // 白色画布/塑料布（主画面）
  draw.line(P(12, 86), P(640, 54), P(642, 558), P(12, 558), close: true, fill: rgb("#ecebe9"), stroke: 0.4pt + rgb("#dad8d6"))
  // 画布折痕与反光
  draw.line(P(42, 88), P(18, 320), P(12, 556), stroke: 0.5pt + rgb("#dddcd9"))
  draw.line(P(20, 110), P(34, 500), stroke: 0.4pt + rgb("#e2e1de"))
  draw.line(P(20, 84), P(40, 104), stroke: 0.6pt + rgb("#c9c7c4"))
  // 左上角胶带/图钉
  draw.line(P(16, 76), P(30, 96), stroke: 1.2pt + rgb("#8c8a87"))

  // ---------- 画作主体（抽象风景） ----------
  // 画作区域约 (88, 108)–(570, 432)
  // 1) 左上深褐/橄榄色岩石
  draw.line(P(88, 112), P(204, 108), P(214, 148), P(196, 196), P(180, 230), P(120, 226), P(88, 214), close: true, fill: rgb("#4f4a2c"), stroke: none)
  draw.line(P(100, 120), P(170, 116), P(190, 150), P(150, 200), P(102, 190), close: true, fill: rgb("#7d7536"), stroke: none)
  draw.line(P(120, 160), P(180, 146), P(188, 178), P(150, 214), P(110, 206), close: true, fill: rgb("#2f2c1b"), stroke: none)
  draw.line(P(190, 146), P(250, 152), P(236, 172), P(198, 180), close: true, fill: rgb("#8a8440"), stroke: none)
  // 2) 上部远景（灰紫与蓝色水面/山脊）
  draw.line(P(238, 140), P(330, 130), P(430, 138), P(438, 168), P(360, 172), P(260, 168), close: true, fill: rgb("#7d8aa0"), stroke: none)
  draw.line(P(260, 152), P(360, 144), P(420, 152), P(380, 168), P(280, 166), close: true, fill: rgb("#9aa6ba"), stroke: none)
  draw.line(P(330, 128), P(400, 124), P(430, 136), P(360, 142), close: true, fill: rgb("#5b6578"), stroke: none)
  // 3) 右上橄榄/黄绿色坡地
  draw.line(P(420, 144), P(520, 136), P(566, 150), P(566, 220), P(510, 228), P(450, 210), P(420, 180), close: true, fill: rgb("#6f6d3c"), stroke: none)
  draw.line(P(470, 152), P(550, 144), P(560, 190), P(520, 208), P(478, 190), close: true, fill: rgb("#4d4b2a"), stroke: none)
  draw.line(P(500, 196), P(562, 184), P(566, 250), P(520, 252), close: true, fill: rgb("#8f8a3f"), stroke: none)
  // 4) 中部蓝紫水流
  draw.line(P(120, 250), P(230, 232), P(400, 210), P(470, 236), P(430, 300), P(360, 352), P(240, 390), P(110, 418), P(96, 340), close: true, fill: rgb("#6a7095"), stroke: none)
  draw.line(P(180, 246), P(300, 228), P(420, 222), P(440, 250), P(360, 300), P(240, 340), P(150, 360), close: true, fill: rgb("#8b93b4"), stroke: none)
  // 水流中的横向笔触
  for (x0, y0, x1, y1, col) in (
    (150, 270, 260, 256, "#4a517a"), (200, 290, 340, 268, "#3f466e"), (170, 320, 300, 300, "#aab2ca"),
    (250, 248, 380, 236, "#c2c8da"), (120, 380, 230, 360, "#4b5378"), (220, 342, 340, 318, "#5b6288"),
  ) {
    draw.line(P(x0, y0), P(x1, y1), stroke: 2.4pt + rgb(col))
  }
  // 5) 中央白色斜向留白（宽笔触）
  draw.line(P(112, 410), P(250, 300), P(400, 240), P(462, 240), P(468, 258), P(350, 286), P(190, 392), P(126, 432), close: true, fill: rgb("#f3f1ee"), stroke: none)
  // 6) 白色留白下方深蓝/紫笔触
  draw.line(P(100, 424), P(240, 388), P(350, 350), P(470, 300), P(556, 320), P(540, 404), P(380, 428), P(150, 438), close: true, fill: rgb("#3f486e"), stroke: none)
  draw.line(P(200, 420), P(340, 396), P(470, 360), P(530, 380), P(470, 410), P(300, 428), close: true, fill: rgb("#59628a"), stroke: none)
  // 绿色小坡
  draw.line(P(360, 348), P(450, 286), P(486, 300), P(430, 336), P(380, 366), close: true, fill: rgb("#4f7a3a"), stroke: none)
  // 7) 底部黄褐色笔触
  draw.line(P(180, 416), P(300, 396), P(420, 408), P(480, 430), P(380, 438), P(240, 436), close: true, fill: rgb("#b9a04a"), stroke: none)
  draw.line(P(220, 420), P(320, 404), P(400, 416), P(340, 432), P(250, 432), close: true, fill: rgb("#d8c46a"), stroke: none)
  // 右侧黄色岩面
  draw.line(P(516, 228), P(566, 214), P(570, 300), P(548, 320), P(512, 280), close: true, fill: rgb("#d4b94e"), stroke: none)
  draw.line(P(530, 250), P(562, 240), P(562, 286), P(536, 296), close: true, fill: rgb("#e3cf78"), stroke: none)
  // 随手飞溅的小笔点
  for (x, y, c) in ((84, 150, "#4f4a2c"), (566, 190, "#6f6d3c"), (94, 358, "#6a7095"), (558, 360, "#e3cf78"), (118, 430, "#3f486e"), (470, 424, "#d8c46a")) {
    draw.circle(P(x, y), radius: 3 * u, fill: rgb(c), stroke: none)
  }

  // ---------- 左下双联电灯开关 ----------
  draw.rect(P(48, 470), P(138, 558), fill: rgb("#f1f0ee"), stroke: 1.1pt + rgb("#8d8b88"), radius: 4pt)
  draw.rect(P(53, 475), P(133, 552), fill: rgb("#f7f6f4"), stroke: 0.5pt + rgb("#c6c4c1"), radius: 3pt)
  draw.line(P(92, 480), P(92, 548), stroke: 0.6pt + rgb("#a5a3a0"))
  draw.line(P(57, 514), P(128, 514), stroke: 0.4pt + rgb("#c6c4c1"))
})
