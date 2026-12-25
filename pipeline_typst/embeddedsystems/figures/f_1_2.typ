// 图 1.2 通信、嵌入式系统与泛在计算的交叉关系
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 452 / 687, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(687, 452, wcm: 14)
  bg()
  let cRed = rgb("#d62728")
  let cBlue = rgb("#2b5fb0")
  let cPurple = rgb("#9b2d9b")
  let cGreen = rgb("#2ca02c")

  // 三个相交的椭圆，分别表示通信技术、嵌入式系统、泛在计算
  ell(135, 105, 125, 95, stroke: cRed, lw: 1.1)
  ell(495, 95, 170, 85, stroke: cBlue, lw: 1.1)
  ell(385, 345, 175, 78, stroke: cPurple, lw: 1.1)

  // 左上：通信技术
  txt(130, 62, [Communication], px: 21)
  txt(130, 90, [Technology], px: 21)
  txt(130, 118, [– networking], px: 19)
  txt(130, 144, [– distributed], px: 19)
  txt(130, 168, [applications], px: 19)
  txt(130, 192, [– quality of service], px: 19)

  // 右上：嵌入式系统
  txt(500, 42, [Embedded], px: 21)
  txt(500, 68, [Systems], px: 21)
  txt(500, 96, [– robots], px: 19)
  txt(500, 120, [– control systems], px: 19)
  txt(500, 146, [– real-time], px: 19)
  txt(500, 170, [– dependability], px: 19)

  // 下方：泛在/普适计算
  txt(385, 322, [Pervasive/], px: 21)
  txt(385, 350, [Ubiquitous Computing], px: 21)
  txt(385, 380, [– information], px: 19)
  txt(385, 405, [anytime, anywhere], px: 19)

  // 绿色双向箭头：通信技术 <-> 嵌入式系统
  arr(288, 82, 350, 82, col: cGreen, lw: 1.1, both: true, scale: 0.45)
  // 泛在计算分别连向两侧
  arr(268, 262, 185, 198, col: cGreen, lw: 1.1, both: true, scale: 0.45)
  arr(310, 276, 415, 182, col: cGreen, lw: 1.1, both: true, scale: 0.45)
})
