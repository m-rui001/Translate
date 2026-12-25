// 图 2.12 状态 S 内部包含一个带权有向图
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 267 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 267, wcm: 14)
  bg()
  // 状态 S 的圆角外框与标签
  rect(15, 12, 520, 120, fill: white, stroke: ink, lw: 0.8, radius: 0.25cm)
  rect(38, 0, 78, 26, fill: white, stroke: ink, lw: 0.8)
  txt(58, 13, [S], px: 18, style: "italic")

  let r = 24
  let n = ((106, 82), (168, 82), (232, 82), (296, 82), (440, 82))
  let names = ("A", "B", "C", "D", "E")
  for i in range(5) {
    circ(n.at(i).at(0), n.at(i).at(1), r, fill: white, lw: 0.8)
    txt(n.at(i).at(0), n.at(i).at(1), names.at(i), px: 18, style: "italic")
  }
  // 初始黑点
  circ(40, 45, 5, fill: black, stroke: none)
  arr(44, 48, 88, 68, lw: 0.7, scale: 0.35)
  // 内部边
  arr(130, 82, 144, 82, lw: 0.7, scale: 0.3)
  arr(192, 82, 208, 82, lw: 0.7, scale: 0.3)
  arr(256, 82, 274, 82, lw: 0.7, scale: 0.3)
  arr(320, 82, 416, 82, lw: 0.7, scale: 0.3)
  txt(137, 68, [g], px: 16, style: "italic")
  txt(200, 68, [h], px: 16, style: "italic")
  txt(265, 68, [i], px: 16, style: "italic")
  txt(368, 68, [j], px: 16, style: "italic")
  // f: A 到 D 的上方弧线
  pl(((106, 58), (110, 30), (280, 36), (300, 58)), lw: 0.7)
  arr(298, 56, 304, 60, lw: 0.7, scale: 0.3)
  txt(150, 40, [f], px: 16, style: "italic")
  // Z 节点
  circ(310, 175, 26, fill: white, lw: 0.8)
  txt(310, 175, [Z], px: 18, style: "italic")
  // k: E 下到 Z? 原图 k 从 E 向下箭头到 Z 上方；m: Z 指向 A/B 下方
  arr(420, 108, 380, 155, lw: 0.7, scale: 0.3)
  txt(430, 140, [k], px: 16, style: "italic")
  pl(((310, 149), (300, 120), (130, 108)), lw: 0.7)
  arr(124, 108, 116, 106, lw: 0.7, scale: 0.3)
  txt(150, 140, [m], px: 16, style: "italic")
})
