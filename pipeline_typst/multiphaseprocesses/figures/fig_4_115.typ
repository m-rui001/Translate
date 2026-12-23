// =====================================================================
// 图 4.115 —— 膜通量随时间的变化 (a) 与不同处理阶段后的 Sauter 平均粒径 (b)
// （CeTZ 手工重绘，带误差棒与图例）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_115.png（1062×546 px）
//
// 绘制约定：坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 换算到
// 画布坐标（cm，y 向上）。数据点由原图逐列量取（面板 a 为稠密时间序列，
// 每 5 px 取一点；面板 b 为三组带误差棒的均值点）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1062 : 546，宽 22 cm
#let W = 1062
#let H = 546
#let u = 22 / W
#set page(width: 22cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与文字样式（取自原图）
// ---------------------------------------------------------------------
#let c-blue   = rgb("#0EAEE5") // 50C18- 0.5wt%
#let c-orange = rgb("#FDBD29") // 50C18+ 0.5wt
#let c-green  = rgb("#89C763") // 100C18+ 1.0wt%
#let c-ink    = rgb("#221F20") // 坐标轴、文字、虚线

#let frame-stroke = stroke(paint: c-ink, thickness: 1.0pt)
#let tick-stroke  = stroke(paint: c-ink, thickness: 1.0pt)
#let tick-text(body) = text(size: 12.6pt, fill: c-ink, body)
#let axis-title(body) = text(size: 13pt, fill: c-ink, body)
#let legend-text(body) = text(size: 12.3pt, fill: c-ink, body)
#let badge-letter(body) = text(size: 15pt, fill: c-ink, weight: "bold", style: "italic", body)

// ---------------------------------------------------------------------
// 两个面板的绘图区（原图像素边界）
//   a：x 80.5–497，y 109.5–414.5（横轴 0–90 min，纵轴 0–1.0）
//   b：x 630.5–1047，y 109.5–414.5（纵轴 0–40 μm，横轴为三个分类）
// ---------------------------------------------------------------------
#let pa = (l: 80.5, r: 497.0, t: 109.5, b: 414.5)
#let pb = (l: 630.5, r: 1047.0, t: 109.5, b: 414.5)

// 面板 a 数据坐标 → 原图像素
#let ax(xv) = pa.l + xv / 90 * (pa.r - pa.l)
#let ay(yv) = pa.b - yv / 1.0 * (pa.b - pa.t)
// 面板 b 数值 → 原图像素（纵轴 0–40）
#let by(v) = pb.b - v / 40 * (pb.b - pb.t)

// ---------------------------------------------------------------------
// 数据标记
// ---------------------------------------------------------------------
#let sq(x, y, col, s: 8.6) = draw.rect(
  P(x - s / 2, y - s / 2), P(x + s / 2, y + s / 2), fill: col, stroke: none)

// 正三角形（尖角朝上），(x, y) 为几何中心；底宽 12 px、高 10 px
#let tri(x, y, col, hw: 6, hh: 5) = draw.line(
  P(x, y - hh), P(x + hw, y + hh), P(x - hw, y + hh), close: true, fill: col, stroke: none)

// 面板 a 的稠密时间序列：按像素点列依次画小方块 / 小三角
#let draw-cloud(pts, col, kind: "sq") = {
  for (x, y) in pts {
    if kind == "sq" { sq(x, y, col) } else { tri(x, y, col) }
  }
}

// 带端帽的误差棒（面板 b）：竖线 + 上下水平端帽（半宽 4.5 px）
#let err-bar(x, y0, y1, col) = {
  let st = stroke(paint: col, thickness: 1.4pt)
  draw.line(P(x, y0), P(x, y1), stroke: st)
  for yy in (y0, y1) {
    draw.line(P(x - 5.5, yy), P(x + 5.5, yy), stroke: st)
  }
}

// 旋转文字：reflow: true 使排版盒按旋转后尺寸计算，避免布局盒越出画布包围盒
#let rot-text(body, ang) = rotate(ang, reflow: true, body)

