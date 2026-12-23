// =====================================================================
// 图 5.13 —— 批量沉降器实验装置示意图与相界面位置曲线
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_13.png（1061×376 px）
//
// 左半：带夹套的搅拌沉降器剖面示意图
//   * 外夹套（左右壁 + 圆弧底）、内侧容器、两块竖直挡板；
//   * 三层液相：上层黄色有机相（Organic phase）、中层灰色乳液/混合层、
//     下层蓝色水相（Aqueous phase）；
//   * 顶置搅拌电机、搅拌轴与双层搅拌桨；插入式内窥镜（红色方框）与引出线标注；
//   * 四条水平引出线分别标注 Organic phase / Stirrer / Endoscope / Aqueous phase。
// 右半：4 种工况下有机相/水相界面高度随时间变化的曲线（case 1 红、case 2 绿、
//   case 3 蓝、case 4 黄），含灰色网格、图例框、坐标轴标题与 “organic/aqueous” 标注。
// 坐标直接采用原图像素（左上原点、y 向下），经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布尺寸按原图比例 1061 : 376，宽 18 cm
#let W = 1061
#let H = 376
#let u = 18 / W
#set page(width: 18cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 颜色与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#231F20") // 轮廓、文字、坐标框
#let c-yellow = rgb("#FDBD29") // 有机相（黄色）
#let c-grey   = rgb("#BBBCC0") // 中间灰色层
#let c-cyan   = rgb("#0EAEE5") // 水相（蓝色）
#let c-red    = rgb("#ED1C24") // 红色方框 / case 1
#let c-green  = rgb("#89C763") // case 2
#let c-blue   = rgb("#0EAEE5") // case 3
#let c-yel2   = rgb("#FDBD29") // case 4
#let c-grid   = rgb("#C6C7C9") // 图表网格线
#let line-st  = stroke(paint: c-ink, thickness: 1.8pt) // 设备轮廓粗细

// 椭圆弧点集：自左端点 (cx-rx, cy) 经底部到右端点 (cx+rx, cy)（屏幕 y 向下）
#let bowl-pts(cx, cy, rx, ry, n: 40) = range(n + 1).map(k => {
  let th = 180deg - k * 180deg / n
  P(cx + rx * calc.cos(th), cy + ry * calc.sin(th))
})

// 水平/竖直折线（像素坐标）辅助
#let poly(st, ..pts) = draw.line(..pts, stroke: st)

// ---------------------------------------------------------------------
// 图表几何：绘图区 x 517..1047、y 36..315
//   x: Time 0..110 s（每 10 s 一条竖向网格线，48.18 px）
//   y: Position 0..180 mm（每 20 mm 一条横向网格线，31 px）
// ---------------------------------------------------------------------
#let gx0 = 517
#let gx1 = 1047
#let gy0 = 36
#let gy1 = 315
#let px-x(t) = gx0 + t * (gx1 - gx0) / 110
#let px-y(v) = gy1 - v * (gy1 - gy0) / 180

// 四条曲线（原图像素坐标逐点量取；折线依次连接）
// 每条曲线由「上支（自顶部下降）」「下支（自底部上升）」「平台」组成；
// 绿线与黄线在汇合后与红线/蓝线重合（原图中被覆盖），平台只画红线与蓝线。
#let curve-red-upper = ((517, 58), (537, 63), (557, 69), (577, 76), (597, 83), (617, 90), (637, 98), (657, 106), (677, 114), (697, 123), (717, 133), (735, 143))
#let curve-red-lower = ((517, 315), (537, 304), (557, 291), (577, 277), (597, 263), (617, 249), (637, 234), (657, 218), (677, 202), (697, 184), (717, 164), (735, 143))
#let curve-green-upper = ((517, 58), (537, 61), (557, 66), (577, 71), (597, 77), (617, 82), (637, 89), (657, 96), (677, 102), (697, 110), (717, 119), (737, 129), (752, 143))
#let curve-green-lower = ((517, 315), (537, 305), (557, 295), (577, 284), (597, 273), (617, 261), (637, 249), (657, 237), (677, 223), (697, 209), (717, 191), (737, 171), (757, 150), (763, 143))
#let curve-blue-upper = ((517, 62), (537, 64), (557, 67), (577, 72), (597, 78), (617, 83), (637, 89), (657, 95), (677, 100), (697, 106), (717, 112), (737, 118), (757, 125), (777, 131), (797, 138), (817, 143), (837, 149), (853, 154))
#let curve-blue-lower = ((517, 315), (537, 311), (557, 301), (577, 292), (597, 283), (617, 274), (637, 265), (657, 255), (677, 245), (697, 234), (717, 223), (737, 211), (757, 200), (777, 189), (797, 178), (817, 168), (837, 158), (847, 154))
#let curve-yellow-upper = ((517, 58), (537, 60), (557, 64), (577, 67), (597, 71), (617, 74), (637, 78), (657, 82), (677, 85), (697, 89), (717, 93), (737, 97), (757, 101), (777, 105), (797, 109), (817, 113), (837, 117), (857, 122), (880, 127), (900, 132), (917, 136), (940, 141), (960, 145), (980, 150), (1000, 154))
#let curve-yellow-lower = ((517, 315), (537, 312), (557, 307), (577, 301), (597, 295), (617, 289), (637, 283), (657, 277), (677, 270), (697, 263), (717, 256), (737, 249), (757, 242), (777, 235), (797, 228), (817, 221), (837, 214), (857, 206), (880, 198), (900, 190), (917, 184), (940, 174), (960, 165), (975, 158), (986, 154))

