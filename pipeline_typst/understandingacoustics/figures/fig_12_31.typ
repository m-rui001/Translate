// 图 12.31 sinc 函数 sin(v)/v 曲线
#set page(width: 14cm, height: 9.43cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 877
#let H = 591
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x -25..25（左 112，右 850）；y -0.4..1（底 475，顶 45）
#let gx(v) = 112 + 738 * (v + 25) / 50
#let gy(v) = 475 - 430 * (v + 0.4) / 1.4

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平网格（0, 0.2, 0.4, 0.6, 0.8, 1.0）
  for k in range(6) {
    draw.line(P(112, gy(k * 0.2)), P(850, gy(k * 0.2)), stroke: 0.5pt + luma(170))
  }
  // 坐标轴
  draw.line(P(112, 45), P(112, 475), stroke: 1.3pt + ink)
  draw.line(P(112, 475), P(850, 475), stroke: 1.3pt + ink)
  // x 刻度 -25..25 步长 5
  for k in range(11) {
    let v = -25 + k * 5
    draw.line(P(gx(v), 475), P(gx(v), 467), stroke: 1pt + ink)
    draw.content(P(gx(v), 495), anchor: "center", text(size: 10pt)[#(if v < 0 { "−" + str(-v) } else { str(v) })])
  }
  // y 刻度 -0.4..1 步长 0.2
  for k in range(8) {
    let v = -0.4 + k * 0.2
    draw.line(P(104, gy(v)), P(112, gy(v)), stroke: 1pt + ink)
    draw.content(P(96, gy(v)), anchor: "east", text(size: 10pt)[#v])
  }
  draw.content(P(480, 555), anchor: "center", text(size: 12pt)[$v$])
  draw.content(P(38, 260), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$"sinc"(v) = sin(v) \/ v$]))
  // sinc 曲线
  let pts = ()
  for i in range(1000) {
    let v = -25 + 50 * i / 999
    let y = if calc.abs(v) < 1e-6 { 1 } else { calc.sin(v) / v }
    pts.push(P(gx(v), gy(y)))
  }
  draw.line(..pts, stroke: 1.5pt + ink)
})
