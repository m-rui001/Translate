// 图 6.6：电流密度分布 j(z)/j_0 与气含率 ε(z) 随无量纲距离 z/z_c 的变化
// 深蓝：l_eff/l = 10；浅蓝：l_eff/l = 1；灰色：l_eff/l = 0；实线为 j(z)/j_0，虚线为 ε(z)。原图 1298 × 654 px
#set page(width: 14cm, height: 14 * 654 / 1298 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 16pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1298
#let H = 654
#let CW = 14
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-dark = rgb("#41709c")
#let c-light = rgb("#b3c6e6")
#let c-gray = rgb("#bfbfbf")

// 坐标映射：x=z/z_c ∈ [0,10]；y ∈ [0,1]
#let X(xv) = 120 + 99.8 * xv
#let Y(yv) = 575 - 515 * yv

// Catmull-Rom 平滑曲线
#let smooth(list, stroke) = {
  let n = list.len()
  if n < 2 { return }
  for i in range(n - 1) {
    let p0 = list.at(calc.max(0, i - 1))
    let p1 = list.at(i)
    let p2 = list.at(i + 1)
    let p3 = list.at(calc.min(n - 1, i + 2))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    draw.bezier(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
      P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: stroke)
  }
}

// 将数据点列转换为像素坐标
#let data(pts-v) = pts-v.map(((xv, yv)) => (X(xv), Y(yv)))

// 实心箭头
#let _arrow(a, b, thickness: 2.2pt, scale: 1.3) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(120, 60), P(120, 575), stroke: 2.2pt + c-ink)
  draw.line(P(120, 575), P(1118, 575), stroke: 2.2pt + c-ink)
  // x 轴刻度与数字
  for k in range(0, 11) {
    let x = X(k)
    let len = if calc.rem(k, 2) == 0 { 14 } else { 7 }
    draw.line(P(x, 575), P(x, 575 + len), stroke: 1.6pt + c-ink)
  }
  for k in (0, 2, 4, 6, 8, 10) {
    draw.content(P(X(k), 622), text(size: 16pt)[#k], anchor: "center")
  }
  // y 轴刻度与数字
  for k in range(0, 11) {
    let y = Y(k / 10)
    let len = if calc.rem(k, 5) == 0 { 14 } else { 7 }
    draw.line(P(120, y), P(120 - len, y), stroke: 1.6pt + c-ink)
  }
  draw.content(P(80, 575), text(size: 16pt)[0], anchor: "east")
  draw.content(P(80, 318), text(size: 16pt)[0.5], anchor: "east")
  draw.content(P(80, 60), text(size: 16pt)[1], anchor: "east")

  // ---- 电流密度 j(z)/j_0（实线，自 1 下降）----
  // l_eff/l = 10（深蓝）
  smooth(data(((0, 1), (0.5, 0.93), (1, 0.87), (2, 0.79), (3, 0.73), (4, 0.68),
    (6, 0.61), (8, 0.56), (10, 0.52))), 3.0pt + c-dark)
  // l_eff/l = 1（浅蓝）
  smooth(data(((0, 1), (0.4, 0.80), (1, 0.62), (2, 0.48), (3, 0.41), (4, 0.36),
    (6, 0.31), (8, 0.28), (10, 0.265))), 3.0pt + c-light)
  // l_eff/l = 0（灰色）
  smooth(data(((0, 1), (0.4, 0.75), (1, 0.55), (2, 0.41), (3, 0.34), (4, 0.29),
    (6, 0.23), (8, 0.195), (10, 0.17))), 3.0pt + c-gray)

  // ---- 气含率 ε(z)（虚线，自 0 上升）----
  // l_eff/l = 10（深蓝虚线）
  smooth(data(((0, 0), (0.5, 0.38), (1, 0.55), (2, 0.70), (3, 0.77), (4, 0.82),
    (6, 0.86), (8, 0.885), (10, 0.90))), (paint: c-dark, thickness: 3.0pt, dash: (9pt, 6pt)))
  // l_eff/l = 1（浅蓝虚线）
  smooth(data(((0, 0), (0.5, 0.30), (1, 0.44), (2, 0.60), (3, 0.68), (4, 0.74),
    (6, 0.80), (8, 0.84), (10, 0.86))), (paint: c-light, thickness: 3.0pt, dash: (9pt, 6pt)))
  // l_eff/l = 0（灰色虚线）
  smooth(data(((0, 0), (0.5, 0.24), (1, 0.35), (2, 0.52), (3, 0.60), (4, 0.67),
    (6, 0.75), (8, 0.78), (10, 0.80))), (paint: c-gray, thickness: 3.0pt, dash: (9pt, 6pt)))

  // ---- 标签 ----
  draw.content(P(196, 172), text(size: 17pt)[$frac(j(z), j_0)$], anchor: "center")
  draw.content(P(212, 438), text(size: 17pt)[$epsilon(z)$], anchor: "center")
  draw.content(P(680, 118), text(size: 17pt)[$l_"eff" \/ l = 10$], anchor: "center")
  draw.content(P(845, 148), text(size: 16pt)[1], anchor: "center")
  draw.content(P(890, 225), text(size: 16pt)[0], anchor: "center")
  draw.content(P(950, 322), text(size: 16pt)[10], anchor: "center")
  draw.content(P(965, 402), text(size: 16pt)[1], anchor: "center")
  draw.content(P(970, 492), text(size: 16pt)[0], anchor: "center")
  draw.content(P(1205, 495), text(size: 17pt)[$z \/ z_c$], anchor: "center")
})
