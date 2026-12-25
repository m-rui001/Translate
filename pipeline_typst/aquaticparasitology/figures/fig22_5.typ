// ─────────────────────────────────────────────────────────────────────────────
// 图 22.5  气候变化相关环境因素对 Ribeiroia ondatrae 生活史阶段及其两栖动物宿主的影响
//   中央为生活史循环：Eggs → Gastropod 1st intermediate host → Anuran 2nd intermediate host
//   → Avian definitive host → Eggs（黑色弧线，三角空心箭头；成虫→卵一段无箭头）。
//   四周为环境驱动因子（粗体黑字）及其对相应阶段的效应：
//     青绿色文字＝促进/增加；红色文字＝抑制/减少；黑色文字＝其他效应；
//     青绿/红色粗箭头与折线括号指示受影响的阶段。坐标均按原图像素量取。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 11.06cm, margin: 0pt)
#set text(font: "Arial", size: 6.8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1675
#let H = 1373
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

#let cTeal = rgb("#58c9c3")
#let cRed = rgb("#ec6a6a")

// 文字
#let lab(x, y, s, size: 6.8pt, fill: black, weight: "regular", anchor: "west") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, s), anchor: anchor)

// 实心块箭头（用于环境因子的小箭头）
#let blockArrow(tx, ty, px, py, col: cTeal, w: 12.0, hw: 17.0, hl: 30.0) = {
  let dx = px - tx
  let dy = py - ty
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let nx = -uy
  let ny = ux
  let bx = px - ux * hl
  let by = py - uy * hl
  let q = w / 2
  let pts = (
    (tx + nx * q, ty + ny * q),
    (bx + nx * q, by + ny * q),
    (bx + nx * hw, by + ny * hw),
    (px, py),
    (bx - nx * hw, by - ny * hw),
    (bx - nx * q, by - ny * q),
    (tx - nx * q, ty - ny * q),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: none)
}

// 线 + 实心三角箭头（用于右侧括号与底部竖直箭头）
#let lineArrow(pts, tip, dir, col: cTeal, th: 2.6pt, L: 40, Wd: 40) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th, cap: "round", join: "round"))
  let (dx, dy) = dir
  let bx = tip.at(0) - dx * L
  let by = tip.at(1) - dy * L
  let px = -dy
  let py = dx
  let a = P(tip.at(0), tip.at(1))
  let b = P(bx + px * Wd / 2, by + py * Wd / 2)
  let c = P(bx - px * Wd / 2, by - py * Wd / 2)
  draw.line(a, b, c, close: true, fill: col, stroke: none)
}

// 空心三角箭头（生活史循环用）
#let hollowHead(tip, dir, L: 48, Wd: 46, th: 2.2pt) = {
  let (dx, dy) = dir
  let bx = tip.at(0) - dx * L
  let by = tip.at(1) - dy * L
  let px = -dy
  let py = dx
  let a = P(tip.at(0), tip.at(1))
  let b = P(bx + px * Wd / 2, by + py * Wd / 2)
  let c = P(bx - px * Wd / 2, by - py * Wd / 2)
  draw.line(a, b, c, close: true, fill: white, stroke: (paint: black, thickness: th, join: "round"))
}

