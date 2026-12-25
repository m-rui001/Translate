// 图 6.7 房室管：1）ASD，2 和 3）房室瓣缺陷，4）VSD（虚线圆圈出房室管缺陷区）
#import "@preview/cetz:0.5.3"
#import "_heart.typ": heart-base, dashed-ring
#set page(width: 14.000cm, height: 16.671cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let Ux = 14.0cm / 870
  let Uy = 16.671cm / 1036
  let P(x, y) = (x * Ux, -y * Uy)
  let lw(px) = px * Ux
  // 满幅白色底板
  rect(P(0, 0), P(870, 1036), fill: white, stroke: none)

  heart-base(P, lw: lw)

  // 虚线圆圈标记房室管区（ASD + 共同房室瓣 + VSD）
  dashed-ring(P, 475, 605, 180, 172, lw: lw(3.0))

  // 图内白色编号（1–4）
  let num(x, y, s) = content(P(x, y), anchor: "center",
    text(size: 13pt, fill: white, weight: "bold", s))
  num(360, 555, "1")
  num(425, 755, "2")
  num(515, 748, "2")
  num(645, 552, "3")
  num(625, 655, "3")
  num(535, 668, "4")

  // 中央粗黑箭头：表示心室水平的异常分流/血流方向
  let thick(pts) = line(..pts.map(q => P(q.at(0), q.at(1))),
    stroke: (paint: black, thickness: lw(6.5)), mark: (end: (symbol: ">", fill: black)))
  thick(((368, 563), (378, 602), (398, 636)))
  thick(((515, 668), (478, 680), (454, 656), (466, 632)))

  // 图外侧血流方向箭头
  let arr(a, b) = line(P(..a), P(..b), stroke: (paint: black, thickness: lw(2.0)),
    mark: (end: (symbol: ">", fill: black)))
  arr((145, 270), (100, 270))
  arr((60, 385), (140, 385))
  arr((790, 385), (710, 385))
})
