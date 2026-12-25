// =====================================================================
// 图 9.8 —— 热波幅值曲线：(a) 实线衰减，(b) 虚线负向过冲后趋零
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_8.png（624×706 px）
// 原图未标轴文字，仅保留刻度与 (a)/(b) 标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 624
#let Hp = 706
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)
#let x0 = 88
#let x1 = 610
#let yt = 34
#let yb = 660
#let X(v) = x0 + v / 5.0 * (x1 - x0)
#let Y(v) = yb - (v + 0.15) / 1.25 * (yb - yt)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, yt), P(x0, Y(-0.12)), stroke: 0.8pt + ink)
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: 0.8pt + ink)
  // x 刻度 0..5
  for i in range(0, 6) {
    draw.line(P(X(i), Y(0)), P(X(i), Y(0) + 5), stroke: 0.6pt + ink)
    draw.content(P(X(i), Y(0) + 22), text(size: 12pt)[#i], anchor: "center")
  }
  // y 刻度 0, .2, .4, .6, .8, 1.0
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, Y(v)), P(x0 + 5, Y(v)), stroke: 0.6pt + ink)
    let lab = if v == 0 { "0.0" } else if v == 0.2 { "0.2" } else if v == 0.4 { "0.4" } else if v == 0.6 { "0.6" } else if v == 0.8 { "0.8" } else { "1.0" }
    draw.content(P(x0 - 8, Y(v)), text(size: 12pt)[#lab], anchor: "east")
  }

  // (a) 实线
  let fa(x) = 1.05 * (1 - calc.exp(-2.0 * x)) * (1 - 0.03 * x)
  // (b) 虚线
  let fb(x) = -3.28 * x * x * calc.exp(-2.35 * x) + 0.03 * calc.exp(-calc.pow((x - 3.9) / 0.9, 2))
  let M = 280
  for i in range(0, M) {
    let a = 5.0 * i / M
    let b = 5.0 * (i + 1) / M
    draw.line(P(X(a), Y(fa(a))), P(X(b), Y(fa(b))), stroke: 1.5pt + ink)
    draw.line(P(X(a), Y(fb(a))), P(X(b), Y(fb(b))), stroke: (paint: ink, thickness: 1.5pt, dash: (6pt, 4pt)))
  }
  // 曲线标注
  draw.content(P(X(0.62), Y(0.83)), text(size: 13pt)[(a)], anchor: "center")
  draw.content(P(X(2.7), Y(-0.07)), text(size: 13pt)[(b)], anchor: "center")
})