// 面板编号圆徽：圆半径 24 px
#let badge(cx, cy, letter) = {
  draw.circle(P(cx, cy), radius: 24 * u, stroke: stroke(paint: c-ink, thickness: 1.7pt))
  draw.content(P(cx, cy - 1), anchor: "center", badge-letter[#letter])
}

// 面板 a 的坐标框架：四周实线 + 内向刻度
//   横轴：每 5 min 一条刻度（长 6 px），标签每 10 min 一个
//   纵轴：每 0.1 一条刻度（长 6 px），标签每 0.2 一个
#let frame-a() = {
  draw.rect(P(pa.l, pa.t), P(pa.r, pa.b), stroke: frame-stroke)
  for k in range(1, 18) { // 每 5 min
    let x = ax(k * 5)
    draw.line(P(x, pa.b), P(x, pa.b - 6), stroke: tick-stroke) // 下边
    draw.line(P(x, pa.t), P(x, pa.t + 6), stroke: tick-stroke) // 上边
  }
  for k in range(1, 10) { // 每 0.1
    let y = ay(k * 0.1)
    draw.line(P(pa.l, y), P(pa.l + 6, y), stroke: tick-stroke) // 左边
    draw.line(P(pa.r, y), P(pa.r - 6, y), stroke: tick-stroke) // 右边
  }
}

// 面板 b 的坐标框架：四周实线 + 内向刻度
//   纵轴：每 5 μm 一条刻度（长 6 px），标签每 10 μm 一个
//   横轴：分类处有刻度（位置 x = 699.5 / 838 / 976）
#let cat-xs = (699.5, 838.0, 976.0)
#let frame-b() = {
  draw.rect(P(pb.l, pb.t), P(pb.r, pb.b), stroke: frame-stroke)
  for k in range(1, 8) { // 每 5 μm
    let y = by(k * 5)
    draw.line(P(pb.l, y), P(pb.l + 6, y), stroke: tick-stroke)
    draw.line(P(pb.r, y), P(pb.r - 6, y), stroke: tick-stroke)
  }
  for x in cat-xs {
    draw.line(P(x, pb.b), P(x, pb.b - 6), stroke: tick-stroke)
    draw.line(P(x, pb.t), P(x, pb.t + 6), stroke: tick-stroke)
  }
}