// 把像素点列转为折线
#let draw-polyline(pts, st) = {
  for i in range(1, pts.len()) {
    draw.line(P(..pts.at(i - 1)), P(..pts.at(i)), stroke: st)
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== 一、装置示意图 ===================
  // 1) 外夹套容器（白色填充 + 黑色轮廓，左右直壁 + 圆弧底）
  //    底弧实测：中心 y 265、rx 92.5、ry 55（最低点 y=320）
  let outer = ((P(32, 62), P(32, 265)) + bowl-pts(124.5, 265, 92.5, 55) + (P(217, 265), P(217, 62)))
  draw.line(..outer, stroke: line-st)

  // 2) 三层液相（先画矩形层，再补碗底椭圆）
  //    液面高度：有机相顶 68、有机/灰界面 127、灰/水界面 226、碗底 309.5
  draw.rect(P(43, 68), P(206, 127), fill: c-yellow, stroke: none)
  draw.rect(P(43, 127), P(206, 226), fill: c-grey, stroke: none)
  draw.rect(P(43, 226), P(206, 261), fill: c-cyan, stroke: none)
  // 碗底椭圆（青色水相充满底部；中心 y 261、rx 82、ry 48.5）
  let liquid = ((P(43, 261),) + bowl-pts(124.5, 261, 82, 48.5) + (P(206, 261),))
  draw.line(..liquid, close: true, fill: c-cyan, stroke: none)
  // 液面分界线（有机/灰、灰/水）与顶部液面细线
  draw.line(P(43, 68), P(206, 68), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.line(P(43, 127), P(206, 127), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.line(P(43, 226), P(206, 226), stroke: stroke(paint: c-ink, thickness: 1.4pt))

  // 3) 内层容器轮廓（左右直壁 + 碗底弧；中心 y 261、rx 83.5、ry 49.5、最低点 310.5）
  let inner = ((P(41, 62), P(41, 261)) + bowl-pts(124.5, 261, 83.5, 49.5) + (P(208, 261), P(208, 62)))
  draw.line(..inner, stroke: line-st)

  // 4) 顶部法兰方块（左右各一）
  draw.rect(P(12, 43), P(41, 62), fill: white, stroke: line-st)
  draw.rect(P(208, 43), P(237, 62), fill: white, stroke: line-st)

  // 5) 两块竖直挡板（白色长条，压在液相之上）
  draw.rect(P(45, 96), P(55, 265), radius: 1.2 * u, fill: white, stroke: line-st)
  draw.rect(P(194, 96), P(204, 265), radius: 1.2 * u, fill: white, stroke: line-st)

  // 6) 搅拌系统
  // 6a) 顶部电机：矩形机身 + 两条水平翼板
  draw.line(P(107, 21), P(145, 21), stroke: stroke(paint: c-ink, thickness: 2.6pt))
  draw.line(P(107, 40), P(145, 40), stroke: stroke(paint: c-ink, thickness: 2.6pt))
  draw.rect(P(115, 10), P(138, 49), fill: white, stroke: line-st)
  // 6b) 竖直搅拌轴
  draw.rect(P(121.5, 49), P(130, 204), fill: white, stroke: line-st)
  // 6c) 搅拌桨：水平连杆 + 左右竖圆盘 + 锥形连接 + 两侧桨叶块
  draw.rect(P(112, 205), P(134, 210), fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  // 左右连接锥
  draw.line(P(103, 204), P(108, 203), P(108, 211), P(103, 210), close: true, fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.line(P(137, 203), P(148, 204), P(148, 210), P(137, 211), close: true, fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  // 中央轮毂
  draw.rect(P(115, 198), P(130, 215), radius: 1.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  // 左右竖直圆盘
  draw.rect(P(108, 198), P(114, 219), radius: 1.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.rect(P(131, 198), P(137, 219), radius: 1.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  // 两侧桨叶块
  draw.rect(P(90, 201), P(103, 212), radius: 1.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.rect(P(149, 201), P(162, 212), radius: 1.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.8pt))

  // 7) 内窥镜（从顶部插入到下层）
  draw.rect(P(167, 10), P(179, 19), radius: 1.5 * u, fill: white, stroke: line-st)
  draw.rect(P(168, 19), P(178, 183), fill: white, stroke: line-st)
  // 探头细颈、横帽与针尖
  draw.rect(P(170, 183), P(176, 189), fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.rect(P(166, 188), P(181, 193), radius: 1 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.rect(P(170, 193), P(176, 198), fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  // 红色高亮方框（探头位置）
  draw.rect(P(159, 171), P(187, 199), stroke: stroke(paint: c-red, thickness: 2.6pt), fill: none)

  // 8) 四条引出线与标注文字
  let lead-st = stroke(paint: c-ink, thickness: 1.0pt)
  draw.line(P(148, 87), P(262, 87), stroke: lead-st)
  draw.line(P(129, 149.5), P(262, 149.5), stroke: lead-st)
  draw.line(P(186, 186), P(262, 186), stroke: lead-st)
  draw.line(P(148, 251), P(262, 251), stroke: lead-st)
  let lab(body) = text(size: 9.5pt, fill: c-ink, body)
  draw.content(P(273, 86), anchor: "west", lab[Organic phase])
  draw.content(P(273, 149), anchor: "west", lab[Stirrer])
  draw.content(P(273, 186), anchor: "west", lab[Endoscope])
  draw.content(P(272, 251), anchor: "west", lab[Aqueous phase])

  // =================== 二、界面高度–时间曲线图 ===================
  // 1) 灰色网格线（x 每 10 s、y 每 20 mm）
  let grid-st = stroke(paint: c-grid, thickness: 0.8pt)
  for k in range(1, 11) {
    let x = px-x(k * 10)
    draw.line(P(x, gy0), P(x, gy1), stroke: grid-st)
  }
  for k in range(1, 9) {
    let y = px-y(k * 20)
    draw.line(P(gx0, y), P(gx1, y), stroke: grid-st)
  }

  // 2) 四条曲线（按原图叠放次序：黄 → 绿 → 红 → 蓝）
  let curve-st(col) = stroke(paint: col, thickness: 1.5pt)
  draw-polyline(curve-yellow-upper, curve-st(c-yel2))
  draw-polyline(curve-yellow-lower, curve-st(c-yel2))
  draw-polyline(curve-green-upper, curve-st(c-green))
  draw-polyline(curve-green-lower, curve-st(c-green))
  draw-polyline(curve-red-upper, curve-st(c-red))
  draw-polyline(curve-red-lower, curve-st(c-red))
  draw.line(P(735, 143), P(gx1, 143), stroke: curve-st(c-red))
  draw-polyline(curve-blue-upper, curve-st(c-blue))
  draw-polyline(curve-blue-lower, curve-st(c-blue))
  draw.line(P(847, 154), P(gx1, 154), stroke: curve-st(c-blue))

  // 3) 坐标框
  let frame-st = stroke(paint: c-ink, thickness: 1.0pt)
  draw.line(P(gx0, gy0), P(gx1, gy0), P(gx1, gy1), P(gx0, gy1), close: true, stroke: frame-st)

  // 4) 刻度与刻度数字
  let tick-st = stroke(paint: c-ink, thickness: 0.9pt)
  for k in range(0, 6) {
    let v = k * 20
    let x = px-x(v)
    draw.line(P(x, gy1), P(x, gy1 + 5), stroke: tick-st)
    draw.content(P(x, gy1 + 11), text(size: 8pt, fill: c-ink, str(v)), anchor: "north")
  }
  for k in range(0, 10) {
    let v = k * 20
    let y = px-y(v)
    draw.line(P(gx0 - 5, y), P(gx0, y), stroke: tick-st)
    draw.content(P(gx0 - 8, y), text(size: 8pt, fill: c-ink, str(v)), anchor: "east")
  }

  // 5) 坐标轴标题
  draw.content(
    P(465, 175),
    rotate(-90deg, reflow: true, text(size: 8.3pt, fill: c-ink)[Vertical Position in batch settler [mm]]),
    anchor: "center",
  )
  draw.content(P(754, 354), text(size: 8.5pt, fill: c-ink)[Time [s]], anchor: "center")

  // 6) 相界面标注（粗体）
  draw.content(P(859, 79), text(size: 8.2pt, weight: "bold", fill: c-ink)[organic], anchor: "center")
  draw.content(P(859, 268), text(size: 8.2pt, weight: "bold", fill: c-ink)[aqueous], anchor: "center")

  // 7) 图例框（右上角圆角方框）
  draw.rect(P(943, 43), P(1041, 132), radius: 8 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  for (y, col, lab) in (
    (57, c-red, "case 1"),
    (78, c-green, "case 2"),
    (99, c-blue, "case 3"),
    (118.5, c-yel2, "case 4"),
  ) {
    draw.line(P(950, y), P(977, y), stroke: stroke(paint: col, thickness: 1.6pt))
    draw.content(P(985, y), text(size: 8pt, fill: c-ink, lab), anchor: "west")
  }
})
