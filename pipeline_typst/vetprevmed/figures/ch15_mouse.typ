// =====================================================================
// 图 ch15_mouse —— 家鼠（照片）简化矢量插画：褐色毛、长尾、大耳
// 原图：ch15_mouse.png（784 × 330 px，无文字）
// =====================================================================
#set page(width: 10cm, height: 330 / 784 * 10cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 10 / 784
#let P(x, y) = (x * u, -y * u)

// 配色
#let fur = rgb("#8f7550")
#let fur-dark = rgb("#6e5840")
#let fur-light = rgb("#a89068")
#let belly = rgb("#c8b896")
#let ear-pink = rgb("#d0a090")
#let nose = rgb("#e09088")
#let eye = rgb("#141210")
#let tail-col = rgb("#c08f80")
#let tail-dark = rgb("#a87868")
#let foot = rgb("#d0a090")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(784, 330), fill: white, stroke: none)

  // ============ 长尾（向左，细长略弯） ============
  draw.catmull(P(404, 128), P(300, 132), P(180, 142), P(80, 146), P(20, 160), P(18, 166), P(84, 154), P(184, 152), P(304, 142), P(404, 138), close: true, fill: tail-col, stroke: none)
  draw.catmull(P(400, 134), P(300, 138), P(180, 148), P(60, 152), stroke: (paint: tail-dark, thickness: 1.8pt))

  // ============ 身体（弓背，朝右） ============
  draw.catmull(P(380, 110), P(410, 70), P(470, 46), P(546, 42), P(616, 58), P(660, 98), P(672, 150), P(650, 196), P(590, 222), P(510, 226), P(440, 208), P(396, 170), close: true, fill: fur, stroke: none)
  // 背部深浅毛带
  draw.catmull(P(414, 72), P(470, 50), P(540, 46), P(600, 60), P(560, 68), P(490, 72), P(434, 94), close: true, fill: fur-light, stroke: none)
  draw.catmull(P(500, 120), P(560, 150), P(620, 176), P(640, 196), P(580, 214), P(510, 212), P(460, 186), close: true, fill: fur-dark, stroke: none)
  // 白/浅腹
  draw.catmull(P(480, 190), P(540, 202), P(610, 198), P(648, 184), P(620, 216), P(540, 224), P(480, 210), close: true, fill: belly, stroke: none)

  // ============ 头（朝右，尖吻） ============
  draw.catmull(P(598, 96), P(642, 82), P(692, 90), P(730, 116), P(754, 150), P(760, 178), P(744, 200), P(706, 206), P(664, 192), P(624, 168), P(604, 132), close: true, fill: fur, stroke: none)
  // 吻部浅色
  draw.catmull(P(716, 146), P(742, 150), P(758, 172), P(748, 192), P(724, 198), P(706, 184), P(706, 162), close: true, fill: rgb("#b8a080"), stroke: none)
  // 鼻（粉）
  draw.circle(P(754, 166), radius: 7.5 * u, fill: nose, stroke: none)
  // 眼（黑亮）
  draw.circle(P(688, 138), radius: 9.0 * u, fill: eye, stroke: none)
  draw.circle(P(685, 135), radius: 2.8 * u, fill: rgb("#f0f0f0"), stroke: none)
  // 大耳（粉内）
  draw.catmull(P(622, 96), P(612, 46), P(638, 30), P(672, 48), P(676, 90), P(650, 104), close: true, fill: fur-dark, stroke: none)
  draw.catmull(P(630, 90), P(624, 54), P(640, 44), P(662, 58), P(664, 86), P(648, 96), close: true, fill: ear-pink, stroke: none)
  // 另一耳（后方）
  draw.catmull(P(586, 66), P(588, 32), P(610, 24), P(630, 44), P(624, 74), close: true, fill: fur-dark, stroke: none)
  draw.catmull(P(594, 62), P(596, 38), P(610, 34), P(620, 48), P(616, 68), close: true, fill: ear-pink, stroke: none)
  // 胡须
  for (y1, y2) in ((170, 162), (180, 182), (190, 202)) {
    draw.line(P(736, 178), P(784, y1), stroke: (paint: rgb("#b0a090"), thickness: 0.9pt))
  }

  // ============ 足（粉，细趾） ============
  draw.catmull(P(520, 220), P(548, 222), P(568, 244), P(560, 258), P(534, 250), P(512, 234), close: true, fill: foot, stroke: none)
  for (x1, y1, x2, y2) in ((548, 250, 560, 272), (554, 246, 572, 266), (560, 242, 582, 258)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: foot, thickness: 2.4pt))
  }
  draw.catmull(P(624, 190), P(652, 192), P(676, 214), P(670, 228), P(644, 218), P(616, 202), close: true, fill: foot, stroke: none)
  for (x1, y1, x2, y2) in ((658, 220, 672, 240), (664, 214, 684, 232), (668, 208, 692, 222)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: foot, thickness: 2.4pt))
  }

  // 地面淡影
  draw.catmull(P(420, 238), P(540, 270), P(680, 256), P(740, 234), P(640, 280), P(480, 270), close: true, fill: rgb("#ececec"), stroke: none)
})
