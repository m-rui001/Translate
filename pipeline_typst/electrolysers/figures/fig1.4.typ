// 图 1.4：沿反应坐标的势能变化：活化能 Ea 能垒（蓝实线）与催化剂降低后的能垒（蓝虚线），
// 以及反应自由能 ΔG。原图 963 × 591 px
#set page(width: 12cm, height: 12 * 591 / 963 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 963
#let H = 591
#let CW = 12
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-curve = rgb("#bcd6ed")
#let c-curve-dash = rgb("#c4d9ec")

// 实心箭头线段（终点带箭头）
#let _arrow(a, b, thickness: 1.6pt) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 0.9)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（带箭头）
  _arrow(P(132, 557), P(132, 88), thickness: 2.2pt)
  _arrow(P(132, 556), P(925, 556), thickness: 2.2pt)

  // 基准能级（黑色水平虚线）：顶部势垒顶与反应物初始能级
  draw.line(P(132, 151), P(445, 151), stroke: (paint: c-ink, thickness: 1.6pt, dash: (6pt, 5pt)))
  draw.line(P(132, 339), P(850, 339), stroke: (paint: c-ink, thickness: 1.6pt, dash: (6pt, 5pt)))

  // 主反应路径曲线（由左向右：平台—上升—越过能垒—下降—产物平台）
  let path = ((136, 338), (240, 339), (260, 338), (280, 334), (300, 328),
    (320, 319), (340, 306), (360, 289), (380, 268), (400, 232),
    (420, 191), (440, 162), (455, 152), (468, 153), (480, 162),
    (500, 186), (520, 220), (540, 260), (560, 300), (580, 332),
    (600, 364), (620, 390), (640, 412), (660, 430), (680, 443),
    (700, 453), (720, 460), (740, 465), (760, 467), (780, 468),
    (800, 468), (820, 468), (840, 468), (858, 468))
  draw.line(..path.map(((x, y)) => P(x, y)), stroke: (paint: c-curve, thickness: 2.8pt))

  // 催化剂降低后的能垒（浅蓝虚线）
  let low = ((382, 282), (400, 264), (420, 250), (440, 241), (460, 238),
    (480, 242), (500, 252), (520, 266), (540, 284), (560, 304))
  draw.line(..low.map(((x, y)) => P(x, y)),
    stroke: (paint: c-curve-dash, thickness: 2.2pt, dash: (9pt, 7pt)))

  // 活化能 Ea 双向竖箭头（从反应物能级到势垒顶部）
  draw.line(P(224, 151), P(224, 339), stroke: 1.6pt + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: 0.9),
           end: (symbol: "stealth", fill: c-ink, scale: 0.9)))
  draw.content(P(268, 260), text(size: 17pt)[$E_"a"$], anchor: "center")

  // 反应自由能 ΔG（从初始能级到产物能级）
  draw.line(P(803, 339), P(803, 468), stroke: 1.6pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 0.9)))
  draw.content(P(850, 381), text(size: 17pt)[$Delta G$], anchor: "center")

  // 轴文字
  draw.content(P(214, 55), text(size: 17pt)[势能], anchor: "center")
  draw.content(P(650, 517), text(size: 17pt)[反应坐标], anchor: "center")
})
