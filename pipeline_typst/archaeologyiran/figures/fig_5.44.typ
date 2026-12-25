// =====================================================================
// 图 5.44 —— 彩陶残片纹样组合图
// 原图：figures/fig_5.44.jpg（733×382）
// 说明：按原图位置排列的若干彩陶罐/残片线图，黑白几何纹样包括
//       交叉网格、棋盘格、人字纹、锯齿带、圆点、三角与斜线带。
//       罐体轮廓按原图像素位置示意，纹样以填充带/折线表示。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 733
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.5pt)

// 罐体轮廓（白色填充，黑描边）
#let pot(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)

// 给定四边形内画平行斜线/竖线
#let hatch(pts, n: 5, dir: 1) = {
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let x0 = calc.min(..xs)
  let x1 = calc.max(..xs)
  let y0 = calc.min(..ys)
  let y1 = calc.max(..ys)
  for k in range(n) {
    let t = (k + 0.5) / n
    if dir > 0 {
      draw.line(P(x0 + (x1 - x0) * t, y0), P(x0 + (x1 - x0) * t - (y1 - y0) * 0.4, y1), stroke: ln2)
    } else {
      draw.line(P(x0 + (x1 - x0) * t - (y1 - y0) * 0.4, y0), P(x0 + (x1 - x0) * t, y1), stroke: ln2)
    }
  }
}

// 水平锯齿/人字带
#let zigzag(x0, x1, ytop, ybot, teeth: 4, stroke: ln) = {
  let pts = ()
  let step = (x1 - x0) / (teeth * 2)
  for k in range(teeth * 2 + 1) {
    let x = x0 + k * step
    let y = if calc.even(k) { ytop } else { ybot }
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: stroke)
}

