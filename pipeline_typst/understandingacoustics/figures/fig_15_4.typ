// 图 15.4：(a) 激波状实线波形与正弦波包络（虚线）；(b) 变形后的实线与正弦参考（虚线）
#set page(width: 14cm, height: 4.98cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 384
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 面板 (a) =====
  draw.rect(P(8, 6), P(324, 300), stroke: 1.4pt + ink)
  draw.content(P(30, 30), anchor: "center", text(size: 17pt, fill: ink)[(a)])
  // 实线：周期 150，陡升缓降（指数衰减）
  let solid = range(0, 1600).map(i => {
    let x = 8 + i * 0.2
    let p = calc.rem(x - 66 + 10000, 150)
    let y = 290 - 255 * calc.exp(-p / 55)
    P(x, y)
  })
  draw.line(..solid, stroke: 2pt + ink)
  // 竖直跳变段
  for x0 in (66, 216) {
    draw.line(P(x0, 290), P(x0, 35), stroke: 2pt + ink)
  }
  // 虚线正弦
  let dotted = range(0, 160).map(i => {
    let x = 8 + i * 2
    P(x, 142 - 132 * calc.cos(2 * calc.pi * (x - 125) / 150))
  })
  draw.line(..dotted, stroke: (paint: ink, thickness: 1.5pt, dash: (3pt, 3pt)))

  // ===== 面板 (b) =====
  draw.rect(P(352, 6), P(870, 282), stroke: 1.4pt + ink)
  draw.content(P(385, 28), anchor: "west", text(size: 17pt, fill: ink)[(b)])
  // 纵轴刻度（1, 0.5, 0, -0.5, -1）
  for (val, y) in ((1, 34), (0.5, 86), (0, 134), (-0.5, 186), (-1, 238)) {
    draw.line(P(352, y), P(362, y), stroke: 1.2pt + ink)
    draw.content(P(344, y), anchor: "east", text(size: 11pt, fill: ink)[#val])
  }
  // 实线：平台低值 -0.58，快升到 +0.58，缓慢下降然后陡降
  let wave = range(0, 2600).map(i => {
    let x = 352 + i * 0.2
    let p = calc.rem(x - 435 + 10000, 140)
    // 相对峰值位置 p=0：平台段为 p∈[70,105] 的对称描述
    let yv = if p < 20 {
      -0.58 + 1.16 * (0.5 - 0.5 * calc.cos(calc.pi * p / 20))
    } else if p < 45 {
      0.58 - 0.20 * (p - 20) / 25
    } else if p < 70 {
      0.38 - 0.96 * (0.5 - 0.5 * calc.cos(calc.pi * (p - 45) / 25))
    } else {
      -0.58
    }
    P(x, 134 - yv * 104)
  })
  draw.line(..wave, stroke: 2pt + ink)
  // 虚线正弦：周期 140，峰值 +1
  let dotb = range(0, 260).map(i => {
    let x = 352 + i * 2
    P(x, 134 - 104 * calc.cos(2 * calc.pi * (x - 450) / 140))
  })
  draw.line(..dotb, stroke: (paint: ink, thickness: 1.5pt, dash: (3pt, 3pt)))
})
