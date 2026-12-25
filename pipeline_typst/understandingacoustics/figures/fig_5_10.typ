// =====================================================================
// 图 5.10 —— 归一化位移波形的两个分布函数示意（实线：二次曲线；虚线：余弦）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_10.png（800×365 px）
// 横轴 0.0～1.0，纵轴 -1～1；图中无纵轴数字，仅刻度。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 800
#let Hp = 365
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let ax = 1.4pt + ink
// 数据坐标 → 像素坐标：x∈[0,1] → 11..790；y∈[-1,1] → 183∓171
#let X(x) = 11 + x * 779
#let Y(y) = 183 - y * 160

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 纵轴与横轴
  draw.line(P(11, 12), P(11, 340), stroke: ax)
  draw.line(P(11, 340), P(790, 340), stroke: ax)

  // 纵轴刻度（仅短线，原图无数字）
  for t in (-1, -0.75, -0.5, -0.25, 0, 0.25, 0.5, 0.75, 1) {
    let yy = Y(t)
    draw.line(P(11, yy), P(22, yy), stroke: 1.1pt + ink)
  }

  // 横轴刻度与数字 0.0～1.0
  for i in range(0, 6) {
    let xv = i / 5
    let xx = X(xv)
    draw.line(P(xx, 340), P(xx, 329), stroke: 1.1pt + ink)
    draw.content(P(xx, 346), anchor: "north", text(size: 10pt)[#str(calc.round(xv * 10) / 10)])
  }

  // ---------- 虚线：余弦型（1 → -1 → 1） ----------
  let cpts = ()
  for i in range(0, 161) {
    let xv = i / 160
    cpts.push(P(X(xv), Y(calc.cos(calc.pi * xv))))
  }
  draw.line(..cpts, stroke: (paint: ink, thickness: 1.9pt, dash: (7pt, 4pt)))

  // ---------- 实线：抛物线型，端点 +1，中点约 -0.45 ----------
  let spts = ()
  for i in range(0, 161) {
    let xv = i / 160
    let yv = 5.8 * (xv - 0.5) * (xv - 0.5) - 0.45
    spts.push(P(X(xv), Y(yv)))
  }
  draw.line(..spts, stroke: 2.1pt + ink)
})
