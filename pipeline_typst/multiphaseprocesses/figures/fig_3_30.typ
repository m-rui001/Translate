// =====================================================================
// 图 3.30 —— 分配系数 κ_x 随乙醇平衡摩尔分数 x_ethanol,eq 的变化
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_30.png（539×455 px）
//
// 内容：
//   * 横轴 x_ethanol,eq（0~0.4），纵轴 κ_x（0~10），四边内向刻度；
//   * 四条下降曲线：蓝（上）、绿、黑虚线、橙（下）；
//   * 数据点：蓝菱形（带误差棒）、绿五角星（带误差棒）、橙三角（横向误差棒）、
//     底部灰色方块；黑虚线附近另有一黑色星形点；
//   * 坐标沿用原图像素（左上原点，y 向下），P(x,y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：539 px → 12 cm
#let u = 12 / 539
#set page(width: 12cm, height: 455 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.34pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-blue   = rgb("#00AEEF")
#let c-green  = rgb("#8CC63F")
#let c-orange = rgb("#FDBD29")
#let c-gray   = rgb("#6D6E70")
#let c-ink    = rgb("#1A1A1A")
#let axis-stroke = stroke(paint: c-ink, thickness: 0.8pt)
#let bar-stroke  = stroke(paint: c-ink, thickness: 0.8pt)

// 坐标框（原图像素）
#let x0 = 82
#let x1 = 510
#let y0 = 349.5 // κ=0
#let y1 = 24    // κ=10

// 光滑曲线（Catmull-Rom → 三次贝塞尔）
#let smooth(pts, st) = {
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(calc.max(0, i - 1))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(n - 1, i + 2))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    draw.bezier(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
      P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: st)
  }
}

// 误差棒（竖直，带端帽）
#let vbar(x, ya, yb, cap: 6) = {
  draw.line(P(x, ya), P(x, yb), stroke: bar-stroke)
  draw.line(P(x - cap, ya), P(x + cap, ya), stroke: bar-stroke)
  draw.line(P(x - cap, yb), P(x + cap, yb), stroke: bar-stroke)
}

// 误差棒（水平，带端帽）
#let hbar(y, xa, xb, cap: 5) = {
  draw.line(P(xa, y), P(xb, y), stroke: bar-stroke)
  draw.line(P(xa, y - cap), P(xa, y + cap), stroke: bar-stroke)
  draw.line(P(xb, y - cap), P(xb, y + cap), stroke: bar-stroke)
}

// 蓝色菱形
#let diamond(x, y, r: 10.5) = draw.line(
  P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true,
  fill: c-blue, stroke: stroke(paint: c-ink, thickness: 0.8pt))

// 绿色五角星（外接圆半径 r，尖角朝上）
#let star(x, y, r: 11, fill-col: c-green) = {
  let pts = ()
  for i in range(10) {
    let rr = if calc.even(i) { r } else { r * 0.42 }
    let th = (-90 + 36 * i) * 1deg
    pts.push((x + rr * calc.cos(th), y + rr * calc.sin(th)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true,
    fill: fill-col, stroke: stroke(paint: c-ink, thickness: 0.8pt))
}

// 橙色三角（顶点向上，底边带两条短横线）
#let tri(x, y, r: 11) = {
  draw.line(P(x, y - r), P(x + r * 0.95, y + r * 0.8), P(x - r * 0.95, y + r * 0.8),
    close: true, fill: c-orange, stroke: stroke(paint: c-ink, thickness: 0.8pt))
  draw.line(P(x - r * 0.6, y + r * 0.25), P(x + r * 0.6, y + r * 0.25), stroke: stroke(paint: c-ink, thickness: 0.7pt))
}

// 灰色方块
#let gsquare(x, y, s: 8) = draw.rect(
  P(x - s, y - s), P(x + s, y + s), fill: c-gray, stroke: stroke(paint: c-ink, thickness: 0.8pt))

