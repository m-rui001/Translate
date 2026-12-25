// 图 2.41 数据流图变换：带权输入与队列插入
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 160 / 845, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(845, 160, wcm: 14)
  bg()
  // 左图
  circ(52, 98, 28, fill: white, lw: 0.9)
  txt(52, 98, [A], px: 22)
  circ(315, 98, 28, fill: white, lw: 0.9)
  txt(315, 98, [B], px: 22)
  rect(176, 76, 222, 120, fill: white, stroke: ink, lw: 0.7)
  ln(190, 82, 190, 114, lw: 0.6)
  ln(200, 82, 200, 114, lw: 0.6)
  ln(210, 82, 210, 114, lw: 0.6)
  arr(80, 98, 172, 98, lw: 0.8, scale: 0.3)
  txt(112, 78, [3], px: 17)
  arr(224, 98, 282, 98, lw: 0.8, scale: 0.3)
  txt(250, 78, [2], px: 17)

  // 右图：A -> 队列 -> B，A 与 B 均带输入/输出
  circ(520, 102, 28, fill: white, lw: 0.9)
  txt(520, 102, [A], px: 22)
  rect(590, 80, 636, 124, fill: white, stroke: ink, lw: 0.7)
  ln(604, 86, 604, 118, lw: 0.6)
  ln(614, 86, 614, 118, lw: 0.6)
  ln(624, 86, 624, 118, lw: 0.6)
  circ(700, 102, 28, fill: white, lw: 0.9)
  txt(700, 102, [B], px: 22)
  arr(548, 102, 588, 102, lw: 0.8, scale: 0.3)
  txt(568, 82, [3], px: 17)
  arr(636, 102, 672, 102, lw: 0.8, scale: 0.3)
  txt(654, 82, [2], px: 17)
  arr(728, 102, 790, 102, lw: 0.8, scale: 0.3)
  txt(758, 82, [1], px: 17)
  // 上方黑点输入
  for i in range(3) {
    circ(490 + i * 14, 28, 4, fill: black, stroke: none)
  }
  arr(518, 48, 514, 74, lw: 0.8, scale: 0.3)
  txt(525, 58, [1], px: 17)
  // 左下输入
  arr(452, 140, 496, 118, lw: 0.8, scale: 0.3)
  txt(460, 154, [1], px: 17)
})
