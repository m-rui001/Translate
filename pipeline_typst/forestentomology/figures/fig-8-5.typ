// 图 8.5 树木胸径与叶食性类型食农指数的关系（散点 + 虚线回归线）
// 原图 904×775 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 904
#let PH = 775
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 观测点：（胸径 cm, 食农指数）
#let pts = (
  (17.5, 1.63), (19.5, 1.52), (18.5, 1.74), (21, 1.85), (22.5, 1.72),
  (22.5, 1.88), (22.5, 1.78), (23.5, 1.47), (23.5, 2.04), (24, 1.88),
  (24.5, 1.65), (26.5, 1.80), (27.5, 1.81), (33, 1.63), (36, 1.81),
  (37.5, 1.80), (38.5, 1.66), (39.5, 1.38), (40.5, 1.82), (46, 1.78),
  (46, 1.76), (45.5, 1.84), (51.5, 1.99), (55.5, 1.80), (55.5, 1.66),
  (56.5, 1.86), (56.5, 1.93), (56.5, 1.94), (57, 2.03), (58, 2.21),
  (61, 2.20), (63, 2.01), (63.5, 2.00), (64, 1.90), (67, 1.98),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 128
  let x1 = 880
  let y0 = 8
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + rgb("#222222"))

  let xOf(v) = x0 + (x1 - x0) * (v - 15) / 53
  let yOf(v) = y1 - (y1 - y0) * (v - 1.35) / 0.9

  // x 刻度 20..60
  for v in (20, 30, 40, 50, 60) {
    let x = xOf(v)
    draw.line(P(x, y1), P(x, y1 + 10), stroke: 1.4pt)
    draw.content(P(x, y1 + 20), anchor: "north", text(size: 23pt)[#v])
  }
  // y 刻度 1.4..2.2
  for (v, lab) in ((1.4, "1.4"), (1.6, "1.6"), (1.8, "1.8"), (2.0, "2.0"), (2.2, "2.2")) {
    let y = yOf(v)
    draw.line(P(x0, y), P(x0 - 10, y), stroke: 1.4pt)
    draw.content(P(x0 - 20, y), anchor: "center",
      text(size: 23pt)[#rotate(-90deg, reflow: true)[#lab]])
  }

  // 虚线回归线：自 (15, 1.67) 到 (66, 1.93)
  draw.line(P(xOf(15), yOf(1.67)), P(xOf(66), yOf(1.93)),
    stroke: (paint: rgb("#444444"), thickness: 2pt, dash: "dashed"))

  // 散点（空心圆）
  for (x, y) in pts {
    draw.circle(P(xOf(x), yOf(y)), radius: 11 * u, fill: white, stroke: 1.8pt + rgb("#333333"))
  }

  // 轴标题
  draw.content(P(520, 745), anchor: "center", text(size: 27pt)[树木胸径（cm）])
  draw.content(P(50, 300), anchor: "center",
    text(size: 8pt)[叶食性类型 \ 食农指数])
})