// =====================================================================
// 数据
// =====================================================================
// 四条曲线（原图像素，逐列量取）
#let curve-blue   = ((82, 24), (84, 34), (86, 60), (88, 74), (90, 84), (92, 94), (94, 102), (96, 108), (98, 112), (102, 119), (106, 126), (110, 129), (116, 137), (122, 142), (128, 147), (134, 151), (140, 154), (146, 158), (158, 162.5), (170, 168), (180, 171.5), (190, 175), (202, 178), (222, 183), (242, 188), (262, 191.5), (282, 195), (302, 198), (322, 201), (342, 204), (362, 205.5), (382, 208.5), (402, 210.5), (422, 212.5), (442, 214), (462, 216), (482, 217.5), (502, 219.5), (510, 220.5))
#let curve-green  = ((82, 98), (84, 114), (86, 136), (88, 148), (90, 155), (94, 164), (98, 170.5), (102, 175.5), (106, 179.5), (110, 183), (114, 186.5), (122, 191), (132, 196), (142, 200), (152, 203.5), (164, 208), (182, 211), (202, 215.5), (222, 218.5), (242, 222), (262, 224.5), (282, 226.5), (302, 229), (322, 231), (342, 232.5), (362, 234.5), (382, 236), (402, 237.5), (422, 238.5), (442, 239.5), (462, 241), (482, 242.5), (502, 243.5), (510, 244))
#let curve-dash   = ((82, 34), (86, 66), (90, 77), (94, 90), (98, 100), (102, 110), (106, 121), (110, 133), (114, 141), (118, 150), (122, 155), (126, 161), (130, 168), (134, 174), (138, 178), (142, 184), (146, 188), (154, 196), (164, 203), (174, 209), (184, 214), (194, 219), (204, 224), (214, 228), (224, 231), (234, 234), (244, 236), (254, 239), (264, 241), (284, 244), (304, 248), (324, 250), (344, 253), (364, 255), (384, 257), (404, 260), (424, 263), (454, 264), (474, 265), (504, 266.5), (510, 267))
#let curve-orange = ((82, 184), (84, 196), (86, 207), (88, 216), (90, 221), (92, 224), (96, 228.5), (100, 231.5), (106, 236.5), (110, 239.5), (114, 241.5), (120, 244), (132, 248.5), (142, 251), (152, 253.5), (162, 255), (182, 259.3), (202, 261.5), (222, 263.5), (242, 265.5), (262, 267), (282, 268.5), (302, 270), (322, 271.5), (342, 272.5), (362, 274), (382, 274.5), (402, 275.5), (422, 276.5), (442, 277.5), (462, 278.5), (482, 279), (502, 279.5), (510, 280))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图全幅 539×455
  draw.rect(P(0, 0), P(539, 455), fill: white, stroke: none)

  // --- 坐标框与四边内向刻度 ---
  draw.rect(P(x0, y1), P(x1, y0), stroke: axis-stroke)
  // x 轴：主刻度 0.1，次刻度 0.05
  let xlabs = ("0", "0.1", "0.2", "0.3", "0.4")
  for k in range(0, 9) {
    let x = x0 + k * (x1 - x0) / 8
    let major = calc.even(k)
    let len = if major { 10 } else { 5 }
    draw.line(P(x, y0), P(x, y0 - len), stroke: axis-stroke)
    draw.line(P(x, y1), P(x, y1 + len), stroke: axis-stroke)
    if major {
      draw.content(P(x, y0 + 21.5), text(size: 6.26pt, fill: c-ink)[#xlabs.at(calc.quo(k, 2))], anchor: "north")
    }
  }
  // y 轴：主刻度 2，次刻度 1
  for k in range(0, 11) {
    let y = y0 - k * (y0 - y1) / 10
    let major = calc.even(k)
    let len = if major { 10 } else { 5 }
    draw.line(P(x0, y), P(x0 + len, y), stroke: axis-stroke)
    draw.line(P(x1, y), P(x1 - len, y), stroke: axis-stroke)
    if major {
      draw.content(P(x0 - 16, y), text(size: 6.26pt, fill: c-ink)[#k], anchor: "east")
    }
  }

  // --- 四条曲线 ---
  smooth(curve-blue, stroke(paint: c-blue, thickness: 1.8pt))
  smooth(curve-green, stroke(paint: c-green, thickness: 1.8pt))
  // 每段 Bezier 各自起算虚线，故用较短虚线段以保证整条曲线都呈虚线（段长约 20-30 px）
  smooth(curve-dash, stroke(paint: c-ink, thickness: 1.8pt, dash: (4.5pt, 4pt)))
  smooth(curve-orange, stroke(paint: c-orange, thickness: 1.8pt))

  // --- 误差棒（画在标记下方） ---
  vbar(89.5, 74, 99)
  vbar(158, 134, 183)
  vbar(353, 187, 219, cap: 7)
  vbar(90, 112, 137)
  vbar(168, 197, 224)
  vbar(350.5, 221, 245)
  hbar(223, 83, 107)
  hbar(259.5, 168, 192)
  hbar(296, 352, 374, cap: 4)

  // --- 数据点 ---
  diamond(89.5, 86)
  diamond(158, 158)
  diamond(353, 203)
  star(90, 124)
  star(168, 210)
  star(350.5, 232)
  tri(95, 223)
  tri(180, 259.5)
  tri(363, 296)
  // 黑色星形点（位于绿色星 2 上方、黑色虚线附近）
  star(171, 203, r: 7, fill-col: c-ink)
  // 底部灰色方块
  gsquare(123.5, 330)
  gsquare(254, 340.5)
  gsquare(416, 344.5)

  // --- 轴标题（原图 K_x 为左上角水平字，非旋转） ---
  draw.content(P(25.5, 59), text(size: 7.71pt, fill: c-ink)[K#sub[x]], anchor: "center")
  draw.content(P(292, 430), text(size: 7.23pt, fill: c-ink)[$x_("乙醇当量")$], anchor: "center")
})
