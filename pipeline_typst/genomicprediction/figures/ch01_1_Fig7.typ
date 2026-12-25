// 图 1.7：监督学习过程示意图
#import "../fig_common.typ": *
#let W = 1381
#let H = 799
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网络背景蓝框
  rrect(P, 192, 338, 742, 780, fill: rgb("#b8cce4"), stroke: rgb("#6a8fb5"), w: 2pt, r: 0.35)
  // 神经网络节点（6 个）
  let nodes = ((448, 398), (298, 480), (500, 520), (598, 480), (300, 640), (598, 640), (452, 710))
  let edges = ((0, 1), (0, 2), (0, 3), (1, 2), (1, 4), (2, 3), (2, 5), (3, 6), (4, 6), (4, 5), (5, 6))
  for (a, b) in edges { ln(P, nodes.at(a).at(0), nodes.at(a).at(1), nodes.at(b).at(0), nodes.at(b).at(1), w: 1.6pt) }
  for (x, y) in nodes {
    draw.circle(P(x, y), radius: 18 * u, fill: white, stroke: (paint: black, thickness: 1.5pt))
  }
  // 权重更新框
  rrect(P, 224, 72, 565, 225, fill: rgb("#fce4c4"), stroke: rgb("#e0a030"), w: 2pt, r: 0.15)
  ctext-lines(P, 394, 115, ("有监督", "权重更新"), size: 10pt, lh: 30, font: ("Arial",))
  // 向下空心箭头
  poly(P, ((385, 240), (448, 240), (448, 255), (470, 255), (416, 325), (362, 255), (385, 255)), fill: white, stroke: black, w: 2pt, close: true)
  // 左输入箭头
  poly(P, ((0, 545), (130, 545), (130, 520), (190, 565), (130, 610), (130, 585), (0, 585)), fill: white, stroke: black, w: 2pt, close: true)
  ctext-lines(P, 70, 660, ("输入", "信号"), size: 10pt, lh: 26, font: ("Arial",))
  // 输出箭头
  poly(P, ((760, 545), (880, 545), (880, 520), (940, 565), (880, 610), (880, 585), (760, 585)), fill: white, stroke: black, w: 2pt, close: true)
  ctext-lines(P, 830, 660, ("输出", "信号"), size: 10pt, lh: 26, font: ("Arial",))
  // 目标箭头（向左）
  poly(P, ((1380, 545), (1280, 545), (1280, 520), (1220, 565), (1280, 610), (1280, 585), (1380, 585)), fill: white, stroke: black, w: 2pt, close: true)
  ctext-lines(P, 1336, 660, ("目标", "信号"), size: 10pt, lh: 32, font: ("Arial",))
  // 误差比较框
  rrect(P, 970, 470, 1165, 648, fill: rgb("#fce4c4"), stroke: rgb("#e0a030"), w: 2pt, r: 0.15)
  draw.circle(P(1028, 565), radius: 28 * u, fill: rgb("#b22222"), stroke: none)
  draw.content(P(1028, 565), text(fill: white, size: 12pt, weight: "bold", "−"), anchor: "center", padding: 0pt)
  draw.circle(P(1106, 565), radius: 28 * u, fill: rgb("#6aa84f"), stroke: none)
  draw.content(P(1106, 565), text(fill: white, size: 12pt, weight: "bold", "+"), anchor: "center", padding: 0pt)
  // 反馈折线
  draw.line(P(1035, 470), P(1035, 55), P(415, 55), P(415, 72), stroke: (paint: black, thickness: 2pt))
  draw.line(P(1068, 460), P(1068, 90), P(560, 90), P(560, 72), stroke: (paint: black, thickness: 1.2pt))
  ctext-lines(P, 1260, 140, ("Cumulative", "误差"), size: 10pt, lh: 28, font: ("Arial",))
})
