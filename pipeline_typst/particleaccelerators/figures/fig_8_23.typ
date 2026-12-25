// 图 8.23  扇形磁铁中垂直极化分量 S_y 随 (α/π)^(1/2)θ 的振荡衰减
// 原图 1063×753 px，单面板曲线图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.92cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt)
#let W = 1063
#let H = 753
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：左 105，右 850，上 22，下 650
  let x0 = 105
  let x1 = 850
  let y0 = 22
  let y1 = 650
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt, fill: none)
  let xm(v) = x0 + (v + 4) / 8.6 * (x1 - x0)
  let ym(v) = y1 - (v - 0.984) / 0.008 * (y1 - y0)
  for i in range(-4, 5) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.9pt)
    draw.content(P(xm(i), y1 + 26), anchor: "center", text(size: 11pt)[$#i$])
  }
  for (v, lab) in ((0.984, "0.984"), (0.986, "0.986"), (0.988, "0.988"), (0.99, "0.99"), (0.992, "0.992")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.9pt)
    draw.content(P(x0 - 14, ym(v)), anchor: "east", text(size: 11pt)[#lab])
  }
  // 曲线：左平台 0.992，在 x=0 附近下降，之后作阻尼振荡
  let pts = range(0, 600).map(i => {
    let xv = -4 + i / 599 * 8.5
    let env = 0.5 * (1 + calc.tanh(xv * 1.3))
    let base = 0.9905 + 0.0016 * (1 - env)
    let osc = 0.0028 * env * calc.cos(2.4 * xv) * calc.exp(-0.28 * xv) * (1 + 0.35 * calc.sin(1.7 * xv))
    P(xm(xv), ym(base + osc))
  })
  draw.line(..pts, stroke: (paint: blk, thickness: 1.8pt))
  draw.content(P((x0 + x1) / 2, y1 + 62), anchor: "center", text(size: 13pt)[$sqrt(alpha slash pi) theta$])
  draw.content(P(40, (y0 + y1) / 2), anchor: "center", rotate(-90deg, reflow: true, text(size: 13pt)[$S_y$]))
})
