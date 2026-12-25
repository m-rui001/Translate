// 图 10.12：一个简单的两层前馈人工神经网络
#import "../fig_common.typ": *
#let W = 1381
#let H = 1246
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 输入层 x1..x5（含偏置 1）、“隐藏层” 3 节点、输出 1 节点
  let xs = (170, 350, 530, 710, 890)
  let xcols = (250, 1080)
  for (i, xx) in xs.enumerate() {
    let yy = 90 + i * 250
    draw.content(P(xx - 110, yy), text(size: 18pt, if i == 0 { "x_0 = 1" } else { "x_" + str(i) }), anchor: "center", padding: 0pt)
    draw.line(P(xx - 55, yy), P(xx - 6, yy), stroke: (paint: black, thickness: 1.6pt))
    poly(P, ((xx - 18, yy - 8), (xx, yy), (xx - 18, yy + 8)), fill: black, stroke: none, close: true)
    draw.circle(P(xx + 35, yy), radius: 32 * u, fill: white, stroke: black, w: 1.4pt)
  }
  // 隐藏节点 3 个
  let hs = (280, 620, 960)
  let hx = 700
  for hy in hs { draw.circle(P(hx, hy), radius: 32 * u, fill: white, stroke: black, w: 1.4pt) }
  // 全连接边
  for (i, xx) in xs.enumerate() {
    let yy = 90 + i * 250
    for hy in hs {
      draw.line(P(xx + 68, yy), P(hx - 33, hy), stroke: (paint: black, thickness: 0.7pt))
    }
  }
  // 隐藏到输出
  let oy = 500
  let ox = 1150
  draw.circle(P(ox, oy), radius: 32 * u, fill: white, stroke: black, w: 1.4pt)
  for hy in hs { draw.line(P(hx + 33, hy), P(ox - 33, oy), stroke: (paint: black, thickness: 1.2pt)) }
  poly(P, ((ox + 34, oy - 10), (ox + 58, oy), (ox + 34, oy + 10)), fill: black, stroke: none, close: true)
  draw.line(P(ox + 33, oy), P(ox + 56, oy), stroke: (paint: black, thickness: 1.6pt))
  draw.content(P(ox + 80, oy), [y#sub[0]], anchor: "center", padding: 0pt)
  // 偏置节点（蓝色 1）连接隐藏层与输出层
  for (bx, by, targets) in ((470, 1180, hs), (960, 1180, (oy,))) {
    draw.circle(P(bx, by), radius: (44 * u, 30 * u), fill: white, stroke: rgb("#1f3f9a"), w: 1.6pt)
    draw.content(P(bx, by - 2), text(size: 18pt, fill: rgb("#1f3f9a"), "1"), anchor: "center", padding: 0pt)
    for ty in targets {
      let tx = if targets == hs { hx } else { ox }
      draw.line(P(bx, by - 32), P(tx, ty + 34), stroke: (paint: rgb("#1f3f9a"), thickness: 1.4pt))
      poly(P, ((tx - 8, ty + 46), (tx, ty + 32), (tx + 8, ty + 46)), fill: rgb("#1f3f9a"), stroke: none, close: true)
    }
  }
})
