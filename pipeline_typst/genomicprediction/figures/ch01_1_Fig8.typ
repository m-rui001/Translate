// 图 1.8：无监督学习过程示意图
#import "../fig_common.typ": *
#let W = 1381
#let H = 838
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  rrect(P, 195, 348, 745, 790, fill: rgb("#b8cce4"), stroke: rgb("#6a8fb5"), w: 2pt, r: 0.35)
  let nodes = ((448, 408), (298, 492), (500, 532), (598, 492), (300, 652), (598, 652), (452, 720))
  let edges = ((0, 1), (0, 3), (0, 2), (1, 2), (1, 6), (1, 4), (1, 5), (2, 6), (2, 4), (2, 5), (2, 3), (3, 6), (3, 4), (3, 5), (4, 6), (4, 5), (5, 6))
  for (a, b) in edges { ln(P, nodes.at(a).at(0), nodes.at(a).at(1), nodes.at(b).at(0), nodes.at(b).at(1), w: 2pt) }
  for (x, y) in nodes { draw.circle(P(x, y), radius: 18 * u, fill: white, stroke: (paint: black, thickness: 1.5pt)) }
  rrect(P, 230, 78, 570, 232, fill: rgb("#fce4c4"), stroke: rgb("#e0a030"), w: 2pt, r: 0.15)
  ctext-lines(P, 400, 120, ("无监督", "权重更新"), size: 10pt, lh: 30, font: ("Arial",))
  poly(P, ((385, 248), (448, 248), (448, 263), (470, 333), (362, 333), (385, 263)), fill: white, stroke: black, w: 2pt, close: true)
  // 输入箭头
  poly(P, ((0, 555), (130, 555), (130, 530), (190, 575), (130, 620), (130, 595), (0, 595)), fill: white, stroke: black, w: 2pt, close: true)
  ctext-lines(P, 70, 670, ("输入", "信号"), size: 10pt, lh: 26, font: ("Arial",))
  // 长输出箭头（向右）
  poly(P, ((762, 555), (1290, 555), (1290, 530), (1350, 575), (1290, 620), (1290, 595), (762, 595)), fill: white, stroke: black, w: 2pt, close: true)
  ctext-lines(P, 1305, 665, ("输出", "信号"), size: 10pt, lh: 30, font: ("Arial",))
  // 反馈折线
  draw.line(P(1085, 528), P(1085, 60), P(420, 60), P(420, 78), stroke: (paint: black, thickness: 2pt))
  draw.line(P(1118, 528), P(1118, 95), P(565, 95), P(565, 78), stroke: (paint: black, thickness: 1.2pt))
})
