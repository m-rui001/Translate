// 图 15.12：两个振幅包络不同的正弦波列（左：指数衰减；右：先增后减的高斯波包）
#set page(width: 14cm, height: 4.15cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 332
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左面板：x 0..2，y -1..1，指数衰减振荡 =====
  draw.line(P(42, 160), P(520, 160), stroke: 1.8pt + ink)
  draw.line(P(42, 285), P(42, 22), stroke: 1.8pt + ink)
  for (v, y) in ((1, 32), (0.5, 92), (0, 160), (-0.5, 224), (-1, 285)) {
    draw.line(P(36, y), P(46, y), stroke: 1.4pt + ink)
    draw.content(P(28, y), anchor: "east", text(size: 12pt, fill: ink)[#v])
  }
  for k in range(1, 5) {
    let x = 42 + k * 0.5 / 2 * 466
    draw.line(P(x, 160), P(x, 168), stroke: 1.2pt + ink)
    draw.content(P(x, 186), anchor: "center", text(size: 12pt, fill: ink)[#(k * 0.5)])
  }
  let left = range(0, 801).map(i => {
    let x = i / 400
    let yv = calc.exp(-0.65 * x) * calc.cos(2 * calc.pi * 4 * (x - 0.02))
    P(42 + x / 2 * 466, 160 - 118 * yv)
  })
  draw.line(..left, stroke: 1.6pt + ink)

  // ===== 右面板：x 0..2，y -0.3..0.3，高斯包络振荡 =====
  draw.line(P(552, 160), P(1075, 160), stroke: 1.8pt + ink)
  draw.line(P(552, 292), P(552, 18), stroke: 1.8pt + ink)
  for k in range(-3, 4) {
    let v = k * 0.1
    let y = 160 - v / 0.3 * 124
    draw.line(P(546, y), P(557, y), stroke: 1.4pt + ink)
    let lab = if k == 0 { "0" } else if k > 0 { str(calc.round(v, digits: 1)) } else { "−" + str(calc.abs(calc.round(v, digits: 1))) }
    draw.content(P(538, y), anchor: "east", text(size: 12pt, fill: ink)[#lab])
  }
  for k in range(1, 5) {
    let x = 552 + k * 0.5 / 2 * 440
    draw.line(P(x, 160), P(x, 168), stroke: 1.2pt + ink)
    draw.content(P(x, 186), anchor: "center", text(size: 12pt, fill: ink)[#(k * 0.5)])
  }
  let right = range(0, 881).map(i => {
    let x = i / 440
    let env = 0.28 * calc.exp(-calc.pow((x - 0.32) / 0.85, 2))
    let yv = env * calc.cos(2 * calc.pi * 11 * (x - 0.02))
    P(552 + x / 2 * 440, 160 - yv / 0.3 * 124)
  })
  draw.line(..right, stroke: 1.4pt + ink)
})