// ---------------------------------------------------------------------
// 面板 a 三组时间序列（原图像素坐标，逐列量取）
// ---------------------------------------------------------------------
#let pts-blue = (
  (106, 207.7), (111, 216.4), (116, 212.8), (121, 216.3), (126, 217.0), (131, 217.8), (136, 217.8), (141, 217.5),
  (146, 215.6), (151, 217.0), (156, 216.8), (161, 217.5), (166, 217.5), (171, 218.0), (176, 217.9), (181, 218.0),
  (186, 216.6), (191, 216.4), (196, 217.2), (201, 214.2), (206, 214.4), (211, 215.6), (216, 216.7), (221, 215.0),
  (226, 214.8), (231, 215.7), (236, 216.0), (241, 214.6), (246, 213.7), (251, 215.5), (256, 215.6), (261, 213.2),
  (266, 213.2), (271, 214.7), (276, 211.9), (281, 213.4), (286, 213.1), (291, 213.4), (296, 212.6), (301, 212.8),
  (306, 212.7), (311, 211.2), (316, 211.2), (321, 211.3), (326, 210.7), (331, 212.8), (336, 212.0), (341, 211.9),
  (346, 211.0), (351, 212.3), (356, 211.1), (361, 211.0), (366, 211.2), (371, 209.9), (376, 208.5), (381, 206.6),
  (386, 211.0), (391, 210.6), (396, 211.3), (401, 211.6), (406, 209.0), (411, 208.7), (416, 209.5), (421, 209.7),
  (426, 209.9), (431, 211.6), (436, 210.2), (441, 210.4), (446, 210.5), (451, 209.0), (456, 209.6), (461, 209.1),
  (466, 208.4), (471, 210.2), (476, 211.7), (481, 212.5), (486, 211.0), (491, 211.0),
)
#let pts-orange = (
  (100, 232.8), (105, 237.0), (110, 238.5), (115, 238.9), (120, 240.7), (125, 240.5), (130, 242.0), (135, 243.7),
  (140, 244.4), (145, 245.3), (150, 246.0), (155, 245.6), (160, 245.4), (165, 246.3), (170, 253.6), (175, 249.9),
  (180, 245.5), (185, 245.8), (190, 246.0), (195, 244.1), (203, 245.9), (208, 245.9), (213, 247.4), (218, 247.5),
  (223, 248.4), (228, 246.2), (233, 246.6), (238, 246.8), (243, 245.0), (248, 247.0), (253, 248.8), (258, 248.0),
  (263, 246.8), (268, 247.0), (273, 247.3), (278, 247.0), (283, 248.1), (288, 249.2), (293, 248.1), (298, 246.3),
  (303, 246.7), (308, 247.5), (313, 247.4), (318, 249.0), (323, 249.2), (328, 248.4), (333, 250.3), (338, 248.8),
  (343, 247.2), (348, 253.0), (353, 250.4), (358, 248.9), (363, 249.8), (368, 250.0), (373, 250.5),
)
#let pts-green = (
  (91, 189.9), (96, 201.6), (101, 221.9), (106, 227.4), (111, 227.9), (116, 227.3), (121, 229.1), (126, 228.0),
  (131, 227.8), (136, 227.8), (141, 227.6), (146, 227.9), (151, 228.8), (156, 228.8), (161, 231.1), (166, 228.8),
  (171, 228.7), (176, 228.4), (181, 229.0), (186, 227.8), (191, 227.3), (196, 228.5), (201, 226.7), (206, 226.4),
  (211, 226.3), (216, 226.3), (221, 228.3), (226, 225.8), (231, 225.5), (236, 224.7), (241, 223.9), (246, 224.2),
  (251, 225.3), (256, 224.7), (261, 223.8), (266, 224.3), (271, 224.9), (276, 221.9), (281, 223.2), (286, 223.0),
  (291, 223.6), (296, 222.5), (301, 221.0), (306, 221.0), (311, 221.0), (316, 222.0), (321, 222.9), (326, 220.2),
  (331, 221.9), (336, 221.0), (341, 220.4), (346, 219.7), (351, 221.7), (356, 220.7), (361, 220.6), (366, 220.8),
  (371, 219.2), (376, 218.0), (381, 219.0), (386, 222.0), (391, 218.8), (396, 219.1), (401, 220.3), (406, 220.1),
  (411, 218.3), (416, 219.7), (421, 219.0), (426, 218.7), (431, 220.3), (436, 218.3), (441, 218.6), (446, 220.4),
  (451, 219.5), (456, 219.4), (461, 218.7), (466, 217.9), (471, 220.2), (476, 218.6),
)

