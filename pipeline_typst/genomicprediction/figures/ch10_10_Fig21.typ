// 图 10.21：三输入、两隐层神经元、单输出的简单人工神经网络
#import "../fig_common.typ": *
#let W = 1381
#let H = 801
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let xs = (290, 590, 890)
  let y0 = 430
  let dy = 180
  let hx = 720
  let hy = (300, 560)
  let ox = 1130
  let oy = 430
  // 输入节点
  for (k, x) in xs.enumerate() {
    let y = 160 + k * 270
    draw.line(P(150, y), P(x - 30, y), stroke: (paint: black, thickness: 1.4pt))
    poly(P, ((x - 44, y - 8), (x - 26, y), (x - 44, y + 8)), fill: black, stroke: none, close: true)
    draw.content(P(110, y), text(size: 17pt, "x_" + str(k + 1)), anchor: "center", padding: 0pt)
    draw.circle(P(x, y), radius: 28 * u, fill: white, stroke: black, w: 1.4pt)
    for h in hy { draw.line(P(x + 28, y), P(hx - 28, h), stroke: (paint: black, thickness: 0.8pt)) }
  }
  for h in hy { draw.circle(P(hx, h), radius: 28 * u, fill: white, stroke: black, w: 1.4pt) }
  draw.circle(P(ox, oy), radius: 28 * u, fill: white, stroke: black, w: 1.4pt)
  for h in hy { draw.line(P(hx + 28, h), P(ox - 28, oy), stroke: (paint: black, thickness: 0.9pt)) }
  draw.line(P(ox + 28, oy), P(1280, oy), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((1264, oy - 8), (1284, oy), (1264, oy + 8)), fill: black, stroke: none, close: true)
  draw.content(P(1320, oy), text(size: 17pt, "y"), anchor: "center", padding: 0pt)
  // 两个偏置节点（蓝色）
  for (bx, by, tx, ty) in ((500, 60, hx, 270), (930, 60, ox, 410)) {
    draw.circle(P(bx, by), radius: (40 * u, 28 * u), fill: white, stroke: rgb("#1f3f9a"), w: 1.6pt)
    draw.content(P(bx, by - 2), text(size: 16pt, fill: rgb("#1f3f9a"), "1"), anchor: "center", padding: 0pt)
    draw.line(P(bx, by + 28), P(tx, ty), stroke: (paint: rgb("#1f3f9a"), thickness: 1.4pt))
    poly(P, ((tx - 8, ty - 12), (tx, ty + 2), (tx + 8, ty - 12)), fill: rgb("#1f3f9a"), stroke: none, close: true)
  }
})
