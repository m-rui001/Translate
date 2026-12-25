// =====================================================================
// 图 10.9  三种定位方案的累计误差曲线（Combined / UWB Fp. / UWB ToF）
// 原图：fig_10_9.png（551×368 px）。曲线按原图走势近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 551
#let H = 368
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(551, 368), fill: white, stroke: none)
  // 绘图区 x 22..500，y 12..318
  let X(x) = 22 + x / 100 * 478
  let Y(y) = 318 - y * 306
  for t in (0, 20, 40, 60, 80, 100) {
    draw.line(P(X(t), 12), P(X(t), 318), stroke: 0.6pt + luma(175))
    draw.content(P(X(t), 338), text(size: 10pt)[#t], anchor: "center")
  }
  for v in (0, 0.25, 0.5, 0.75, 1.0) {
    draw.line(P(22, Y(v)), P(500, Y(v)), stroke: 0.6pt + luma(175))
    draw.content(P(14, Y(v)), text(size: 10pt)[#if v == 0 { "0.0" } else { str(v) }], anchor: "east")
  }
  // 曲线：组合（蓝）、UWB Fp.（橙）、UWB ToF（绿）
  let cur(fn, col) = {
    let pts = ()
    for i in range(0, 101) {
      let x = i
      pts.push(P(X(x), Y(fn(x))))
    }
    draw.line(..pts, stroke: 2.2pt + col)
  }
  cur(x => calc.min(0.96, 0.93 * (1 - calc.exp(-(x / 13) * 1.5))), rgb("#1f6fb5"))
  cur(x => calc.min(0.56, 0.58 * (1 - calc.exp(-(x / 12) * 1.2))), rgb("#e87b1a"))
  cur(x => calc.min(0.78, 0.80 * (1 - calc.exp(-(x / 16) * 1.1))), rgb("#1a9a3a"))
  // 图例
  draw.rect(P(290, 226), P(496, 312), fill: rgb("#ffffffdd"), stroke: 0.7pt + luma(160), radius: 3pt)
  let (ly1, ly2, ly3) = (248, 268, 290)
  draw.line(P(308, ly1), P(352, ly1), stroke: 2.2pt + rgb("#1f6fb5"))
  draw.content(P(366, ly1), text(size: 11pt)[组合], anchor: "west")
  draw.line(P(308, ly2), P(352, ly2), stroke: 2.2pt + rgb("#e87b1a"))
  draw.content(P(366, ly2), text(size: 11pt)[UWB 指纹], anchor: "west")
  draw.line(P(308, ly3), P(352, ly3), stroke: 2.2pt + rgb("#1a9a3a"))
  draw.content(P(366, ly3), text(size: 11pt)[UWB 飞行时间], anchor: "west")
})
