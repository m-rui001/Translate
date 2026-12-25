// =====================================================================
// 图 13.11  决策树局部放大：距离/速度条件与换道/加速/制动动作
// 原图：fig_13_11.png（672×855 px）。白底黑框条件节点（A,B,C,E,F,G），
// 灰底 Subtree 叶，橙 FASTER / 黄 LEFT / 青 BRAKE 动作叶。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.5
#let u = W / 672
#let H = 855
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(672, 855), fill: white, stroke: none)
  let cond(x1, y1, x2, y2, l1, l2, l3) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1.6pt + black)
    let cx = (x1 + x2) / 2
    let cy = (y1 + y2) / 2
    if l1 != none { draw.content(P(cx, cy - 28), text(size: 13pt, style: "italic", weight: "bold", l1), anchor: "center") }
    if l2 != none { draw.content(P(cx, cy - 4), text(size: 13pt, style: "italic", l2), anchor: "center") }
    if l3 != none { draw.content(P(cx, cy + 24), text(size: 13pt, style: "italic", l3), anchor: "center") }
  }
  let greybox(x1, y1, x2, y2, t) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#e6e6e6"), stroke: none)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 13pt, t), anchor: "center")
  }
  let leaf(x1, y1, x2, y2, t, fill) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 13pt, t), anchor: "center")
  }
  // 条件节点
  cond(426, 8, 572, 66, none, [distance_v2], [<= 60])
  cond(334, 136, 462, 232, [A], [rel_speed_v2], [<= 3.6])
  cond(222, 292, 396, 388, [B], [rel_speed_closest], [<= 4.2])
  cond(128, 438, 288, 534, [C], [distance_closest], [<= 43])
  cond(356, 438, 506, 534, [F], [distance_v2], [<= 24])
  cond(146, 600, 284, 694, [E], [distance_v2], [<= -0.8])
  cond(338, 600, 464, 694, [G], [distance_closest], [<= 71])
  // 灰色子树
  greybox(530, 162, 634, 212, [子树])
  greybox(466, 298, 572, 348, [子树])
  greybox(10, 614, 82, 680, [子树])
  greybox(546, 612, 628, 680, [子树])
  // 动作叶
  leaf(36, 748, 132, 808, [加速], rgb("#f58220"))
  leaf(180, 748, 266, 808, [左转], rgb("#f0e442"))
  leaf(346, 748, 444, 808, [制动], rgb("#40e0e0"))
  leaf(490, 748, 584, 808, [加速], rgb("#f58220"))
  // 边与标签
  let edge(x1, y1, x2, y2, label, lx, ly) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.5))
    if label != none {
      draw.content(P(lx, ly), text(size: 12pt, label), anchor: "center")
    }
  }
  edge(460, 66, 420, 132, [是], 426, 94)
  edge(530, 66, 576, 158, [否], 566, 108)
  edge(380, 232, 300, 288, none, 0, 0)
  edge(430, 232, 500, 294, none, 0, 0)
  edge(280, 388, 220, 434, none, 0, 0)
  edge(350, 388, 410, 434, none, 0, 0)
  edge(170, 534, 100, 610, none, 0, 0)
  edge(224, 534, 220, 596, none, 0, 0)
  edge(450, 534, 410, 596, none, 0, 0)
  edge(510, 534, 580, 610, none, 0, 0)
  edge(180, 694, 110, 744, none, 0, 0)
  edge(240, 694, 224, 744, none, 0, 0)
  edge(400, 694, 384, 744, none, 0, 0)
  edge(448, 694, 520, 744, none, 0, 0)
})
