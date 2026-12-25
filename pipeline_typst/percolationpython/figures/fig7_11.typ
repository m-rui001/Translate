// 图 7.11：三维 H 胞的示意图（坐标轴标出 x、y、z 方向）
// 黑色圆点为格点，细线为键。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 9.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let W = 715
#let H = 644
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

// 12 个节点位置（像素）
#let pts = (
  (256.5, 21.5), (474.5, 94.5), (21.5, 157.5), (691.5, 166.5),
  (238.5, 230.5), (256.5, 311.5), (456.5, 302.5), (473.5, 385.5),
  (21.5, 447.5), (691.5, 456.5), (238.5, 520.5), (456.5, 592.5),
)
// 11 条键（节点编号对）
#let edges = (
  (0,1), (1,3), (1,4), (1,7), (2,4), (4,6),
  (4,10), (5,7), (7,9), (8,10), (10,11),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 键
  for (a, b) in edges {
    let p = pts.at(a)
    let q = pts.at(b)
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (thickness: 0.9pt, paint: black))
  }
  // 节点
  for p in pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 9.2 * u, fill: black, stroke: none)
  }
  // 左下角坐标轴：z 向上、y 向右上、x 向右下
  let ox = 134
  let oy = 562
  draw.line(P(ox, oy), P(ox, 505), stroke: (thickness: 0.8pt, paint: black), mark: (end: "stealth"))
  draw.line(P(ox, oy), P(208, 540), stroke: (thickness: 0.8pt, paint: black), mark: (end: "stealth"))
  draw.line(P(ox, oy), P(206, 594), stroke: (thickness: 0.8pt, paint: black), mark: (end: "stealth"))
  draw.content(P(120, 515), text(size: 13pt)[$z$])
  draw.content(P(218, 545), text(size: 13pt)[$y$])
  draw.content(P(210, 610), text(size: 13pt)[$x$])
})
