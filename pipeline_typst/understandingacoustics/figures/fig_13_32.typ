// 图 13.32：高斯型包络调制的高频振荡波包（绿色为波形，红色为包络线）
#set page(width: 14cm, height: 12.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 477
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let green = rgb("#7fa63a")
#let red = rgb("#8b1a2b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 包络振幅：225 * exp(-(|dx|/165)^2.5)
  let amp(x) = 225 * calc.exp(-calc.pow(calc.abs(x - 265) / 165, 2.5))
  // 上包络（红线）
  let env-pts = range(0, 535).map(i => {
    let x = 5 + i
    P(x, 245 - amp(x))
  })
  draw.line(..env-pts, stroke: 2pt + red)
  // 高频振荡波形（绿线，周期约 20 px）
  let wave = range(0, 5350).map(i => {
    let x = 5 + i * 0.1
    P(x, 245 - amp(x) * calc.sin(2 * calc.pi * x / 20))
  })
  draw.line(..wave, stroke: 1.6pt + green)
})
