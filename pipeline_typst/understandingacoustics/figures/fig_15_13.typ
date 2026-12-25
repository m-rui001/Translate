// 图 15.13：振幅逐渐增长的振荡波形（包络趋于饱和 0.5）
#set page(width: 14cm, height: 8.15cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 529
#let H = 308
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// x：0 @ 70 → 2 @ 494；y：0 @ 155，每单位 275 px
#let fx(x) = 70 + x * 212
#let fy(y) = 155 - y * 275

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(70, 155), P(525, 155), stroke: 1.6pt + ink)
  draw.line(P(70, 155), P(70, 10), stroke: 1.6pt + ink)
  // y 轴刻度与数字
  for v in (0.4, 0.2, -0.2, -0.4) {
    let y = fy(v)
    draw.line(P(63, y), P(70, y), stroke: 1.2pt + ink)
    draw.content(P(58, y), anchor: "east", text(size: 13pt, fill: ink)[#(if v > 0 { str(v) } else { "−" + str(calc.abs(v)) })])
  }
  // x 轴刻度与数字（0.5、1、1.5、2 标在轴下方）
  for k in range(1, 5) {
    let xv = k * 0.5
    let x = fx(xv)
    draw.line(P(x, 155), P(x, 163), stroke: 1.4pt + ink)
    draw.content(P(x, 186), anchor: "center", text(size: 14pt, fill: ink)[#(if k % 2 == 0 { str(k / 2) } else { "0.5" })])
  }
  // 波形：A(x) = 0.5 (1 - exp(-x/0.55))，峰值位于 x = 0.108 + 0.36k
  let pts = range(0, 405).map(i => {
    let x = i / 200
    let a = 0.5 * (1 - calc.exp(-x / 0.55))
    let yv = a * calc.cos(2 * calc.pi * (x - 0.108) / 0.36)
    P(fx(x), fy(yv))
  })
  draw.line(..pts, stroke: 1.8pt + ink)
})
