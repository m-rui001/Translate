// 图 13.7　Bias(prediction) / SD(Horvitz-Thompson) 的频数直方图
// 横轴为比值（0–10），纵轴为频数（0–15），共 10 个等宽柱。
#set page(width: 15cm, height: 15cm * 777 / 1126, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1126
#let H = 777
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 155
  let x1 = 1080
  let y0 = 55
  let y1 = 600
  let Y(v) = y1 - v / 15 * (y1 - y0)
  let X(v) = x0 + v / 10 * (x1 - x0)
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.4pt + luma(20))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.4pt + luma(20))
  // 刻度
  for k in range(0, 4) {
    let v = k * 5
    draw.line(P(x0, Y(v)), P(x0 - 10, Y(v)), stroke: 1.4pt + luma(20))
    draw.content(P(x0 - 16, Y(v)), anchor: "east", rotate(-90deg, reflow: true, text(size: 16pt, fill: luma(15))[#v]))
  }
  for k in range(0, 11) {
    draw.line(P(X(k), y1), P(X(k), y1 + 10), stroke: 1.4pt + luma(20))
    if k < 10 { draw.content(P(X(k) + (X(1) - X(0)) / 2, y1 + 34), text(size: 16pt, fill: luma(15))[#k]) }
  }
  draw.content(P(45, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 19pt, fill: luma(10))[Frequency]))
  draw.content(P((x0 + x1) / 2, y1 + 115), text(size: 19pt, fill: luma(10))[Bias(prediction) / SD(Horvitz-Thompson)])

  // 柱高（按原图量取）
  let hs = (15, 13, 10, 13, 8, 12, 6, 6, 4, 7)
  for k in range(10) {
    let bx1 = X(k)
    let bx2 = X(k + 1)
    let h = hs.at(k)
    draw.rect(P(bx1 + 1.5, Y(h)), P(bx2 - 1.5, y1), fill: rgb("#bcbcbc"), stroke: 1.2pt + luma(25))
  }
})
