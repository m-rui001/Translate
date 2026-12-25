// =====================================================================
// 图 15.3 —— 非线性衰减因子 α₁F 随 σ 的变化（双对数）
// 原图：figures/fig_15.3.png（576×410 px）
//   纵轴 α₁F（0.01–1.0），横轴 σ（0.1–100）；σ<1 为 0.01 基底，σ≥1 迅速升至 1
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 576
#let H = 410
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 框：log σ∈[-1,2] → px 110..550；log(α₁F)∈[-2,0] → px 360..25
#let X(s) = 110 + (550 - 110) * (calc.log(s, base: 10) + 1) / 3
#let Y(v) = 360 - (360 - 25) * (calc.log(v, base: 10) + 2) / 2
#let f(s) = if s < 1 { 0.01 } else { calc.max(1 - calc.exp(-2.2 * calc.pow(s - 1, 0.55)), 0.01) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(110, 25), P(110, 360), stroke: 1.4pt)
  draw.line(P(110, 360), P(555, 360), stroke: 1.4pt)
  draw.line(P(110, 25), P(550, 25), stroke: 0.8pt)
  draw.line(P(550, 25), P(550, 360), stroke: 0.8pt)

  // 纵轴刻度
  for (lab, v) in (("1.0", 1), ("5", 0.5), ("2", 0.2), ("0.1", 0.1), ("5", 0.05), ("2", 0.02), ("0.01", 0.01)) {
    draw.line(P(110, Y(v)), P(98, Y(v)), stroke: 1.2pt)
    draw.content(P(90, Y(v)), text(size: 10.5pt)[#lab], anchor: "east")
  }
  draw.content(P(34, 190), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[α#sub[1]F]), anchor: "center")
  // 横轴刻度
  for (lab, s) in (("0.1", 0.1), ("1.0", 1), ("10", 10), ("100", 100)) {
    draw.line(P(X(s), 360), P(X(s), 347), stroke: 1.2pt)
    draw.content(P(X(s), 386), text(size: 10.5pt)[#lab], anchor: "center")
  }
  for (lab, s) in (("2", 0.2), ("5", 0.5), ("2", 2), ("5", 5), ("2", 20), ("5", 50)) {
    draw.line(P(X(s), 360), P(X(s), 353), stroke: 0.8pt)
    if s < 1 { draw.content(P(X(s), 386), text(size: 10pt)[#lab], anchor: "center") }
    if s > 1 and s < 10 { draw.content(P(X(s), 386), text(size: 10pt)[#lab], anchor: "center") }
    if s > 10 { draw.content(P(X(s), 386), text(size: 10pt)[#lab], anchor: "center") }
  }
  draw.content(P(330, 407), text(size: 12pt, style: "italic")[σ], anchor: "center")

  // 曲线
  let pts = ()
  for i in range(0, 81) {
    let s = 0.1 * calc.pow(10, i / 80)
    pts.push((X(s), Y(f(s))))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.9pt)
})
