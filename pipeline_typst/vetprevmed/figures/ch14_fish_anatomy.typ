// =====================================================================
// 图 ch14_fish_anatomy —— 鱼类外部解剖（示意图）：尾鳍、背鳍、侧线、鳞片、臀鳍、腹鳍、胸鳍、鳃盖、鼻孔、眼、口
// 原图：ch14_fish_anatomy.png（980 × 520 px）
// =====================================================================
#set page(width: 12cm, height: 520 / 980 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 980
#let P(x, y) = (x * u, -y * u)

// 配色
#let body-blue = rgb("#4a89c7")
#let fin-light = rgb("#8bbbe2")
#let fin-mid = rgb("#6aa6d6")
#let fin-dark = rgb("#2f6a9e")
#let body-edge = rgb("#2f6a9e")
#let scale-line = rgb("#a9d0ee")
#let white = rgb("#ffffff")
#let ink = rgb("#111111")
#let grey-cap = rgb("#808080")

// 标注文字
#let lab(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 8.4pt, weight: "bold", fill: ink)[#s])
// 黑色细引线
#let lead(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 0.9pt))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(980, 520), fill: white, stroke: none)

  // ============ 尾鳍（左侧，浅蓝） ============
  draw.line(P(62, 158), P(152, 238), P(62, 318), close: true, fill: fin-light, stroke: none)
  // 尾柄连接
  draw.line(P(130, 210), P(165, 200), P(165, 276), P(130, 266), close: true, fill: fin-light, stroke: none)

  // ============ 背鳍（上） ============
  draw.line(P(352, 172), P(432, 116), P(514, 158), close: true, fill: fin-light, stroke: none)
  // 鳍条（浅色细线）
  for i in range(5) {
    draw.line(P(390 + i * 12, 160 - i * 2), P(408 + i * 22, 118 + i * 4), stroke: (paint: rgb("#a9d0ee"), thickness: 1.0pt))
  }

  // ============ 臀鳍、腹鳍（下） ============
  draw.line(P(378, 330), P(420, 396), P(456, 326), close: true, fill: fin-light, stroke: none)
  draw.line(P(450, 330), P(472, 400), P(506, 330), close: true, fill: fin-light, stroke: none)
  // 腹鳍条纹
  draw.line(P(430, 340), P(434, 384), stroke: (paint: rgb("#a9d0ee"), thickness: 1.0pt))
  draw.line(P(470, 340), P(478, 386), stroke: (paint: rgb("#a9d0ee"), thickness: 1.0pt))

  // ============ 身体（蓝色椭圆鱼身） ============
  draw.catmull(
    P(158, 240), P(180, 176), P(270, 142), P(400, 134), P(540, 140),
    P(650, 162), P(734, 204), P(746, 242), P(730, 282), P(660, 322),
    P(540, 342), P(400, 344), P(272, 330), P(180, 300),
    close: true, fill: body-blue, stroke: (paint: body-edge, thickness: 1.0pt),
  )
  // 侧线（白色弧线）
  draw.catmull(P(266, 246), P(380, 222), P(520, 208), P(650, 218), P(704, 236), stroke: (paint: white, thickness: 2.2pt))
  // 鳞片（多行浅蓝小弧）
  for row in range(3) {
    for col in range(9) {
      let sx = 248 + col * 38 + calc.rem(row, 2) * 18
      let sy = 252 + row * 26
      draw.catmull(P(sx, sy - 6), P(sx + 9, sy + 2), P(sx + 18, sy - 6), stroke: (paint: scale-line, thickness: 1.4pt))
    }
  }

  // ============ 头部 / 鳃盖（右侧） ============
  draw.catmull(
    P(710, 144), P(770, 160), P(822, 196), P(826, 244), P(806, 294),
    P(756, 336), P(712, 342), P(700, 244),
    close: true, fill: fin-mid, stroke: (paint: body-edge, thickness: 1.2pt),
  )
  // 鳃盖弧线（深蓝）
  draw.catmull(P(742, 176), P(716, 240), P(742, 308), stroke: (paint: fin-dark, thickness: 2.2pt))
  draw.catmull(P(766, 184), P(748, 240), P(766, 300), stroke: (paint: white, thickness: 1.6pt))
  // 眼（白圈 + 黑瞳）
  draw.circle(P(710, 236), radius: 12 * u, fill: white, stroke: (paint: ink, thickness: 1.0pt))
  draw.circle(P(710, 236), radius: 6.5 * u, fill: ink, stroke: none)
  // 鼻孔（小弧）
  draw.catmull(P(786, 210), P(796, 214), P(790, 222), stroke: (paint: ink, thickness: 1.2pt))
  // 口（右侧下方弧线）
  draw.catmull(P(818, 286), P(806, 300), P(786, 304), stroke: (paint: ink, thickness: 1.4pt))

  // ============ 胸鳍（叠在鱼身前部） ============
  draw.line(P(588, 268), P(662, 292), P(682, 330), P(614, 322), close: true, fill: fin-light, stroke: (paint: body-edge, thickness: 0.8pt))
  for i in range(3) {
    draw.line(P(602 + i * 10, 284 + i * 8), P(650 + i * 10, 300 + i * 8), stroke: (paint: rgb("#a9d0ee"), thickness: 1.0pt))
  }

  // ============ 引线与标注 ============
  // 尾鳍
  lab(54, 112, "尾鳍")
  lead(64, 126, 100, 150)
  // 背鳍
  lab(374, 50, "背鳍")
  lead(392, 64, 408, 96)
  // 侧线
  lab(282, 138, "侧线")
  lead(296, 148, 466, 258)
  // 鳞片
  lab(286, 408, "鳞片")
  lead(322, 398, 392, 284)
  // 臀鳍
  lab(315, 452, "臀鳍")
  lead(344, 442, 406, 378)
  // 腹鳍
  lab(482, 458, "腹鳍")
  lead(482, 446, 488, 382)
  // 胸鳍
  lab(610, 408, "胸鳍")
  lead(618, 396, 650, 328)
  // 鳃盖
  lab(780, 128, "鳃盖")
  lead(770, 142, 762, 186)
  // 鼻孔
  lab(884, 172, "鼻孔")
  lead(860, 184, 798, 218)
  // 眼
  lab(892, 228, "眼")
  lead(870, 230, 726, 232)
  // 口
  lab(832, 350, "口")
  lead(830, 338, 812, 304)

  // 左下角图注
  draw.content(P(24, 492), anchor: "west", text(size: 8pt, fill: grey-cap)[鱼类外部解剖(示意图)])
})
