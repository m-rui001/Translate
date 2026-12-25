// 图 5.2：左：AFC、PEMFC、SOFC 的典型极化曲线（V_cell–j）；
// 右：PEMFC（1.156 V）与 SOFC（1.1 V）在 0.7 V 运行时活化/传质/欧姆损失的分解柱状图。
// 原图 1721 × 738 px
#set page(width: 16cm, height: 16 * 738 / 1721 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "Times New Roman")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1721
#let H = 738
#let CW = 16
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#4472c3")
#let c-orange = rgb("#ed7c31")
#let c-gray = rgb("#a5a5a5")
#let c-lblue = rgb("#bcd6ed")

// 带标记点的折线（向量箭头、圆形/方形/三角形标记，像素坐标）
#let _series(pts, color, marker) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: 1.8pt + color)
  for (x, y) in pts {
    if marker == "circle" {
      draw.circle(P(x, y), radius: 8.5 * u, fill: color, stroke: none)
    } else if marker == "square" {
      draw.rect(P(x - 8.5, y - 8.5), P(x + 8.5, y + 8.5), fill: color, stroke: none)
    } else {
      // 正三角形标记，顶点向上
      draw.line(P(x, y - 11), P(x + 11, y + 9), P(x - 11, y + 9), close: true,
        fill: color, stroke: none)
    }
  }
}

