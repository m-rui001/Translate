// =====================================================================
// 图 ch10_acvn —— 美国兽医营养学院（ACVN）的方法：评估—日粮—再评估循环
// 原图：ch10_acvn.png（897 × 777 px）
// =====================================================================
#set page(width: 12cm, height: 777 / 897 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 897
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#7a0f22")
#let frame-red = rgb("#8b1428")
#let navy = rgb("#4a5a8a")
#let teal = rgb("#4f97a4")
#let teal-dark = rgb("#3b7f8c")
#let skin = rgb("#f3bd9c")
#let skin-dark = rgb("#d99577")
#let kibble = rgb("#9a4b2a")
#let grey-arrow = rgb("#9a9a9a")
#let inner-arrow = rgb("#b9b9b9")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(897, 777), fill: white, stroke: none)

  // 标题
  draw.content(P(448, 104), anchor: "center", text(size: 11.5pt, weight: "bold", fill: maroon)[美国兽医营养学院（ACVN）的方法])

  // 左侧“挑战”文字块（逐行居中）
  let left-lines = ("挑战：", "每一次就诊", "都为每一位患者", "制定饮食计划", "并进行评估")
  for (i, s) in left-lines.enumerate() {
    draw.content(P(203, 372 + i * 26), anchor: "center", text(size: 10.2pt, weight: "bold", fill: maroon)[#s])
  }

  // 酒红边框
  draw.rect(P(332, 200), P(857, 738), fill: white, stroke: (paint: frame-red, thickness: 3.2pt))

  // 中心循环外圈：三条浅灰弧形箭头（顺时针：手 → 狗头 → 日粮 → 手）
  // 1) 手 → 狗头（左侧弧，箭头在上端）
  draw.catmull(P(432, 500), P(470, 410), P(548, 352), mark: (end: ">", fill: rgb("#b0b0b0"), scale: 2.2), stroke: (paint: grey-arrow, thickness: 1.0pt))
  // 2) 狗头 → 日粮（右上弧，箭头在下端）
  draw.catmull(P(700, 332), P(780, 390), P(782, 490), mark: (end: ">", fill: rgb("#b0b0b0"), scale: 2.2), stroke: (paint: grey-arrow, thickness: 1.0pt))
  // 3) 日粮 → 手（底部弧，箭头在左端）
  draw.catmull(P(700, 630), P(610, 652), P(520, 618), mark: (end: ">", fill: rgb("#b0b0b0"), scale: 2.2), stroke: (paint: grey-arrow, thickness: 1.0pt))

  // 中心“重新评估”及内圈灰色双箭头（上弧顺时针向右下，下弧顺时针向左上）
  draw.arc(P(590, 492), start: 160deg, stop: 20deg, radius: 72 * u, mark: (end: ">", fill: rgb("#8f8f8f"), scale: 2.0), stroke: (paint: inner-arrow, thickness: 1.4pt))
  draw.arc(P(590, 492), start: 340deg, stop: 200deg, radius: 72 * u, mark: (end: ">", fill: rgb("#8f8f8f"), scale: 2.0), stroke: (paint: inner-arrow, thickness: 1.4pt))
  draw.content(P(590, 492), anchor: "center", text(size: 10.5pt, weight: "bold", fill: maroon)[重新评估])

  // 顶部：狗头轮廓（藏青，面朝右，立耳、长吻）
  draw.line(
    P(545, 395), P(545, 330), P(558, 295), P(592, 300), P(620, 255), P(650, 300),
    P(678, 310), P(705, 332), P(700, 348), P(668, 352), P(648, 375), P(625, 395),
    close: true, fill: navy, stroke: none,
  )
  // 耳尖（左一右一）
  draw.line(P(568, 302), P(582, 238), P(608, 296), close: true, fill: navy, stroke: none)
  draw.line(P(620, 290), P(640, 244), P(654, 304), close: true, fill: navy, stroke: none)
  // 狗颈部浅灰鞍状块
  draw.catmull(P(600, 305), P(622, 315), P(625, 345), P(634, 372), P(606, 390), P(580, 384), P(574, 348), close: true, fill: rgb("#d5d5d5"), stroke: none)

  // 右下：日粮袋（青色）
  draw.line(P(742, 468), P(806, 480), P(796, 620), P(700, 606), P(706, 490), close: true, fill: teal, stroke: (paint: teal-dark, thickness: 1.4pt))
  // 袋口折边
  draw.line(P(742, 468), P(748, 494), P(800, 502), P(806, 480), close: true, fill: rgb("#6bb3bd"), stroke: (paint: teal-dark, thickness: 1.0pt))
  // 袋身横线
  draw.line(P(718, 560), P(790, 568), stroke: (paint: rgb("#8ac4cc"), thickness: 1.6pt))
  // “日粮”文字
  draw.content(P(756, 534), anchor: "center", text(size: 10pt, fill: white, weight: "bold")[日粮])

  // 左下：托着颗粒粮的手
  draw.catmull(P(370, 560), P(395, 528), P(430, 520), P(455, 540), P(470, 574), P(520, 570),
    P(538, 590), P(530, 616), P(490, 632), P(440, 626), P(400, 610), P(372, 588),
    close: true, fill: skin, stroke: (paint: skin-dark, thickness: 1.2pt))
  // 手指分线
  draw.catmull(P(478, 596), P(500, 592), P(524, 594), stroke: (paint: skin-dark, thickness: 1.0pt))
  draw.catmull(P(458, 612), P(482, 612), P(506, 612), stroke: (paint: skin-dark, thickness: 1.0pt))
  // 掌中颗粒粮
  for (cx, cy, r) in ((456, 574, 8), (476, 566, 9), (496, 574, 8), (466, 586, 9), (486, 588, 9), (506, 592, 7), (446, 588, 7), (476, 600, 8)) {
    draw.circle(P(cx, cy), radius: r * u, fill: kibble, stroke: (paint: rgb("#7a3418"), thickness: 0.6pt))
  }

  // 左下角学院徽标（简化圆形章）
  draw.circle(P(366, 690), radius: 21 * u, fill: white, stroke: (paint: navy, thickness: 1.6pt))
  draw.circle(P(366, 690), radius: 15 * u, fill: none, stroke: (paint: navy, thickness: 0.8pt))
  draw.content(P(366, 690), anchor: "center", text(size: 5.2pt, weight: "bold", fill: navy)[V])
  // 徽标旁小字
  draw.content(P(490, 706), anchor: "center", text(size: 5.6pt, fill: rgb("#555555"))[美国兽医营养学院])
})
