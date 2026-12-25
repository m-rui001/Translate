// 图 2.10：H₂-Br₂ 液流电池充电示意——主体区只有迁移、边界层同时存在扩散
// 左右两条浅蓝竖条为电极；两条黑色粗箭头为迁移通量（H⁺ 向右、Br⁻ 向左）；
// 黑色曲线为 c(x)；灰色虚线箭头为边界层内补偿的扩散通量；竖直虚线标出边界层边界。
// 原图 1527 × 565 px
#set page(width: 17cm, height: 17 * 565 / 1527 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1527
#let H = 565
#let CW = 17
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-grey = rgb("#cccccc")
#let c-blue-l = rgb("#bcd6ed")

// 实心三角箭头（屏幕坐标）
#let _head(tip, dir, len, half, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: col, stroke: none,
  )
}

// 灰色虚线通量箭头：左端指向左、右端指向右，中心行 y、虚线关于中段对称
#let _flux-row(yc) = {
  // 左侧：箭头尖 (88)← 底 (116)，然后虚线短段
  _head((88, yc), (-1, 0), 28, 14, c-grey)
  draw.line(P(116, yc), P(126, yc), stroke: 1.7pt + c-grey)
  for x0 in (139, 172, 204, 237, 269) {
    draw.line(P(x0, yc), P(x0 + 19, yc), stroke: 1.7pt + c-grey)
  }
  // 右侧：虚线短段 + 箭头 (1342)→
  for x0 in (1142, 1174, 1207, 1239, 1271) {
    draw.line(P(x0, yc), P(x0 + 19, yc), stroke: 1.7pt + c-grey)
  }
  draw.line(P(1304, yc), P(1314, yc), stroke: 1.7pt + c-grey)
  _head((1342, yc), (1, 0), 28, 14, c-grey)
}

// 黑色曲线 c(x) 采样点（由原图逐列量取中心）
#let cpts = (
  (87, 409.0), (99, 389.8), (111, 364.5), (123, 350.4), (135, 341.2), (147, 332.5), (159, 320.7),
  (171, 306.3), (183, 293.7), (195, 283.0), (207, 273.3), (219, 264.2), (231, 255.6),
  (243, 247.5), (255, 239.7), (267, 232.6), (279, 226.5), (291, 221.1), (300, 218.0),
  (340, 210.2), (380, 206.5), (420, 205.5), (460, 205.1), (500, 204.8), (540, 204.5),
  (580, 204.2), (620, 203.7), (660, 203.0), (700, 202.3), (740, 201.7), (780, 201.0),
  (820, 200.3), (860, 199.8), (900, 199.5), (940, 199.2), (980, 198.8), (1020, 198.5),
  (1060, 198.2), (1100, 197.6), (1120, 196.3), (1128, 194.9), (1136, 193.3), (1144, 191.7),
  (1152, 189.8), (1160, 187.3), (1168, 183.9), (1176, 180.4), (1184, 176.5), (1192, 172.0),
  (1200, 167.0), (1208, 161.8), (1216, 156.3), (1224, 150.2), (1232, 143.9), (1240, 137.3),
  (1248, 130.4), (1256, 123.2), (1264, 115.6), (1272, 107.6), (1280, 99.3), (1288, 90.7),
  (1296, 81.7), (1304, 72.2), (1312, 62.4), (1320, 52.0), (1328, 40.3), (1336, 27.4), (1338, 24.0),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 两侧电极竖条（浅蓝）=====================
  draw.rect(P(80, 159), P(86, 452), fill: c-blue-l, stroke: none)
  draw.rect(P(1345, 159), P(1351, 452), fill: c-blue-l, stroke: none)

  // ===================== 边界层竖直虚线（x=290 与 x=1140）=====================
  for i in range(8) {
    let y0 = 159 + i * 45.4
    for xc in (290, 1140) {
      draw.line(P(xc, y0), P(xc, y0 + 18.5), stroke: 1.2pt + c-ink)
    }
  }

  // ===================== 灰色扩散通量虚线箭头（y=435 与 y=477）=====================
  _flux-row(435)
  _flux-row(477)

  // ===================== 黑色迁移通量箭头 =====================
  // 上层：H⁺ 向右（x 87 → 1340）
  draw.line(P(87, 320.5), P(1315, 320.5), stroke: 2pt + c-ink)
  _head((1340, 320.5), (1, 0), 25, 14.5, c-ink)
  // 下层：Br⁻ 向左（1342 → 87）
  draw.line(P(114, 360.5), P(1342, 360.5), stroke: 2pt + c-ink)
  _head((87, 360.5), (-1, 0), 27, 14.5, c-ink)

  // ===================== 浓度分布曲线 c(x) =====================
  draw.line(..cpts.map(((x, y)) => P(x, y)), stroke: 2pt + c-ink)

  // ===================== 顶部物种与电极反应标注 =====================
  draw.content(P(74, 127), text(size: 17pt)[Br#super[−]], anchor: "center")
  draw.line(P(131, 131), P(163, 131), stroke: 1.6pt + c-ink)
  _head((177, 131), (1, 0), 14, 8, c-ink)
  for cx in (197, 219, 241) {
    draw.circle(P(cx + 3, 141.5), radius: 3.2 * u, fill: c-ink, stroke: none)
  }
  draw.content(P(1317, 126), text(size: 17pt)[H#super[+]], anchor: "center")
  draw.line(P(1369, 131), P(1401, 131), stroke: 1.6pt + c-ink)
  _head((1415, 131), (1, 0), 14, 8, c-ink)
  for cx in (1435, 1457, 1479) {
    draw.circle(P(cx + 3, 141.5), radius: 3.2 * u, fill: c-ink, stroke: none)
  }

  // ===================== 文字标注 =====================
  draw.content(P(761, 150), text(size: 17pt)[混合均匀的主体], anchor: "center")
  draw.content(P(196, 231), text(size: 17pt)[$c(x)$], anchor: "center")
  draw.content(P(720, 276), text(size: 17pt)[0.8H#super[+]], anchor: "center")
  draw.content(P(212, 397), text(size: 17pt)[0.8Br#super[−]], anchor: "center")
  draw.content(P(728, 412), text(size: 17pt)[0.2Br#super[−]], anchor: "center")
  draw.content(P(1259, 401), text(size: 17pt)[0.2Br#super[−]], anchor: "center")
  draw.content(P(210, 511), text(size: 17pt)[0.8H#super[+]], anchor: "center")
  draw.content(P(1253, 512), text(size: 17pt)[0.2H#super[+]], anchor: "center")
})