// 圆点阵列
#let dots(x0, y0, cols, rows, dx: 9, dy: 9, r: 2.2) = {
  for i in range(cols) {
    for j in range(rows) {
      draw.circle(P(x0 + i * dx, y0 + j * dy), radius: r * u, fill: ink, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左上：黑带纹两残片 ----------
  pot(((62, 8), (120, 8), (126, 40), (140, 86), (70, 90), (56, 45)))
  draw.rect(P(66, 14), P(122, 34), fill: ink, stroke: none)
  draw.rect(P(100, 20), P(112, 60), fill: white, stroke: ln2)
  draw.line(P(100, 20), P(112, 60), stroke: ln2)
  pot(((120, 20), (196, 8), (190, 60), (180, 92), (130, 88), (122, 50)))
  draw.line(P(130, 22), P(180, 20), stroke: ln2)
  draw.rect(P(168, 30), P(184, 86), fill: ink, stroke: none)

  // 中上：条纹残片
  pot(((336, 12), (392, 8), (390, 44), (378, 88), (344, 88), (334, 48)))
  for k in range(5) { draw.line(P(342 + k * 9, 46), P(340 + k * 9, 84), stroke: ln2) }
  draw.rect(P(334, 8), P(392, 24), fill: ink, stroke: none)
  // 人字纹小残片
  pot(((396, 26), (424, 10), (420, 92), (398, 88)))
  draw.line(P(400, 30), P(412, 50), P(398, 68), stroke: ln2)

  // 右上：两只白罐（黑口沿）
  pot(((474, 12), (530, 10), (536, 90), (500, 96), (480, 88), (470, 40)))
  draw.rect(P(476, 12), P(528, 26), fill: ink, stroke: none)
  draw.line(P(500, 28), P(498, 86), stroke: ln2)
  pot(((556, 12), (626, 12), (636, 88), (600, 96), (562, 90), (552, 40)))
  draw.rect(P(556, 12), P(628, 28), fill: ink, stroke: none)
  draw.line(P(592, 30), P(592, 88), stroke: ln2)
  // 右侧黑边
  pot(((672, 12), (696, 10), (704, 60), (694, 96), (676, 88), (668, 44)))

  // ---------- 第二行左：网格纹 ----------
  draw.rect(P(18, 112), P(66, 158), fill: white, stroke: ln)
  for k in range(5) {
    draw.line(P(18 + k * 10, 112), P(18 + k * 10 - 16, 158), stroke: ln2)
    draw.line(P(18 + k * 10 - 16, 112), P(18 + k * 10, 158), stroke: ln2)
  }
  // 网格锥形残片
  pot(((78, 116), (104, 110), (126, 142), (130, 176), (98, 178), (74, 146)))
  for k in range(4) {
    draw.line(P(82 + k * 7, 114), P(96 + k * 7, 176), stroke: ln2)
    draw.line(P(112 - k * 6, 116), P(82 + k * 8, 174), stroke: ln2)
  }
  // 三角形网格残片
  pot(((152, 120), (162, 118), (186, 152), (180, 190), (166, 186), (148, 158)))
  for k in range(5) { draw.line(P(154, 128 + k * 10), P(180 - k * 2, 128 + k * 10), stroke: ln2) }

  // 第二行中：带黑口沿的罐 + 人字纹残片
  pot(((282, 112), (352, 108), (360, 152), (344, 168), (300, 170), (284, 148)))
  draw.rect(P(284, 110), P(356, 126), fill: ink, stroke: none)
  pot(((400, 112), (462, 110), (470, 150), (456, 172), (414, 172), (398, 150)))
  draw.rect(P(400, 110), P(440, 126), fill: ink, stroke: none)
  // 人字纹（三道粗折线）
  for k in range(3) {
    let off = k * 9
    draw.line(P(420 + off, 132), P(448 + off, 158), P(420 + off, 168), stroke: (paint: ink, thickness: 1.6pt))
  }

  // 第二行右：大罐，人字粗带
  pot(((508, 156), (650, 152), (654, 178), (500, 180)))
  draw.rect(P(508, 154), P(650, 170), fill: ink, stroke: none)
  pot(((510, 170), (648, 170), (644, 226), (612, 236), (548, 236), (514, 224)))
  for k in range(4) {
    let y = 174 + k * 13
    zigzag(520, 640, y, y + 12, teeth: 4, stroke: (paint: ink, thickness: 1.8pt))
  }
  pot(((660, 168), (696, 166), (700, 220), (690, 236), (664, 228)))

  // ---------- 第三行左：点纹系列 ----------
  dots(22, 196, 2, 6, dx: 12, dy: 9, r: 2.4)
  pot(((76, 210), (108, 206), (132, 230), (112, 262), (72, 258)))
  for k in range(3) { draw.line(P(82, 214 + k * 5), P(118 - k * 4, 220 + k * 5), stroke: ln2) }
  dots(80, 236, 4, 3, dx: 10, dy: 8, r: 1.8)
  pot(((156, 206), (170, 200), (190, 244), (176, 262), (158, 252)))
  draw.rect(P(164, 236), P(184, 256), fill: ink, stroke: none)
  pot(((296, 188), (352, 184), (358, 232), (338, 250), (304, 250), (292, 228)))
  draw.rect(P(296, 188), P(356, 206), fill: ink, stroke: none)
  pot(((404, 192), (460, 190), (468, 230), (450, 252), (414, 252), (400, 230)))
  draw.rect(P(404, 190), P(446, 208), fill: ink, stroke: none)
  // 右侧黑边残片
  pot(((664, 238), (700, 236), (706, 286), (694, 310), (666, 302)))

  // ---------- 底行：点、斜条、三角、菱格 ----------
  dots(22, 274, 3, 5, dx: 10, dy: 10, r: 2.6)
  pot(((72, 276), (112, 272), (120, 320), (106, 352), (80, 344), (70, 310)))
  for k in range(3) { draw.line(P(74 + k * 6, 290), P(96 + k * 6, 344), stroke: ln2) }
  draw.line(P(78, 282), P(112, 300), stroke: ln2)
  pot(((136, 284), (176, 280), (190, 336), (176, 354), (140, 350), (134, 318)))
  for k in range(7) { draw.line(P(138, 294 + k * 8), P(188, 290 + k * 8), stroke: (paint: ink, thickness: 1.4pt)) }
  // 菱格纹大罐
  pot(((282, 284), (368, 280), (388, 326), (372, 358), (296, 360), (282, 330)))
  for r in range(3) {
    for c in range(4) {
      let cx = 298 + c * 20 + if calc.odd(r) { 10 } else { 0 }
      let cy = 300 + r * 20
      draw.line(P(cx - 8, cy - 8), P(cx + 8, cy - 8), P(cx + 8, cy + 8), P(cx - 8, cy + 8), close: true,
        fill: if calc.even(r + c) { ink } else { white }, stroke: none)
    }
  }
  draw.line(P(292, 292), P(360, 280), stroke: ln2)
  draw.line(P(280, 292), P(280, 360), stroke: ln)
  pot(((460, 300), (492, 296), (496, 344), (470, 354), (456, 336)))
  for k in range(4) { draw.line(P(464 + k * 6, 306), P(486 + k * 4, 336), stroke: ln2) }
  // 大黑三角/斜线残片
  pot(((520, 284), (600, 280), (606, 352), (560, 360), (524, 344)))
  draw.line(P(534, 288), P(566, 352), stroke: ln2)
  draw.line(P(546, 286), P(578, 352), stroke: ln2)
  draw.line(P(558, 286), P(590, 352), stroke: ln2)
  pot(((616, 284), (686, 284), (688, 344), (652, 356), (618, 338)))
  draw.line(P(620, 286), P(686, 350), stroke: ln2)
  draw.line(P(650, 284), P(688, 330), stroke: ln2)
  pot(((696, 284), (716, 284), (714, 346), (700, 352)))
})
