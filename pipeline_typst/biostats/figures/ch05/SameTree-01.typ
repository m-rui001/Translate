// 同一系统树的不同叶序画法（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 14cm, height: 4.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 14.0 / 1400
// 单棵树绘制：叶序为给定标签序列，拓扑固定为 ((A,(B,C)),D) 的等价重排
#let tree(u, x0, labels) = {
  // 坐标：树干 x0+80，分叉 280；叶 y=420
  let blk = 4pt + black
  ln(u, x0 + 80, 0, x0 + 80, 150, stroke: blk)
  ln(u, x0 + 40, 150, x0 + 320, 150, stroke: blk)
  // 第 0 叶（最左）
  ln(u, x0 + 40, 150, x0 + 40, 420, stroke: blk)
  // 右侧簇
  ln(u, x0 + 320, 150, x0 + 320, 230, stroke: blk)
  ln(u, x0 + 170, 230, x0 + 400, 230, stroke: blk)
  ln(u, x0 + 400, 230, x0 + 400, 420, stroke: blk)
  ln(u, x0 + 170, 230, x0 + 170, 310, stroke: blk)
  ln(u, x0 + 120, 310, x0 + 220, 310, stroke: blk)
  ln(u, x0 + 120, 310, x0 + 120, 420, stroke: blk)
  ln(u, x0 + 220, 310, x0 + 220, 420, stroke: blk)
  // 叶标签
  for (i, xx) in ((0, x0 + 40), (1, x0 + 120), (2, x0 + 220), (3, x0 + 400)) {
    txt(u, xx, 445, labels.at(i), size: 22pt)
  }
}
#context canvas({
  bg(u, 1400, 497)
  tree(u, 0, ("A", "B", "C", "D"))
  tree(u, 460, ("D", "C", "B", "A"))
  tree(u, 920, ("A", "D", "B", "C"))
})
