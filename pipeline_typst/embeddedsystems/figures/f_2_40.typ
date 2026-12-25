// 图 2.40 数据流图化简/变换：引入 FIFO 队列原型
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 160 / 845, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(845, 160, wcm: 14)
  bg()
  // —— 左图：A --(3)--> [队列] --(2)--> B ——
  circ(52, 98, 28, fill: white, lw: 0.9)
  txt(52, 98, [A], px: 22)
  circ(315, 98, 28, fill: white, lw: 0.9)
  txt(315, 98, [B], px: 22)
  // 队列符号（三条竖线 + 上下边）
  rect(176, 76, 222, 120, fill: white, stroke: ink, lw: 0.7)
  ln(190, 82, 190, 114, lw: 0.6)
  ln(200, 82, 200, 114, lw: 0.6)
  ln(210, 82, 210, 114, lw: 0.6)
  arr(80, 98, 172, 98, lw: 0.8, scale: 0.3)
  txt(112, 78, [3], px: 17)
  arr(224, 98, 282, 98, lw: 0.8, scale: 0.3)
  txt(250, 78, [2], px: 17)
  // 下方/上方两条输入
  arr(14, 140, 44, 126, lw: 0.8, scale: 0.3)
  txt(20, 150, [1], px: 17)
  arr(290, 140, 300, 126, lw: 0.8, scale: 0.3)
  // 右侧输出箭头
  arr(343, 98, 400, 98, lw: 0.8, scale: 0.3)
  txt(372, 78, [1], px: 17)

  // —— 中图：A 带权 3 输入 ——
  circ(500, 100, 28, fill: white, lw: 0.9)
  txt(500, 100, [A], px: 22)
  arr(430, 70, 482, 86, lw: 0.8, scale: 0.3)
  txt(455, 58, [1], px: 17)
  arr(438, 138, 482, 112, lw: 0.8, scale: 0.3)
  txt(445, 154, [1], px: 17)
  arr(528, 100, 590, 100, lw: 0.8, scale: 0.3)
  txt(556, 80, [3], px: 17)
  // 中间队列 -> B
  rect(596, 78, 642, 122, fill: white, stroke: ink, lw: 0.7)
  ln(610, 84, 610, 116, lw: 0.6)
  ln(620, 84, 620, 116, lw: 0.6)
  ln(630, 84, 630, 116, lw: 0.6)
  arr(644, 100, 690, 100, lw: 0.8, scale: 0.3)
  txt(660, 80, [2], px: 17)
  circ(720, 100, 28, fill: white, lw: 0.9)
  txt(720, 100, [B], px: 22)
  arr(748, 100, 790, 100, lw: 0.8, scale: 0.3)
  txt(768, 80, [1], px: 17)
})
