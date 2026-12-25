// =====================================================================
// 图 ch12_raw_diet —— 生食原料插画：牛排、红肉块、鸡腿与骨头（无文字）
// 原图：ch12_raw_diet.png（957 × 455 px）
// =====================================================================
#set page(width: 11cm, height: 455 / 957 * 11cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 957
#let P(x, y) = (x * u, -y * u)

// 配色
#let red-out = rgb("#e0384f")
#let red-out-dark = rgb("#c02840")
#let meat-deep = rgb("#4a0014")
#let meat-red = rgb("#b8001a")
#let meat-brown = rgb("#7a1a1a")
#let bone-white = rgb("#efefef")
#let bone-grey = rgb("#d0d0d0")
#let bone-line = rgb("#c9c9c9")
#let marrow = rgb("#c9c9c9")
#let yellow = rgb("#f4d03f")
#let pink = rgb("#e23b62")
#let pink-dark = rgb("#c92a50")

// 白骨头：从 a 到 b 的粗骨（两端圆球）
#let bone(ax, ay, bx, by, sw, fill, edge) = {
  draw.line(P(ax, ay), P(bx, by), stroke: (paint: fill, thickness: sw))
  draw.circle(P(ax, ay), radius: (sw * 0.9), fill: fill, stroke: (paint: edge, thickness: 1.6pt))
  draw.circle(P(bx, by), radius: (sw * 0.9), fill: fill, stroke: (paint: edge, thickness: 1.6pt))
  draw.circle(P(ax, ay), radius: (sw * 0.45), fill: fill, stroke: none)
  draw.circle(P(bx, by), radius: (sw * 0.45), fill: fill, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(957, 455), fill: white, stroke: none)

  // ============ 左后方白色骨头（斜向左下） ============
  draw.line(P(108, 256), P(196, 224), stroke: (paint: bone-line, thickness: 6.0pt))
  draw.circle(P(106, 258), radius: 18 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 2.0pt))
  draw.circle(P(92, 250), radius: 12 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 2.0pt))
  draw.circle(P(116, 272), radius: 11 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 2.0pt))

  // ============ 中后方：红肉块（大块，外轮廓带起伏） ============
  draw.catmull(
    P(436, 152), P(446, 112), P(480, 84), P(534, 78), P(584, 92),
    P(650, 62), P(700, 68), P(730, 94), P(738, 140), P(730, 190),
    P(716, 222), P(680, 240), P(640, 228), P(600, 236), P(560, 262),
    P(520, 250), P(488, 220), P(458, 196), close: true,
    fill: meat-red, stroke: none,
  )
  // 红肉块上的棕色筋纹
  draw.catmull(P(566, 118), P(584, 126), P(586, 180), P(576, 222), P(558, 214), P(562, 162), close: true, fill: meat-brown, stroke: none)

  // ============ 右后方白骨头（水平，带两端圆球） ============
  draw.rect(P(730, 160), P(818, 206), radius: 16 * u, fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(812, 164), radius: 22 * u, fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(798, 150), radius: 16 * u, fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(822, 196), radius: 18 * u, fill: rgb("#ebebeb"), stroke: none)

  // ============ 右侧：粉色鸡腿（带白骨头朝左） ============
  // 鸡腿肉（粉色，圆润水滴）
  draw.catmull(
    P(636, 262), P(676, 234), P(740, 222), P(800, 230), P(850, 258),
    P(878, 298), P(872, 336), P(836, 362), P(784, 372), P(730, 360),
    P(690, 336), P(664, 304), close: true,
    fill: pink, stroke: none,
  )
  // 鸡腿上的深色阴影
  draw.catmull(P(840, 300), P(866, 306), P(862, 336), P(834, 356), P(806, 356), P(832, 334), close: true, fill: pink-dark, stroke: none)
  // 鸡腿骨（白色，从肉里向左伸出）
  draw.line(P(596, 250), P(700, 286), stroke: (paint: bone-white, thickness: 20 * u))
  draw.circle(P(590, 248), radius: 22 * u, fill: bone-white, stroke: none)
  draw.circle(P(574, 240), radius: 14 * u, fill: bone-white, stroke: none)
  draw.circle(P(604, 264), radius: 14 * u, fill: bone-white, stroke: none)

  // ============ 中间：黄色鸡爪/关节块 ============
  draw.catmull(P(536, 268), P(560, 250), P(596, 252), P(620, 268), P(636, 288), P(628, 308), P(592, 318), P(556, 310), P(534, 292), close: true, fill: yellow, stroke: none)
  draw.circle(P(610, 276), radius: 14 * u, fill: yellow, stroke: none)
  draw.circle(P(600, 300), radius: 12 * u, fill: yellow, stroke: none)
  // 黄色块上的小孔
  draw.circle(P(566, 286), radius: 7 * u, fill: rgb("#e0b52a"), stroke: none)

  // ============ 中间白骨头（斜向，部分压在红肉前） ============
  draw.line(P(506, 236), P(626, 178), stroke: (paint: bone-white, thickness: 14 * u))
  draw.circle(P(502, 238), radius: 18 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 1.8pt))
  draw.circle(P(490, 248), radius: 12 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 1.8pt))
  draw.circle(P(512, 250), radius: 11 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 1.8pt))
  draw.circle(P(630, 176), radius: 20 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 1.8pt))
  draw.circle(P(618, 166), radius: 13 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 1.8pt))
  draw.circle(P(642, 166), radius: 13 * u, fill: bone-white, stroke: (paint: bone-line, thickness: 1.8pt))

  // ============ 前景左侧：大牛排（红边、深红肉、白骨） ============
  // 牛排厚度侧面（下缘暗红）
  draw.catmull(
    P(160, 240), P(170, 300), P(210, 340), P(280, 352), P(360, 348),
    P(430, 330), P(470, 354), P(510, 340), P(526, 300), P(510, 250),
    P(470, 250), P(360, 300), P(220, 300), close: true,
    fill: red-out-dark, stroke: none,
  )
  // 牛排上表面（红色外圈）
  draw.catmull(
    P(160, 240), P(180, 196), P(240, 168), P(330, 152), P(430, 146),
    P(490, 160), P(520, 190), P(530, 240), P(510, 290), P(470, 322),
    P(420, 320), P(380, 300), P(330, 306), P(270, 320), P(210, 310),
    P(170, 280), close: true,
    fill: red-out, stroke: none,
  )
  // 深红肉心
  draw.catmull(
    P(180, 238), P(196, 204), P(246, 182), P(326, 168), P(418, 162),
    P(474, 174), P(502, 200), P(510, 242), P(492, 280), P(458, 300),
    P(416, 300), P(378, 282), P(330, 286), P(272, 298), P(216, 290),
    P(186, 268), close: true,
    fill: meat-deep, stroke: none,
  )
  // 骨髓（白色圆 + 灰色椭圆心）
  draw.catmull(P(322, 192), P(352, 176), P(398, 178), P(420, 196), P(414, 224), P(384, 236), P(342, 232), P(320, 214), close: true, fill: rgb("#efefef"), stroke: none)
  draw.catmull(P(348, 198), P(370, 190), P(394, 194), P(398, 210), P(378, 220), P(352, 214), close: true, fill: marrow, stroke: none)
})