// 竖直双向箭头（像素坐标）
#let _dv(x, y0, y1, thickness: 1.6pt, scale: 1.15) = {
  draw.line(P(x, y0), P(x, y1), stroke: thickness + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: scale),
           end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左图：极化曲线 ====================
  // 坐标框
  let x0 = 203.5
  let y0 = 598.5
  let x1 = 941
  let y1 = 76
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: 1.3pt + c-ink)

  // 纵轴刻度：0.2 V 主刻度（内伸 10 px），0.05 V 次刻度（内伸 5 px）
  for k in range(0, 23) {
    let v = k * 0.05
    let y = y0 - 475 * v
    if y < y1 - 0.5 { break }
    let len = if calc.rem(k, 4) == 0 { 11 } else { 5 }
    draw.line(P(x0, y), P(x0 + len, y), stroke: 0.9pt + c-ink)
  }
  // 横轴刻度：每 1 kA/m² 次刻度，每 5 kA/m² 主刻度
  for k in range(1, 31) {
    let x = x0 + 24.57 * k
    let len = if calc.rem(k, 5) == 0 { 11 } else { 5 }
    draw.line(P(x, y0), P(x, y0 - len), stroke: 0.9pt + c-ink)
  }

  // 刻度数字
  for (k, s) in ((0, "0"), (5, "5"), (10, "10"), (15, "15"), (20, "20"), (25, "25"), (30, "30")) {
    draw.content(P(x0 + 24.57 * k + 6, 628), text(size: 10pt)[#s], anchor: "center")
  }
  for (v, s) in ((1.0, "1"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0.0, "0")) {
    draw.content(P(180, y0 - 475 * v - 8), text(size: 10pt)[#s], anchor: "east")
  }
  // 轴标题
  draw.content(P(64, 306), rotate(-90deg, reflow: true, text(size: 12pt)[$V_"cell" " [V]"$]), anchor: "center")
  draw.content(P(590, 689), text(size: 12pt)[$j$ [kA/m#super[2]]], anchor: "center")

  // V = 0.70 V 参考虚线（约在 0.703 V）
  draw.line(P(203.5, 264.5), P(940, 264.5), stroke: (paint: c-ink, thickness: 1.9pt, dash: (5.3pt, 3.2pt)))

  // 三条极化曲线（蓝 AFC、灰 SOFC、橙 PEM；灰在蓝之上、橙在灰之上，与原图遮挡一致）
  let afc = ((201, 102), (210, 121), (219, 133), (252, 137), (274, 142), (299, 151),
    (325, 153), (348, 158), (373, 162), (399, 167), (424, 169), (447, 174),
    (470, 176), (495, 178))
  _series(afc, c-blue, "circle")
  let sofc = ((203, 80), (213, 103), (222, 122), (231, 137), (242, 148), (301, 195),
    (349, 232), (399, 271), (448, 294), (498, 324), (547, 356), (596, 393), (645, 448))
  _series(sofc, c-gray, "triangle")
  let pem = ((202, 145), (208, 177), (215, 194), (222, 199), (230, 205), (240, 210),
    (252, 215), (266, 221), (282, 226), (303, 233), (330, 242), (365, 253),
    (412, 262), (450, 274), (494, 286), (535, 297), (579, 309), (623, 320),
    (664, 332), (708, 343), (750, 355), (796, 368), (837, 382), (875, 396), (909, 424))
  _series(pem, c-orange, "square")

  // 图例
  for (yy, col, marker, name) in ((115, c-blue, "circle", "AFC"),
                                  (167, c-orange, "square", "PEM"),
                                  (222, c-gray, "triangle", "SOFC")) {
    draw.line(P(670, yy), P(730, yy), stroke: 1.8pt + col)
    if marker == "circle" {
      draw.circle(P(700, yy), radius: 8.5 * u, fill: col, stroke: none)
    } else if marker == "square" {
      draw.rect(P(700 - 8.5, yy - 8.5), P(700 + 8.5, yy + 8.5), fill: col, stroke: none)
    } else {
      draw.line(P(700, yy - 11), P(711, yy + 9), P(689, yy + 9), close: true,
        fill: col, stroke: none)
    }
    draw.content(P(743, yy - 5), text(size: 11pt)[#name], anchor: "west")
  }

  // 极化损失分区文字
  draw.content(P(321, 550), text(size: 12pt)[活化], anchor: "center")
  draw.content(P(603, 557), text(size: 12pt)[欧姆], anchor: "center")
  draw.content(P(812, 545), text(size: 12pt)[传质], anchor: "center")

  // ==================== 右图：损失分解柱状图 ====================
  // 左柱：PEMFC，总电压 1.156 V（顶 81，底 699）
  draw.rect(P(1057, 81), P(1232, 699), fill: white, stroke: 1.2pt + c-ink)
  draw.rect(P(1057, 81), P(1232, 247), fill: c-lblue, stroke: 1.2pt + c-ink)
  draw.rect(P(1057, 250), P(1232, 273), fill: c-lblue, stroke: 1.2pt + c-ink)
  draw.rect(P(1057, 276), P(1232, 320), fill: c-lblue, stroke: 1.2pt + c-ink)
  // 右柱：SOFC，总电压 1.1 V（顶 114，底 699）
  draw.rect(P(1523, 114), P(1679, 699), fill: white, stroke: 1.2pt + c-ink)
  draw.rect(P(1523, 114), P(1679, 139), fill: c-lblue, stroke: 1.2pt + c-ink)
  draw.rect(P(1523, 142), P(1679, 157), fill: c-lblue, stroke: 1.2pt + c-ink)
  draw.rect(P(1523, 160), P(1679, 324), fill: c-lblue, stroke: 1.2pt + c-ink)

  // 柱顶电压数值
  draw.content(P(1148, 42), text(size: 11pt)[1.156 V], anchor: "center")
  draw.content(P(1608, 61), text(size: 11pt)[1.1 V], anchor: "center")

  // V_cell = 0.7 V 双向箭头（两柱的白色区域内）
  _dv(1148, 340, 682, thickness: 1.8pt, scale: 1.25)
  _dv(1601, 340, 682, thickness: 1.8pt, scale: 1.25)
  draw.content(P(1370, 482), text(size: 10pt)[$V_"cell" = 0.7 " V"$], anchor: "center")

  // 损失名称与指引线
  draw.content(P(1370, 115), text(size: 12pt)[阴极], anchor: "center")
  draw.line(P(1237, 115), P(1290, 115), stroke: 1.3pt + c-ink)
  draw.line(P(1450, 115), P(1518, 115), stroke: 1.3pt + c-ink)

  draw.content(P(1380, 202), text(size: 12pt)[传质], anchor: "center")
  draw.line(P(1237, 260), P(1275, 240), stroke: 1.3pt + c-ink)
  draw.line(P(1465, 155), P(1495, 135), stroke: 1.3pt + c-ink)

  draw.content(P(1390, 290), text(size: 12pt)[欧姆], anchor: "center")
  draw.line(P(1237, 321), P(1310, 321), stroke: 1.3pt + c-ink)
  draw.line(P(1447, 321), P(1518, 321), stroke: 1.3pt + c-ink)

  draw.content(P(1390, 678), text(size: 12pt)[阳极], anchor: "center")
  draw.line(P(1237, 680), P(1270, 666), stroke: 1.3pt + c-ink)
  draw.line(P(1495, 678), P(1518, 665), stroke: 1.3pt + c-ink)
})
