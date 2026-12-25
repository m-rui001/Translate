// =====================================================================
// 图 ch15_hamster —— 仓鼠（照片）简化矢量插画：金黄毛、白腹、灰耳、粉鼻
// 原图：ch15_hamster.png（686 × 387 px，无文字）
// =====================================================================
#set page(width: 10cm, height: 387 / 686 * 10cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 10 / 686
#let P(x, y) = (x * u, -y * u)

// 配色
#let fur = rgb("#e8b878")
#let fur-dark = rgb("#c99450")
#let fur-light = rgb("#f4d7a4")
#let belly = rgb("#f7f0e4")
#let ear-grey = rgb("#6e655c")
#let ear-inner = rgb("#b08a78")
#let nose = rgb("#e5a09a")
#let eye = rgb("#141210")
#let paw = rgb("#e8b0a0")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(686, 387), fill: white, stroke: none)

  // ============ 身体（圆胖，朝右） ============
  draw.catmull(P(62, 300), P(52, 220), P(86, 150), P(160, 96), P(256, 68), P(350, 78), P(420, 116), P(450, 190), P(440, 290), P(390, 360), P(300, 386), P(180, 384), P(96, 356), close: true, fill: fur, stroke: none)
  // 背部高光
  draw.catmull(P(150, 112), P(220, 84), P(300, 82), P(350, 104), P(300, 104), P(230, 112), P(170, 142), close: true, fill: fur-light, stroke: none)
  // 腹/臀部白毛
  draw.catmull(P(70, 300), P(110, 330), P(180, 350), P(260, 356), P(330, 344), P(386, 362), P(300, 386), P(180, 384), P(96, 356), close: true, fill: belly, stroke: none)
  // 体侧深色毛纹
  draw.catmull(P(200, 240), P(250, 300), P(310, 330), P(360, 336), P(320, 350), P(250, 330), P(196, 280), close: true, fill: fur-dark, stroke: none)

  // ============ 头部（金黄 + 白色颊/胸） ============
  draw.catmull(P(378, 150), P(420, 120), P(474, 110), P(524, 128), P(558, 166), P(580, 218), P(580, 262), P(556, 300), P(510, 322), P(456, 318), P(410, 290), P(384, 236), close: true, fill: fur, stroke: none)
  // 白色颊/胸
  draw.catmull(P(498, 230), P(540, 220), P(570, 244), P(576, 280), P(556, 314), P(510, 328), P(464, 330), P(434, 316), P(456, 280), P(476, 250), close: true, fill: belly, stroke: none)
  // 额头浅色
  draw.catmull(P(438, 132), P(482, 122), P(518, 138), P(534, 168), P(510, 166), P(478, 152), P(448, 154), close: true, fill: fur-light, stroke: none)

  // 耳朵（两只竖立，灰褐 + 粉内）
  draw.catmull(P(414, 118), P(410, 68), P(432, 52), P(466, 66), P(482, 108), P(458, 126), close: true, fill: ear-grey, stroke: none)
  draw.catmull(P(424, 110), P(422, 76), P(436, 68), P(456, 80), P(466, 108), P(448, 120), close: true, fill: ear-inner, stroke: none)
  draw.catmull(P(510, 112), P(520, 68), P(546, 54), P(574, 76), P(580, 118), P(556, 132), close: true, fill: ear-grey, stroke: none)
  draw.catmull(P(524, 108), P(534, 78), P(548, 70), P(566, 86), P(568, 116), P(552, 124), close: true, fill: ear-inner, stroke: none)

  // 眼睛（黑亮）
  draw.circle(P(478, 196), radius: 13 * u, fill: eye, stroke: none)
  draw.circle(P(474, 191), radius: 4.0 * u, fill: rgb("#f0f0f0"), stroke: none)
  draw.circle(P(530, 208), radius: 11 * u, fill: eye, stroke: none)
  draw.circle(P(527, 204), radius: 3.2 * u, fill: rgb("#f0f0f0"), stroke: none)
  // 鼻（粉）
  draw.catmull(P(534, 248), P(546, 244), P(552, 254), P(546, 268), P(534, 268), close: true, fill: nose, stroke: none)
  // 嘴/齿
  draw.catmull(P(538, 270), P(540, 284), P(552, 286), stroke: (paint: rgb("#c08078"), thickness: 1.6pt))
  draw.rect(P(544, 280), P(552, 296), radius: 1.5 * u, fill: rgb("#f5f0e0"), stroke: none)

  // ============ 足（粉） ============
  draw.catmull(P(454, 360), P(488, 350), P(520, 362), P(514, 378), P(472, 380), P(448, 372), close: true, fill: paw, stroke: none)
  draw.catmull(P(560, 326), P(588, 318), P(608, 330), P(602, 344), P(570, 344), P(554, 338), close: true, fill: paw, stroke: none)
  for x in (562, 572, 582, 592) {
    draw.line(P(x, 334), P(x + 2, 344), stroke: (paint: rgb("#c98a80"), thickness: 1.2pt))
  }
  // 地面淡影
  draw.catmull(P(70, 378), P(240, 390), P(440, 388), P(600, 366), P(440, 392), P(160, 392), close: true, fill: rgb("#eaeaea"), stroke: none)
})
