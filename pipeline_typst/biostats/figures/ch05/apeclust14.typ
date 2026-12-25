// 11 个样本的层次聚类树状图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 9.21cm, margin: 0pt)
#let u = 10.0 / 698
#let labs = ("8", "11", "9", "10", "7", "5", "6", "1", "4", "2", "3")
#let lx(i) = 100 + i * 58.3
#let ly = 520
#context canvas({
  bg(u, 698, 643)
  // 叶标签（旋转 90°）
  for i in range(11) { txtr(u, lx(i), ly + 22, labs.at(i), size: 16pt, ang: 90deg) }
  // 叶竖线
  for i in range(11) { ln(u, lx(i), ly, lx(i), ly - 30, stroke: 1.8pt + black) }
  // 按原图拓扑画合并线：((8,11),(9,10)), ((7,(5,6))), ((1,4),(2,3)), 再逐级合并
  let h(a, b, y) = {
    ln(u, lx(a), y, lx(b), y, stroke: 1.8pt + black)
    ln(u, lx(a), y, lx(a), ly - 30, stroke: 1.8pt + black)
    ln(u, lx(b), y, lx(b), ly - 30, stroke: 1.8pt + black)
  }
  // 9-10 与 8-11
  ln(u, lx(2), ly - 30, lx(2), 430, stroke: 1.8pt + black)
  ln(u, lx(3), ly - 30, lx(3), 470, stroke: 1.8pt + black)
  ln(u, lx(2), 470, lx(3), 470, stroke: 1.8pt + black)
  ln(u, lx(2), 470, lx(2), 430, stroke: 1.8pt + black)
  ln(u, lx(0), ly - 30, lx(0), 380, stroke: 1.8pt + black)
  ln(u, lx(1), ly - 30, lx(1), 380, stroke: 1.8pt + black)
  ln(u, lx(0), 380, lx(1), 380, stroke: 1.8pt + black)
  ln(u, lx(0), 380, lx(0), 355, stroke: 1.8pt + black)
  ln(u, lx(2), 430, lx(2), 355, stroke: 1.8pt + black)
  ln(u, lx(0), 355, lx(2), 355, stroke: 1.8pt + black)
  // 5-6-7
  ln(u, lx(5), ly - 30, lx(5), 470, stroke: 1.8pt + black)
  ln(u, lx(6), ly - 30, lx(6), 470, stroke: 1.8pt + black)
  ln(u, lx(5), 470, lx(6), 470, stroke: 1.8pt + black)
  ln(u, lx(5), 470, lx(5), 435, stroke: 1.8pt + black)
  ln(u, lx(4), ly - 30, lx(4), 435, stroke: 1.8pt + black)
  ln(u, lx(4), 435, lx(5), 435, stroke: 1.8pt + black)
  // 左侧大簇合并
  ln(u, lx(0), 355, lx(0), 340, stroke: 1.8pt + black)
  ln(u, lx(4), 435, lx(4), 340, stroke: 1.8pt + black)
  ln(u, lx(0), 340, lx(4), 340, stroke: 1.8pt + black)
  ln(u, lx(0), 340, lx(0), 86, stroke: 1.8pt + black)
  // 2-3 与 4
  ln(u, lx(9), ly - 30, lx(9), 490, stroke: 1.8pt + black)
  ln(u, lx(10), ly - 30, lx(10), 490, stroke: 1.8pt + black)
  ln(u, lx(9), 490, lx(10), 490, stroke: 1.8pt + black)
  ln(u, lx(8), ly - 30, lx(8), 435, stroke: 1.8pt + black)
  ln(u, lx(8), 435, lx(9), 435, stroke: 1.8pt + black)
  ln(u, lx(9), 435, lx(9), 490, stroke: 1.8pt + black)
  ln(u, lx(7), ly - 30, lx(7), 320, stroke: 1.8pt + black)
  ln(u, lx(7), 320, lx(8), 320, stroke: 1.8pt + black)
  ln(u, lx(8), 320, lx(8), 435, stroke: 1.8pt + black)
  ln(u, lx(5), 435, lx(5), 272, stroke: 1.8pt + black)
  ln(u, lx(5), 272, lx(7), 272, stroke: 1.8pt + black)
  ln(u, lx(7), 272, lx(7), 320, stroke: 1.8pt + black)
  // 根
  ln(u, lx(5), 272, lx(5), 86, stroke: 1.8pt + black)
  ln(u, lx(0), 86, lx(5), 86, stroke: 1.8pt + black)
})
