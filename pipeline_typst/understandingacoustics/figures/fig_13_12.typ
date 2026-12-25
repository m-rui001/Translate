// 图 13.12 矩形房间内允许的声学模态数随最高频率的变化（菱形数据点与曲线）
#set page(width: 12.2cm, height: 5.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 333
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 10..60 kHz（左 85，右 690）；y 0..50（底 275，顶 35）
#let gx(v) = 85 + 605 * (v - 10) / 50
#let gy(v) = 275 - 240 * v / 50

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网格
  for k in range(1, 5) {
    draw.line(P(gx(10 + k * 10), 35), P(gx(10 + k * 10), 275), stroke: 0.5pt + luma(180))
  }
  for k in range(1, 5) {
    draw.line(P(85, gy(k * 10)), P(690, gy(k * 10)), stroke: 0.5pt + luma(180))
  }
  // 坐标轴
  draw.line(P(85, 35), P(85, 275), stroke: 1.2pt + ink)
  draw.line(P(85, 275), P(690, 275), stroke: 1.2pt + ink)
  for k in range(6) {
    let v = 10 + k * 10
    draw.line(P(gx(v), 275), P(gx(v), 267), stroke: 1pt + ink)
    draw.content(P(gx(v), 296), anchor: "center", text(size: 9.5pt)[#v])
  }
  for k in range(6) {
    draw.line(P(77, gy(k * 10)), P(85, gy(k * 10)), stroke: 1pt + ink)
    draw.content(P(70, gy(k * 10)), anchor: "east", text(size: 9.5pt)[#(k * 10)])
  }
  draw.content(P(400, 322), anchor: "center", text(size: 10.5pt)[频率（kHz）])
  draw.content(P(26, 160), anchor: "center", rotate(-90deg, reflow: true, text(size: 10.5pt)[允许模态数]))
  // 数据点与折线
  let data = ((10, 1), (20, 5), (30, 13), (40, 24), (50, 41))
  let pts = data.map(((x, y)) => P(gx(x), gy(y)))
  draw.line(..pts, stroke: 1.3pt + ink, smooth: true)
  for (x, y) in data {
    let cx = gx(x)
    let cy = gy(y)
    draw.line(..(P(cx, cy - 8), P(cx + 8, cy), P(cx, cy + 8), P(cx - 8, cy)), close: true, fill: white, stroke: 1.4pt + ink)
  }
})
