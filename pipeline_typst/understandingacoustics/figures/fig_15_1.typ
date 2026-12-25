// 图 15.1：五个不同传播距离处的波包（色散导致波形随距离展宽与变形）
#set page(width: 14cm, height: 2.35cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 188
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 五个波包：(中心, 振幅, 周期, 宽度)
  let packets = ((40, 86, 13, 28), (300, 104, 38, 42), (525, 100, 22, 34), (810, 118, 36, 40), (1045, 114, 17, 30))
  for (c, a, per, sig) in packets {
    let pts = range(0, 401).map(i => {
      let x = c - 80 + i * 0.4
      let w = a * calc.exp(-calc.pow((x - c) / sig, 2))
      P(x, 78 - w * calc.sin(2 * calc.pi * (x - c) / per))
    })
    draw.line(..pts, stroke: 1.3pt + ink)
  }
})
