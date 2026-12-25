// =====================================================================
// 图 9.16 —— 惰性气体混合物的 Prandtl 数随氦摩尔分数的变化（实线/虚线）
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_16.png（796×668 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 668
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(15)
#let gl = luma(190)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 标题
  draw.content(P(430, 36), text(size: 11pt)[惰性气体混合物的普朗特数], anchor: "center")

  let x0 = 80
  let x1 = 730
  let yt = 92
  let yb = 600
  let X(t) = x0 + t * (x1 - x0)         // t ∈ 0..1（摩尔分数）
  let Y(v) = yb - v / 0.7 * (yb - yt)   // v ∈ 0..0.7

  // 网格水平线
  for v in (0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7) {
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: 0.5pt + gl)
  }
  // 坐标轴
  draw.line(P(x0, yt - 4), P(x0, yb + 4), stroke: 0.8pt + ink)
  draw.line(P(x0, yb), P(x1 + 4, yb), stroke: 0.8pt + ink)
  // y 标签
  for i in range(0, 8) {
    let v = i * 0.1
    draw.line(P(x0, Y(v)), P(x0 - 6, Y(v)), stroke: 0.8pt + ink)
    draw.content(P(x0 - 12, Y(v)), text(size: 8.5pt)[#(calc.round(v * 10) / 10)], anchor: "east")
  }
  // x 标签 0%..100%
  for i in range(0, 6) {
    let t = i * 0.2
    draw.line(P(X(t), yb), P(X(t), yb + 8), stroke: 0.8pt + ink)
    draw.content(P(X(t), yb + 28), text(size: 8.5pt)[#(i * 20)%], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 648), text(size: 10pt)[氦的摩尔分数], anchor: "center")
  draw.content(P(30, 340), text(size: 10pt, rotate(-90deg)[普朗特数]), anchor: "center")

  // 曲线（实线较低，虚线较高）
  let fs(t) = {
    if t <= 0.7 { 0.20 + 0.47 * calc.pow((0.7 - t) / 0.7, 1.65) } else { 0.20 + 0.47 * calc.pow((t - 0.7) / 0.30, 2.4) }
  }
  let fd(t) = {
    if t <= 0.7 { 0.37 + 0.30 * calc.pow((0.7 - t) / 0.7, 1.15) } else { 0.37 + 0.30 * calc.pow((t - 0.7) / 0.30, 2.2) }
  }
  let M = 260
  let ps = ()
  let pd = ()
  for i in range(0, M + 1) {
    let t = i / M
    ps.push(P(X(t), Y(fs(t))))
    pd.push(P(X(t), Y(fd(t))))
  }
  draw.line(..ps, stroke: 1.7pt + ink)
  draw.line(..pd, stroke: (paint: ink, thickness: 1.7pt, dash: (7pt, 4.5pt)))
})
