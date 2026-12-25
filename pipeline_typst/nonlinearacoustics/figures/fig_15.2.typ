// =====================================================================
// 图 15.2 —— 非线性强度与线性强度之比随 σ 的变化（双对数）
// 原图：figures/fig_15.2.png（533×524 px）
//   纵轴 Nonlinear Intensity/Linear Intensity（0.01–10），
//   横轴 σ（0.1–10）；σ≤1 时比为 1，之后按幂律衰减
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 533
#let H = 524
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 框：log σ∈[-1,1] → px 105..505；log ratio∈[-2,1] → px 460..25
#let X(s) = 105 + (505 - 105) * (calc.log(s, base: 10) + 1) / 2
#let Y(r) = 460 - (460 - 25) * (calc.log(r, base: 10) + 2) / 3

// 比值函数：σ<1 恒为 1；σ>1 按 σ^-1.15 衰减（在 σ=10 处约 0.06）
#let ratio(s) = if s <= 1 { 1 } else { 1 / calc.pow(s, 1.15) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（左、下）
  draw.line(P(105, 25), P(105, 460), stroke: 1.4pt)
  draw.line(P(105, 460), P(510, 460), stroke: 1.4pt)
  // 外框上右细线
  draw.line(P(105, 25), P(505, 25), stroke: 0.8pt)
  draw.line(P(505, 25), P(505, 460), stroke: 0.8pt)

  // 纵轴刻度 0.01, 0.1, 1, 10
  for (lab, r) in (("0.01", 0.01), ("0.1", 0.1), ("1", 1), ("10", 10)) {
    draw.line(P(105, Y(r)), P(93, Y(r)), stroke: 1.2pt)
    draw.content(P(86, Y(r)), text(size: 11pt)[#lab], anchor: "east")
  }
  // 对数副刻度
  for d in range(-2, 1) {
    for m in range(2, 10) {
      let v = calc.pow(10, d) * m
      draw.line(P(105, Y(v)), P(99, Y(v)), stroke: 0.8pt)
    }
  }
  draw.content(P(30, 240), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[Nonlinear Intensity/Linear Intensity]), anchor: "center")
  // 横轴刻度 0.1, 1, 10
  for (lab, s) in (("0.1", 0.1), ("1", 1), ("10", 10)) {
    draw.line(P(X(s), 460), P(X(s), 448), stroke: 1.2pt)
    draw.content(P(X(s), 484), text(size: 11pt)[#lab], anchor: "center")
  }
  for d in range(-1, 1) {
    for m in range(2, 10) {
      let v = calc.pow(10, d) * m
      draw.line(P(X(v), 460), P(X(v), 454), stroke: 0.8pt)
    }
  }
  draw.content(P(305, 510), text(size: 12pt, style: "italic")[σ], anchor: "center")

  // 曲线：0.1–1 为 1；1–10 幂律下降
  let pts = ()
  for i in range(0, 101) {
    let s = 0.1 + 0.9 * i / 100
    pts.push((X(s), Y(1)))
  }
  for i in range(0, 201) {
    let s = 1 + 9 * i / 200
    pts.push((X(s), Y(ratio(s))))
  }
  pl(pts, stroke: 1.9pt)
})
