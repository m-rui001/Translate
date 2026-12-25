// 图 1.1：离子电导率为 κ 的均匀块体中的欧姆定律：i = I/A，V = |Δφ| = I L/(κ A)
// 原图 752 × 613 px；采用像素坐标 (左上原点、y 向下) 经 P(x,y) 换算到 cm
#set page(width: 10cm, height: 10 * 613 / 752 * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 17pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: ("DejaVu Sans", "Noto Sans SC"))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 752
#let H = 613
#let CW = 10
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-slab = rgb("#d9e7f4")
#let c-ink = rgb("#111111")

// 带实心箭头的线段
#let _arrow(a, b, thickness: 1.5pt) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.0)))
}

#context canvas({
  // 固定包围盒的白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 立方体：左侧大面、顶面、右侧面
  let A = P(210, 25)   // 左上前顶点
  let B = P(420, 25)   // 左上后顶点
  let C = P(713, 90)   // 右后上顶点
  let D = P(505, 90)   // 前右棱上顶点
  let E = P(505, 588)  // 前右下顶点
  let F = P(210, 467)  // 左下前顶点
  let G = P(713, 588)  // 右后下顶点
  draw.line(A, D, E, F, close: true, fill: c-slab, stroke: 1.5pt + c-ink)
  draw.line(A, B, C, D, close: true, fill: c-slab, stroke: 1.5pt + c-ink)
  draw.line(D, C, G, E, close: true, fill: c-slab, stroke: 1.5pt + c-ink)

  // 离子电导率 κ 与截面 A
  draw.content(P(363, 150), text(size: 17pt)[$kappa$], anchor: "center")
  draw.content(P(363, 268), text(size: 17pt)[$A$], anchor: "center")

  // 电流密度 i = I/A
  draw.content(P(94, 272), text(size: 17pt)[$i = frac(I, A)$], anchor: "center")
  _arrow(P(188, 265), P(325, 265))

  // 电压 V = |Δφ|（双向尺寸箭头）
  draw.line(P(510, 117), P(709, 117), stroke: 1.5pt + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: 1.0),
           end: (symbol: "stealth", fill: c-ink, scale: 1.0)))
  draw.content(P(605, 172), text(size: 17pt)[$V = |Delta phi|$], anchor: "center")

  // 长度坐标 x，从 0 到 L
  draw.content(P(526, 466), text(size: 17pt)[$0$], anchor: "center")
  draw.content(P(677, 467), text(size: 17pt)[$L$], anchor: "center")
  _arrow(P(505, 517), P(709, 517))
  draw.content(P(601, 545), text(size: 17pt)[$x$], anchor: "center")
})
