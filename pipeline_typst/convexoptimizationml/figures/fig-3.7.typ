// 图 3.7 逻辑函数 σ(z) = 1/(1+e^{-z})
#set page(width: 12.6cm, height: 4.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 805
#let Hpx = 302
#let u = 12.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cCurve = rgb("#2f3b90")

  // 坐标轴
  arr(0, 215, 765, 215, color: ink, thick: 1.3pt, scale: 0.28)
  arr(360, 296, 360, 5, color: ink, thick: 1.3pt, scale: 0.28)
  lbl(788, 220, [$z$], size: 18pt)

  // 逻辑函数曲线
  let pts = ()
  for i in range(0, 121) {
    let x = i * 5.5
    let z = (x - 360) / 36
    let y = 215 - 150 / (1 + calc.exp(-z))
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: cCurve, thickness: 1.8pt))

  // 公式标注
  lbl(260, 34, [$frac(1, 1 + e^(-z))$], size: 21pt)
})