#canvas({
  // 白底铺满整页（固定画布边界）
  draw.rect((0cm, 0cm), (22cm, -H * u * 1cm), fill: white, stroke: none)

  // ================= 面板 (a) =================
  badge(36, 36, "a")
  // 起始阶段的离群点（通量骤降前的高值点）
  // 蓝色：t≈1.3 min 处 0.37，t≈2.9 min 处 0.84，t≈4.9 min 处 0.70
  sq(86.5, 302, c-blue)
  sq(94, 159.5, c-blue)
  sq(103, 200, c-blue)
  // 橙色：t≈2.9 min 处 0.73，t≈4.2 min 处 0.60
  sq(94, 192.5, c-orange)
  sq(100.5, 228, c-orange)
  // 绿色：t≈2.4 min 处 0.81，t≈3.6 min 处 0.66
  tri(91.5, 168, c-green)
  tri(97, 213, c-green)
  // 三个系列的主体数据密集段（先橙、再绿、后蓝，与原图叠放次序一致）
  draw-cloud(pts-orange, c-orange)
  draw-cloud(pts-green, c-green, kind: "tri")
  draw-cloud(pts-blue, c-blue)
  frame-a()

  // 面板 a 文字：纵轴刻度（右对齐于轴左 7 px）
  for (label, v) in (("1.0", 1.0), ("0.8", 0.8), ("0.6", 0.6), ("0.4", 0.4), ("0.2", 0.2), ("0.0", 0.0)) {
    draw.content(P(pa.l - 7, ay(v)), anchor: "east", tick-text(label))
  }
  // 横轴刻度（0–90，步长 10）
  for k in range(0, 10) {
    draw.content(P(ax(k * 10), pa.b + 18), anchor: "center", tick-text(str(k * 10)))
  }
  // 轴标题
  draw.content(P(316, 464), anchor: "center", axis-title("time [min]"))
  draw.content(P(25, 262), anchor: "center", rot-text(axis-title("normalized flux [-]"), -90deg))

  // 面板 a 图例（圆角白底框，紧贴绘图区右下角）
  draw.rect(P(345, 301), P(497, 414), radius: 11 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.content(P(422.5, 324), anchor: "center", legend-text("Flux at 4 bar:"))
  sq(378.5, 349, c-blue)
  draw.content(P(397, 350), anchor: "west", legend-text("50C18-"))
  sq(378.5, 374.5, c-orange)
  draw.content(P(397, 375), anchor: "west", legend-text("50C18+"))
  tri(378.5, 400, c-green)
  draw.content(P(397, 399), anchor: "west", legend-text("100C18+"))

  // ================= 面板 (b) =================
  badge(584, 36, "b")
  // 参考水平虚线：y = 17.2 μm（原图 y≈283.5），横贯整个绘图区
  draw.line(P(pb.l, 283.5), P(pb.r, 283.5), stroke: (paint: c-ink, thickness: 1.6pt, dash: (array: (11pt, 7pt), phase: 0pt)))

  // 三组数据：x 为分类位置，每条误差棒自下而上绘制
  //   阶段 1 fresh：蓝 20.1±5.9，橙 16.7±5.9，绿 11.9±3.2
  //   阶段 2 after reaction：蓝 21.0±6.3，橙 16.5±5.2，绿 18.8±5.1
  //   阶段 3 after filtration：蓝 17.7±5.4，橙 18.2±5.6，绿 14.2±3.9
  for (cx, data) in (
    (699.5, ((216.5, 306.0, c-blue), (241.5, 331.5, c-orange), (299.5, 348.5, c-green))),
    (838.0, ((206.5, 302.5, c-blue), (249.0, 328.5, c-orange), (232.5, 310.0, c-green))),
    (976.0, ((238.5, 320.5, c-blue), (233.5, 318.5, c-orange), (276.5, 336.5, c-green))),
  ) {
    for (y0, y1, col) in data {
      err-bar(cx, y0, y1, col)
    }
    // 标记：蓝色方块、橙色方块居中，绿色三角覆盖在其上（与原图一致）
    sq(cx, (data.at(0).at(0) + data.at(0).at(1)) / 2, c-blue, s: 11)
    sq(cx, (data.at(1).at(0) + data.at(1).at(1)) / 2, c-orange, s: 11)
    let gy = (data.at(2).at(0) + data.at(2).at(1)) / 2
    tri(cx, gy, c-green, hw: 7.5, hh: 6)
  }
  frame-b()

  // 面板 b 纵轴刻度文字
  for (label, v) in (("40", 40), ("30", 30), ("20", 20), ("10", 10), ("0", 0)) {
    draw.content(P(pb.l - 7, by(v)), anchor: "east", tick-text(label))
  }
  // 横轴分类标签（逆时针倾斜 45°）
  for (label, cx, cy) in (
    ("fresh", 679, 442),
    ("after reaction", 810, 455),
    ("after filtration", 947, 457),
  ) {
    draw.content(P(cx, cy), anchor: "center", rot-text(tick-text(label), -45deg))
  }
  // 纵轴标题（竖排）
  draw.content(P(566, 262), anchor: "center", rot-text(axis-title("Sauter mean diameter [μm]"), -90deg))

  // 面板 b 图例（圆角白底框，位于右上角，与绘图区上/右轴相接）
  draw.rect(P(835, 110.5), P(1047, 196), radius: 10 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  sq(854, 130, c-blue, s: 11)
  draw.content(P(866, 131), anchor: "west", legend-text("50C18- 0.5wt%"))
  sq(854, 155, c-orange, s: 11)
  draw.content(P(866, 155), anchor: "west", legend-text("50C18+ 0.5wt"))
  tri(854, 180, c-green, hw: 7.5, hh: 6)
  draw.content(P(866, 180), anchor: "west", legend-text("100C18+ 1.0wt%"))
})
