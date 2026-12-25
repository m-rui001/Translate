// ============================================================
// 图 14-12：表面交点 P 与偏移后的光线原点 P′（避免自相交）
// 灰色三角形、P 与 P′ 两点、黑色终止光线与蓝色反射/折射方向。
// 坐标沿用原图 849×264 像素。
// ============================================================
#set page(width: 849pt, height: 264pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(35, 100, 185)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 264), fill: white, stroke: none)

  // 三角形平面
  draw.line(..(P(116, 140), P(704, 118), P(496, 246)), close: true, fill: rgb(218, 218, 218), stroke: 1.4pt + black)

  // 交点 P 与偏移原点 P′
  let p = (456, 160)
  let pp = (472, 108)
  draw.circle(P(p.at(0), p.at(1)), radius: 4, fill: black, stroke: none)
  draw.circle(P(pp.at(0), pp.at(1)), radius: 4, fill: black, stroke: none)
  draw.content(P(456, 184), anchor: "center", text(size: 24pt, style: "italic")[$P$])
  draw.content(P(472, 86), anchor: "center", text(size: 24pt, style: "italic")[$P'$])

  // 黑色次要方向（向右上）
  draw.line(P(p.at(0), p.at(1)), P(pp.at(0), pp.at(1)), stroke: 1.8pt + black)
  draw.line(P(pp.at(0), pp.at(1)), P(736, 88), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  // 蓝色反射/折射方向（更陡向上）
  draw.line(P(pp.at(0), pp.at(1)), P(654, 42), stroke: 2pt + blue, mark: (end: "stealth", scale: 0.75, fill: blue))

  draw.line(P(14, 246), P(836, 246), stroke: 4pt + rgb(0, 71, 49))
})
