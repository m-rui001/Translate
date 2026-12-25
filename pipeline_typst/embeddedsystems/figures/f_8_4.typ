// 图 8.4 五状态 FSM 的转移与标签（g/w … j/z、前半周期 k）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 192 / 691, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(691, 192, wcm: 14)
  bg()
  let n = ((70, 96), (200, 96), (330, 96), (460, 96), (590, 96))
  let names = ("A", "B", "C", "D", "E")
  for i in range(5) {
    circ(n.at(i).at(0), n.at(i).at(1), 26, fill: white, lw: 0.9)
    txt(n.at(i).at(0), n.at(i).at(1), names.at(i), px: 21, style: "italic")
  }
  // 初始点 -> A
  circ(70, 20, 6, fill: black, stroke: none)
  arr(70, 28, 70, 68, lw: 0.8, scale: 0.3)
  // A 自环
  pl(((48, 74), (34, 40), (70, 28), (96, 44), (86, 72)), lw: 0.8)
  arr(88, 76, 84, 80, lw: 0.8, scale: 0.25)
  // 前向边
  let e(i, j, lab, lx, ly) = {
    arr(n.at(i).at(0) + 26, 96, n.at(j).at(0) - 26, 96, lw: 0.8, scale: 0.3)
    txt(lx, ly, lab, px: 18, style: "italic")
  }
  e(0, 1, [g/w], 135, 82)
  e(1, 2, [h/x], 265, 82)
  e(2, 3, [i/y], 395, 82)
  e(3, 4, [j/z], 525, 82)
  // 上方弧 E -> A (f/v) 与下方弧 (k)
  curve(((590, 70), (350, 14), (70, 70)), lw: 0.9)
  arr(73, 72, 68, 74, lw: 0.9, scale: 0.25)
  txt(330, 24, [f/v], px: 18, style: "italic")
  curve(((590, 122), (350, 166), (70, 122)), lw: 0.9)
  arr(73, 124, 68, 122, lw: 0.9, scale: 0.25)
  txt(330, 154, [k], px: 18, style: "italic")
})
