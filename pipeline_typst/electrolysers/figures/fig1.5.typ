// 图 1.5：单电子转移氧化还原反应的能量景貌示意
// 左：一般势垒曲线（浅蓝实线）、催化剂降低后的势垒（浅蓝虚线）与两条成角度直线近似（细蓝线）；
// 右：将活化能垒用两条成角度直线近似，标出各电势变化量。原图 1688 × 744 px
#set page(width: 16cm, height: 16 * 744 / 1688 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1688
#let H = 744
#let CW = 16
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")

// 实心箭头线段
#let _arrow(a, b, thickness: 1.8pt, scale: 1.0) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图：势能景貌 =================
  // 坐标轴
  _arrow(P(79, 708), P(79, 232), thickness: 2.4pt, scale: 1.15)
  _arrow(P(79, 706), P(860, 706), thickness: 2.4pt, scale: 1.15)

  // 两条黑色水平虚线：势垒顶部参考线与初始能级
  draw.line(P(79, 313), P(371, 313), stroke: (paint: c-ink, thickness: 2.0pt, dash: (8pt, 7pt)))
  draw.line(P(79, 496), P(763, 496), stroke: (paint: c-ink, thickness: 2.0pt, dash: (8pt, 7pt)))

  // 势垒曲线（粗浅蓝实线）
  let curve = ((100, 493), (180, 493), (220, 492), (240, 488), (260, 479),
    (280, 465), (300, 443), (320, 411), (340, 377), (360, 344),
    (375, 320), (388, 308), (398, 305), (408, 307), (418, 313),
    (428, 323), (438, 338), (450, 360), (462, 388), (474, 415),
    (486, 442), (498, 466), (510, 482), (522, 490), (535, 494),
    (548, 496), (565, 501), (585, 504), (610, 505), (650, 505),
    (690, 505), (735, 504))
  draw.line(..curve.map(((x, y)) => P(x, y)), stroke: 2.3pt + c-blue)

  // 降低后的势垒（浅蓝虚线）
  let low = ((261, 530), (271, 520), (283, 507), (295, 496), (310, 477),
    (325, 452), (340, 424), (356, 388), (372, 358), (388, 338),
    (402, 331), (414, 334), (428, 344))
  draw.line(..low.map(((x, y)) => P(x, y)),
    stroke: (paint: c-blue, thickness: 2.2pt, dash: (9pt, 8pt)))

  // 两条成角度直线近似（细蓝线）
  draw.line(P(375, 228), P(540, 526), stroke: 1.5pt + c-blue)
  draw.line(P(429, 228), P(375, 313), stroke: 1.5pt + c-blue)

  // 左侧向下小箭头：能量降低 −F(E − φ)
  _arrow(P(197, 500), P(197, 548), thickness: 1.8pt, scale: 0.95)

  // 左图文字
  draw.content(P(130, 165), text(size: 13pt)[电子], anchor: "center")
  draw.content(P(125, 226), text(size: 13pt)[能量], anchor: "center")
  draw.content(P(218, 623), text(size: 13pt)[$-F (E - phi.alt)$], anchor: "center")
  draw.content(P(744, 670), text(size: 13pt)[进入电解液], anchor: "center")

  // ================= 右图：直线近似能垒 =================
  // 顶部黑色实线
  draw.line(P(1385, 74), P(1688, 74), stroke: 2.0pt + c-ink)

  // 两条黑色水平参考线（虚线/点线）
  draw.line(P(1385, 187), P(1676, 187), stroke: (paint: c-ink, thickness: 2.0pt, dash: (8pt, 7pt)))
  draw.line(P(1385, 322), P(1688, 322), stroke: (paint: c-ink, thickness: 2.0pt, dash: (3pt, 5pt)))

  // 浅蓝粗折线：平台—上升—越过顶部—下降
  draw.line(P(1158, 469), P(1292, 469), stroke: 2.3pt + c-blue)
  draw.line(P(1292, 467), P(1565, 30), stroke: 2.3pt + c-blue)
  draw.line(P(1508, 22), P(1655, 288), stroke: 2.3pt + c-blue)
  // 浅蓝虚线：底部平台与斜向能垒
  draw.line(P(1165, 717), P(1288, 717),
    stroke: (paint: c-blue, thickness: 2.2pt, dash: (9pt, 8pt)))
  draw.line(P(1292, 712), P(1632, 136),
    stroke: (paint: c-blue, thickness: 2.2pt, dash: (9pt, 8pt)))

  // 三个竖直箭头
  _arrow(P(1538, 82), P(1538, 190), thickness: 2.0pt, scale: 0.95)   // 指向下：−α_O F(E − φ)
  draw.line(P(1601, 322), P(1601, 197), stroke: 2.0pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 0.95)))        // 指向上：α_R F(E − φ)
  _arrow(P(1291, 474), P(1291, 711), thickness: 2.0pt, scale: 0.95)   // 指向下：−F(E − φ)

  // 右图文字
  draw.content(P(1162, 133), text(size: 13pt)[$-alpha_("O") F (E - phi.alt)$], anchor: "center")
  draw.content(P(1145, 249), text(size: 13pt)[$alpha_("R") F (E - phi.alt)$], anchor: "center")
  draw.content(P(1133, 601), text(size: 13pt)[$-F (E - phi.alt)$], anchor: "center")
})
