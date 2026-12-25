// =====================================================================
// 图 7.31 —— 原埃兰文字泥板（TY.11、TY.1–TY.12）
// 原图：figures/fig_7.31.jpg（947×706）
// 说明：左列为最大泥板 TY.11 的线描图（满布刻符与两处灰影修补/断裂区），
//       其下为同件实物照片（灰褐示意）；右列为 TY.6、TY.7、TY.9、TY.8、
//       TY.10、TY.12（中列）与 TY.1–TY.5（右列）线描图，灰色斜线区为
//       破损/缺失。刻符以圆点、三角、竖划、楔形、角形、方格、十字等
//       简笔符号表示，各行排布对应原图。左下 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 947
#let H = 706
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#161616")
#let grey = rgb("#b4b4b4")
#let greyd = rgb("#8e8e8e")
#let ln = (paint: ink, thickness: 0.6pt)
#let thin = (paint: ink, thickness: 0.4pt)
#let bold = (paint: ink, thickness: 1.4pt)

#let lab(x, y, s) = draw.content(P(x, y), text(size: 7pt)[#s], anchor: "center")

// 单个刻符：typ 0 圆点 1 三角 2 竖划 3 楔 4 方框 5 弯角 6 三点 7 双划 8 十字 9 倒三角
#let sign(x, y, typ, s: 1, col: ink) = {
  let st = (paint: col, thickness: 1.2pt)
  if typ == 0 {
    draw.circle(P(x, y), radius: 3.2 * s * u, fill: col, stroke: none)
  } else if typ == 1 {
    draw.line(P(x, y - 6 * s), P(x + 6 * s, y + 4 * s), P(x - 6 * s, y + 4 * s), close: true, stroke: st)
  } else if typ == 2 {
    draw.line(P(x, y - 8 * s), P(x, y + 8 * s), stroke: st)
  } else if typ == 3 {
    draw.line(P(x - 6 * s, y - 6 * s), P(x - 1 * s, y), P(x - 6 * s, y + 6 * s), close: true, fill: col, stroke: none)
    draw.line(P(x - 2 * s, y), P(x + 7 * s, y), stroke: (paint: col, thickness: 1.6pt))
  } else if typ == 4 {
    draw.rect(P(x - 5 * s, y - 5 * s), P(x + 5 * s, y + 5 * s), fill: none, stroke: st)
  } else if typ == 5 {
    draw.line(P(x - 6 * s, y + 4 * s), P(x - 6 * s, y - 4 * s), P(x, y - 7 * s), P(x + 6 * s, y - 4 * s),
      P(x + 6 * s, y + 4 * s), stroke: st)
  } else if typ == 6 {
    for k in range(3) { draw.circle(P(x - 5 * s + k * 5 * s, y), radius: 2.2 * s * u, fill: col, stroke: none) }
  } else if typ == 7 {
    draw.line(P(x - 3 * s, y - 7 * s), P(x - 3 * s, y + 7 * s), stroke: st)
    draw.line(P(x + 3 * s, y - 7 * s), P(x + 3 * s, y + 7 * s), stroke: st)
  } else if typ == 8 {
    draw.line(P(x - 6 * s, y), P(x + 6 * s, y), stroke: st)
    draw.line(P(x, y - 6 * s), P(x, y + 6 * s), stroke: st)
  } else {
    draw.line(P(x, y - 6 * s), P(x + 6 * s, y + 4 * s), P(x - 6 * s, y + 4 * s), close: true, fill: col, stroke: none)
  }
}
// 在矩形区域内排若干行刻符（行内符号按种子变化）
#let signrows(x0, y0, x1, y1, rows: 4, cols: 8, seed: 1, sz: 0.9, col: ink) = {
  let dy = (y1 - y0) / rows
  let dx = (x1 - x0) / cols
  for r in range(rows) {
    for c in range(cols) {
      let n = calc.rem(r * 7 + c * 3 + seed * 5, 11)
      // 避开灰影修补区等（简单随机留空）
      if calc.rem(r * 5 + c * 2 + seed, 13) != 0 {
        sign(x0 + dx * (c + 0.5), y0 + dy * (r + 0.5), calc.rem(n, 10), s: sz, col: col)
      }
    }
  }
}
// 灰影破损区（多边形 + 斜线）
#let broken(pts) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: grey, stroke: (paint: greyd, thickness: 0.4pt))
  for k in range(12) {
    let y = calc.min(..pts.map(p => p.at(1))) + k * 10
    draw.line(P(calc.min(..pts.map(p => p.at(0))), y), P(calc.max(..pts.map(p => p.at(0))), y + 6),
      stroke: (paint: rgb("#d8d8d8"), thickness: 0.4pt))
  }
}
// 泥板外形
#let tab(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= TY.11：大泥板（线描） =================
  tab(((18, 40), (60, 28), (180, 24), (300, 30), (372, 40), (392, 80), (390, 150),
    (380, 230), (356, 272), (288, 288), (190, 286), (100, 276), (46, 252), (20, 210),
    (14, 140), (16, 80)))
  // 灰影修补区（两道箭头状）
  broken(((170, 44), (250, 62), (232, 92), (270, 118), (230, 132), (196, 104), (150, 96), (158, 68)))
  broken(((260, 62), (330, 66), (346, 96), (312, 112), (292, 146), (272, 118), (296, 88), (256, 80)))
  // 刻符行
  signrows(28, 40, 384, 252, rows: 7, cols: 9, seed: 1, sz: 0.95)
  // 灰影再压一层（部分遮挡符号，模拟原图）
  broken(((150, 60), (246, 76), (222, 100), (258, 122), (216, 130), (168, 110), (160, 84)))
  lab(366, 172, "TY.11")

  // 下方：TY.11 实物照片（灰褐示意）
  draw.line(P(10, 320), P(80, 306), P(220, 310), P(340, 330), P(384, 368), P(378, 460),
    P(330, 520), P(230, 548), P(100, 540), P(30, 500), P(8, 440), close: true,
    fill: rgb("#c0b090"), stroke: rgb("#6a5c40"))
  // 照片中的灰影修补区（大块浅灰）
  draw.line(P(110, 346), P(196, 336), P(232, 370), P(226, 440), P(180, 480), P(120, 470),
    P(96, 420), close: true, fill: rgb("#c8c0a8"), stroke: rgb("#8a7c5c"))
  // 照片刻符（深褐短划）
  for i in range(90) {
    let fx = calc.fract(i * 0.6180339 + 0.11)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    let x = 30 + 330 * fx
    let y = 340 + 170 * fy
    if not (x > 100 and x < 225 and y > 340 and y < 470) {
      draw.line(P(x, y), P(x + 8, y - 2), P(x + 7, y + 5), close: true, fill: rgb("#5a4e36"), stroke: none)
      draw.line(P(x + 3, y), P(x + 4, y + 10), stroke: (paint: rgb("#5a4e36"), thickness: 1.2pt))
    }
  }

  // ================= 中列：TY.6、TY.7、TY.9、TY.8、TY.10、TY.12 =================
  // TY.6
  tab(((436, 22), (478, 16), (486, 40), (540, 44), (584, 56), (602, 76), (594, 92),
    (534, 94), (506, 104), (470, 90), (448, 64), (432, 44)))
  broken(((436, 22), (470, 18), (482, 40), (470, 64), (446, 54)))
  signrows(488, 34, 592, 78, rows: 2, cols: 4, seed: 2, sz: 0.85)
  sign(468, 58, 8, s: 0.9); sign(480, 74, 3, s: 0.9)
  lab(616, 60, "TY.6")

  // TY.7
  tab(((432, 132), (500, 124), (580, 126), (676, 132), (702, 152), (700, 196), (690, 228),
    (600, 234), (510, 232), (444, 226), (428, 196), (428, 152)))
  broken(((432, 132), (490, 126), (484, 148), (490, 166), (436, 164)))
  broken(((660, 130), (700, 152), (692, 190), (672, 176), (680, 150)))
  signrows(466, 140, 682, 216, rows: 3, cols: 8, seed: 3, sz: 0.92)
  // 中间横线（分区）
  draw.line(P(446, 178), P(686, 180), stroke: (paint: ink, thickness: 0.5pt))
  lab(710, 176, "TY.7")

  // TY.9（小片）
  tab(((430, 278), (470, 272), (504, 282), (506, 326), (486, 346), (448, 342), (426, 318)))
  broken(((430, 278), (464, 274), (462, 300), (436, 304)))
  signrows(468, 286, 496, 336, rows: 2, cols: 1, seed: 4, sz: 0.9)
  lab(518, 312, "TY.9")

  // TY.8
  tab(((558, 290), (610, 286), (652, 292), (658, 320), (646, 360), (620, 378), (588, 372),
    (562, 346), (552, 314)))
  broken(((558, 290), (600, 288), (598, 306), (566, 310)))
  signrows(570, 300, 644, 360, rows: 3, cols: 3, seed: 5, sz: 0.9)
  lab(672, 330, "TY.8")

  // TY.10（小片，两个黑圆）
  tab(((428, 378), (462, 372), (484, 386), (486, 414), (462, 426), (432, 418), (422, 398)))
  broken(((432, 392), (470, 386), (480, 400), (452, 410), (428, 406)))
  draw.circle(P(446, 396), radius: 6 * u, fill: ink, stroke: none)
  draw.circle(P(462, 398), radius: 6 * u, fill: ink, stroke: none)
  lab(500, 400, "TY.10")

  // TY.12（横长）
  tab(((420, 452), (470, 446), (560, 448), (632, 458), (648, 486), (644, 524), (610, 544),
    (530, 546), (460, 540), (426, 520), (414, 486)))
  signrows(432, 458, 634, 534, rows: 3, cols: 8, seed: 6, sz: 0.95)
  lab(662, 490, "TY.12")

  // ================= 右列：TY.1–TY.5 =================
  // TY.1
  tab(((710, 22), (780, 16), (852, 20), (872, 40), (874, 92), (858, 122), (802, 134),
    (744, 128), (714, 104), (702, 60)))
  broken(((824, 18), (872, 40), (870, 86), (844, 62), (836, 34)))
  signrows(726, 30, 840, 118, rows: 3, cols: 6, seed: 7, sz: 0.92)
  lab(884, 72, "TY.1")

  // TY.2
  tab(((728, 170), (800, 162), (868, 168), (890, 190), (888, 220), (874, 250), (812, 262),
    (748, 252), (722, 226), (718, 192)))
  broken(((860, 166), (890, 190), (886, 226), (862, 210)))
  broken(((760, 250), (820, 260), (828, 244), (772, 240)))
  signrows(738, 178, 858, 244, rows: 3, cols: 7, seed: 8, sz: 0.9)
  lab(902, 212, "TY.2")

  // TY.3
  tab(((736, 292), (800, 284), (862, 288), (884, 308), (880, 342), (860, 358), (800, 360),
    (750, 354), (732, 330)))
  broken(((850, 286), (884, 308), (878, 334), (848, 318)))
  signrows(750, 296, 850, 348, rows: 2, cols: 6, seed: 9, sz: 0.9)
  lab(896, 322, "TY.3")

  // TY.4
  tab(((748, 380), (810, 372), (864, 376), (880, 396), (874, 430), (850, 446), (790, 448),
    (750, 438), (738, 412)))
  broken(((844, 376), (880, 396), (872, 426), (842, 406)))
  signrows(760, 384, 850, 436, rows: 2, cols: 5, seed: 10, sz: 0.9)
  lab(892, 414, "TY.4")

  // TY.5
  tab(((748, 470), (810, 462), (860, 466), (876, 486), (870, 520), (846, 536), (786, 538),
    (750, 528), (738, 502)))
  broken(((840, 466), (876, 486), (868, 516), (838, 496)))
  signrows(760, 474, 846, 526, rows: 2, cols: 5, seed: 11, sz: 0.9)
  lab(890, 504, "TY.5")

  // ================= 比例尺 0–5 cm =================
  let sx0 = 40
  let sy = 566
  let seg = 30
  for k in range(5) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 6),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(sx0 - 4, sy - 10), text(size: 8pt)[0], anchor: "center")
  draw.content(P(sx0 + 5 * seg + 14, sy - 10), text(size: 8pt)[5 cm], anchor: "center")
})