// 生活史阶段名称（粗体大字，居中两行）
#let node(cx, y1, y2, s1, s2) = {
  lab(cx, y1, s1, size: 10pt, weight: "bold", anchor: "center")
  if s2 != none { lab(cx, y2, s2, size: 10pt, weight: "bold", anchor: "center") }
}

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -11.06cm), fill: white, stroke: none)

  // ── 生活史阶段节点 ──
  node(462, 440, none, [卵], none)
  node(890, 318, 370, [第一中间宿主], [腹足类])
  node(940, 878, 928, [第二中间宿主], [无尾两栖类])
  node(420, 618, 666, [终宿主], [鸟类])

  // ── 黑色生活史弧线（3 段带空心箭头 + 1 段无箭头）──
  let bz(p0, c1, c2, p3, th: 1.9pt) = draw.bezier(P(p0.at(0), p0.at(1)), P(p3.at(0), p3.at(1)), P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: (paint: black, thickness: th, cap: "round"))
  // Eggs → Gastropod
  bz((498, 432), (530, 392), (562, 366), (602, 356))
  hollowHead((644, 331), (0.86, -0.51))
  // Gastropod → Anuran
  bz((1010, 458), (1072, 545), (1102, 660), (1088, 758))
  hollowHead((1092, 804), (0.08, 0.997))
  // Anuran → Avian
  bz((755, 980), (625, 1000), (470, 930), (430, 805))
  hollowHead((408, 762), (-0.45, -0.89))
  // Avian → Eggs（无箭头）
  bz((413, 596), (420, 560), (432, 520), (450, 486))

  // ── 顶部：Eutrophication（对第一中间宿主的效应）──
  lab(610, 24, [富营养化], size: 8.2pt, weight: "bold")
  lab(640, 62, [螺类数量增加], fill: cTeal)
  lab(640, 95, [螺类生长], fill: cTeal)
  lab(640, 128, [尾蚴产量], fill: cTeal)
  blockArrow(812, 165, 812, 250)

  // ── 左侧：Temperature → Eggs（发育）──
  lab(8, 420, [温度], size: 8.2pt, weight: "bold")
  lab(55, 468, [发育], fill: cTeal)
  blockArrow(293, 468, 382, 468)

  // ── 右侧：红/青括号与 Temperature 效应列表 ──
  // 红色外括号（顶：Gastropod；底：Anuran）
  lineArrow(((1255, 330), (1255, 910), (1172, 910)), (1163, 910), (-1, 0), col: cRed, th: 2.8pt)
  lineArrow(((1255, 330), (1136, 330)), (1126, 330), (-1, 0), col: cRed, th: 2.8pt)
  // 青绿内括号
  lineArrow(((1205, 366), (1205, 884), (1166, 884)), (1158, 884), (-1, 0), col: cTeal, th: 2.8pt)
  lineArrow(((1205, 366), (1136, 366)), (1126, 366), (-1, 0), col: cTeal, th: 2.8pt)
  // 上半列表（约 420–575）
  lab(1295, 425, [螺类生长], fill: cTeal)
  lab(1295, 462, [感染螺生长], fill: cTeal)
  lab(1295, 498, [感染螺繁殖力], fill: cRed)
  lab(1295, 535, [尾蚴发育], fill: cTeal)
  lab(1295, 570, [尾蚴存活], fill: cRed)
  lab(1120, 608, [温度], size: 8.2pt, weight: "bold")
  lab(1295, 650, [尾蚴穿透], fill: cTeal)
  lab(1295, 687, [尾蚴定植], fill: cRed)
  lab(1295, 724, [后囊蚴数量], fill: cRed)
  lab(1295, 760, [蛙类生长], fill: cTeal)
  lab(1295, 795, [蛙类存活], fill: black)
  lab(1295, 830, [蛙类畸形], fill: cRed)

  // ── 底部左：Drying（红折线箭头指向 Anuran）──
  lab(585, 1158, [干涸], size: 8.2pt, weight: "bold")
  lab(632, 1200, [后囊蚴], fill: cRed)
  lab(632, 1235, [数量], fill: cRed)
  lineArrow(((735, 1170), (812, 1170), (812, 1000)), (812, 968), (0, -1), col: cRed, th: 2.6pt, L: 44, Wd: 40)

  // ── 底部中：Salinity ──
  lab(920, 1285, [盐度], size: 8.2pt, weight: "bold")
  lab(970, 1330, [后囊蚴数量], fill: cTeal)
  lab(970, 1362, [抗寄生虫活性], fill: cRed)
  blockArrow(936, 1210, 936, 975, col: cTeal, w: 10, hw: 16, hl: 32)
  blockArrow(985, 1210, 985, 975, col: cRed, w: 10, hw: 16, hl: 32)

  // ── 底部右：Eutrophication（对第二中间宿主）──
  lab(1055, 1145, [富营养化], size: 8.2pt, weight: "bold")
  lab(1105, 1185, [后囊蚴数量], fill: cTeal)
  lab(1105, 1220, [蛙类畸形], fill: cTeal)
  blockArrow(1100, 1060, 1100, 975, col: cTeal, w: 10, hw: 16, hl: 32)
})
