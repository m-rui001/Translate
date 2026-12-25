// =====================================================================
// 图 ch15_guinea —— 豚鼠（照片）简化矢量插画：三色毛（黑、橙棕、白）
// 原图：ch15_guinea.png（699 × 408 px，无文字）
// =====================================================================
#set page(width: 10cm, height: 408 / 699 * 10cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 10 / 699
#let P(x, y) = (x * u, -y * u)

// 配色
#let brown = rgb("#b0743c")
#let brown-dark = rgb("#8f5a2a")
#let brown-light = rgb("#c99058")
#let black-fur = rgb("#3a2a22")
#let black-soft = rgb("#4a3a32")
#let white-fur = rgb("#f2ede6")
#let pink = rgb("#e0a09a")
#let nose = rgb("#d9807a")
#let eye = rgb("#1a1412")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(699, 408), fill: white, stroke: none)

  // ============ 身体（圆胖，朝右） ============
  // 后臀（深棕/黑）
  draw.catmull(P(88, 280), P(84, 210), P(112, 150), P(172, 114), P(250, 108), P(310, 124), P(330, 190), P(322, 290), P(270, 360), P(190, 382), P(120, 360), close: true, fill: black-fur, stroke: none)
  // 中段橙棕毛带
  draw.catmull(P(214, 128), P(280, 112), P(350, 120), P(404, 150), P(430, 214), P(430, 300), P(398, 360), P(334, 378), P(268, 356), P(238, 296), P(224, 216), close: true, fill: brown, stroke: none)
  // 橙棕高光条
  draw.catmull(P(264, 136), P(320, 128), P(378, 148), P(404, 194), P(392, 196), P(362, 162), P(312, 150), P(268, 156), close: true, fill: brown-light, stroke: none)
  // 橙棕暗纹
  draw.catmull(P(230, 270), P(270, 330), P(330, 356), P(388, 348), P(370, 372), P(320, 372), P(252, 336), close: true, fill: brown-dark, stroke: none)

  // ============ 头部（黑斑 + 白面） ============
  // 头（黑）
  draw.catmull(P(390, 110), P(442, 82), P(510, 78), P(562, 100), P(592, 150), P(598, 206), P(574, 256), P(520, 286), P(462, 290), P(420, 262), P(398, 206), close: true, fill: black-fur, stroke: none)
  // 白色面部/额（中间白带）
  draw.catmull(P(492, 80), P(536, 86), P(568, 110), P(590, 148), P(588, 190), P(562, 206), P(534, 190), P(520, 152), P(506, 116), close: true, fill: white-fur, stroke: none)
  // 白色吻部（右下大块）
  draw.catmull(P(546, 190), P(588, 170), P(608, 196), P(614, 240), P(596, 278), P(560, 298), P(520, 286), P(510, 250), P(522, 216), close: true, fill: white-fur, stroke: none)
  // 白色胸腹（右下）
  draw.catmull(P(470, 268), P(530, 284), P(568, 310), P(560, 344), P(510, 364), P(452, 366), P(410, 340), P(418, 296), close: true, fill: white-fur, stroke: none)
  // 白色颊斑（后面）
  draw.catmull(P(452, 110), P(490, 92), P(512, 108), P(516, 160), P(508, 208), P(482, 238), P(452, 232), P(436, 180), close: true, fill: white-fur, stroke: none)

  // 眼睛（黑亮）
  draw.circle(P(480, 132), radius: 12 * u, fill: eye, stroke: none)
  draw.circle(P(476, 128), radius: 3.6 * u, fill: rgb("#f0f0f0"), stroke: none)
  // 耳（粉内，黑边）
  draw.catmull(P(430, 96), P(404, 60), P(390, 66), P(388, 102), P(410, 122), P(432, 116), close: true, fill: black-fur, stroke: none)
  draw.catmull(P(420, 94), P(404, 72), P(398, 82), P(406, 104), P(422, 112), close: true, fill: pink, stroke: none)
  // 鼻（粉红）
  draw.catmull(P(592, 208), P(608, 202), P(616, 214), P(610, 232), P(596, 236), P(586, 224), close: true, fill: nose, stroke: none)
  // 嘴（小弧）
  draw.catmull(P(594, 240), P(584, 252), P(570, 254), stroke: (paint: rgb("#a05a50"), thickness: 1.4pt))
  // 胡须
  for (y1, y2) in ((204, 186), (214, 198), (224, 210)) {
    draw.line(P(588, 222), P(644, y1), stroke: (paint: rgb("#cfcfcf"), thickness: 1.0pt))
  }

  // ============ 足（小而粉/深） ============
  // 后足（左下）
  draw.catmull(P(110, 356), P(144, 356), P(166, 372), P(158, 386), P(120, 384), close: true, fill: black-soft, stroke: none)
  // 前足（右下，粉色趾）
  draw.catmull(P(434, 370), P(462, 366), P(486, 378), P(482, 396), P(448, 398), P(428, 386), close: true, fill: black-fur, stroke: none)
  for x in (452, 462, 472, 480) {
    draw.line(P(x, 386), P(x + 2, 396), stroke: (paint: pink, thickness: 2.0pt))
  }
  draw.catmull(P(334, 372), P(362, 366), P(384, 378), P(378, 396), P(344, 396), close: true, fill: black-fur, stroke: none)
  for x in (348, 358, 368, 376) {
    draw.line(P(x, 386), P(x + 2, 396), stroke: (paint: pink, thickness: 2.0pt))
  }

  // 地面淡影
  draw.catmull(P(110, 390), P(280, 400), P(480, 398), P(600, 384), P(480, 408), P(180, 406), close: true, fill: rgb("#ececec"), stroke: none)
})
