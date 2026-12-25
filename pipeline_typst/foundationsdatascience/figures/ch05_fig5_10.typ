// 图 5.10：决策树示例（内部节点 x_2、x_1、x_3，叶节点 + / -）
#set page(width: 12cm, height: 7.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 684.0
#let PH = 444.0
#let u = 12cm / PW
#let P(x, y) = (x * u, -y * u)

// 决策树内部节点（圆）
#let inode(x, y, lab) = {
  draw.circle(P(x, y), radius: 38 * u, fill: white, stroke: 1.1pt)
  draw.content(P(x, y), anchor: "center", text(size: 16pt, lab))
}

// 叶节点（浅蓝边框方块）
#let leaf(x, y, lab) = {
  draw.rect(P(x - 27, y - 22), P(x + 27, y + 22), stroke: 0.8pt + rgb("#2f4f7f"), fill: white)
  draw.content(P(x, y), anchor: "center", text(size: 16pt)[$#lab$])
}

// 边及 0/1 标签
#let edge(a, b, lab, side: 1) = {
  draw.line(P(..a), P(..b), stroke: 1.3pt)
  let mx = (a.at(0) + b.at(0)) / 2
  let my = (a.at(1) + b.at(1)) / 2
  draw.content(P(mx + side * 22, my - 22), anchor: "center", text(size: 14pt)[$#lab$])
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x2 = (330, 105)
  let x1l = (210, 205)
  let x3 = (450, 205)
  let x1r = (535, 325)
  let l1 = (150, 375)
  let l2 = (265, 375)
  let l3 = (355, 375)
  let l4 = (465, 425)
  let l5 = (585, 425)

  edge(x2, x1l, "0", side: -1)
  edge(x2, x3, "1", side: 1)
  edge(x1l, l1, "0", side: -1)
  edge(x1l, l2, "1", side: 1)
  edge(x3, l3, "0", side: -1)
  edge(x3, x1r, "1", side: 1)
  edge(x1r, l4, "0", side: -1)
  edge(x1r, l5, "1", side: 1)

  inode(..x2, [$x_2$])
  inode(..x1l, [$x_1$])
  inode(..x3, [$x_3$])
  inode(..x1r, [$x_1$])
  leaf(..l1, [$+$])
  leaf(..l2, [$-$])
  leaf(..l3, [$+$])
  leaf(..l4, [$-$])
  leaf(..l5, [$+$])
})
