// 图 10.11：两层网络中的层间/跨层/层内连接与自连接
#import "../fig_common.typ": *
#let W = 1385
#let H = 785
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 节点
  let n = ((280, 188), (280, 608), (675, 188), (675, 608), (1075, 368))
  for (x, y) in n { draw.circle(P(x, y), radius: 48 * u, fill: white, stroke: black, w: 1.6pt) }
  // 输入箭头
  arrow(P, 120, 188, 228, 188, w: 1.8pt, size: 7pt)
  arrow(P, 120, 608, 228, 608, w: 1.8pt, size: 7pt)
  draw.content(P(40, 188), [x#sub[1]], anchor: "center", padding: 0pt)
  draw.content(P(40, 608), [x#sub[1]], anchor: "center", padding: 0pt)
  arrow(P, 1120, 368, 1265, 368, w: 1.8pt, size: 7pt)
  draw.content(P(1310, 368), [y#sub[1]], anchor: "center", padding: 0pt)
  // 层间连接 i
  arrow(P, 328, 188, 627, 188, w: 1.4pt, size: 6pt)
  arrow(P, 328, 608, 627, 608, w: 1.4pt, size: 6pt)
  draw.content(P(470, 170), text(size: 16pt, "i"), anchor: "center", padding: 0pt)
  draw.content(P(470, 635), text(size: 16pt, "i"), anchor: "center", padding: 0pt)
  // 到输出 i
  arrow(P, 715, 205, 1030, 350, w: 1.4pt, size: 6pt)
  arrow(P, 715, 590, 1030, 400, w: 1.4pt, size: 6pt)
  draw.content(P(820, 235), text(size: 16pt, "i"), anchor: "center", padding: 0pt)
  draw.content(P(820, 565), text(size: 16pt, "i"), anchor: "center", padding: 0pt)
  // 跨层连接 s（上下两条弧线）
  draw.line(P(300, 150), P(380, 60), P(700, 60), P(700, 140), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((692, 128), (702, 145), (712, 128)), fill: black, stroke: none, close: true)
  draw.content(P(590, 45), text(size: 16pt, "s"), anchor: "center", padding: 0pt)
  draw.line(P(300, 646), P(380, 730), P(700, 730), P(700, 656), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((692, 670), (702, 652), (712, 670)), fill: black, stroke: none, close: true)
  draw.content(P(590, 760), text(size: 16pt, "s"), anchor: "center", padding: 0pt)
  // 层内连接 a（椭圆弧）
  let arc(cx, cy, rx, ry, label) = {
    let pts = ellipse-pts(cx, cy, rx, ry, 0.0)
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt), close: true)
    draw.content(P(cx, cy + ry + 20), text(size: 16pt, label), anchor: "center", padding: 0pt)
  }
  arc(900, 270, 92, 90, "a")
  arc(900, 475, 92, 90, "a")
  // 自连接 self
  arc(675, 100, 78, 55, "")
  draw.content(P(790, 100), text(size: 16pt, "self"), anchor: "west", padding: 0pt)
  arc(675, 700, 78, 55, "")
  draw.content(P(790, 700), text(size: 16pt, "self"), anchor: "west", padding: 0pt)
})
