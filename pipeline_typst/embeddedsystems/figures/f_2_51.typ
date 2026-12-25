// 图 2.51 三输入节点经 t_j 分流到两个输出节点
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 128 / 279, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(279, 128, wcm: 14)
  bg()
  let c = rgb("#2b4fa8")
  circ(32, 84, 18, fill: white, stroke: c, lw: 0.8)
  for d in ((-5, 0), (0, -6), (0, 6)) {
    circ(32 + d.at(0), 84 + d.at(1), 3.2, fill: c, stroke: none)
  }
  arr(52, 84, 138, 84, col: c, lw: 0.8, scale: 0.3)
  txt(95, 66, [3], px: 17)
  rect(140, 62, 210, 108, fill: white, stroke: c, lw: 0.8)
  txt(175, 84, $t_j$, px: 22)
  circ(248, 42, 17, fill: white, stroke: c, lw: 0.8)
  circ(248, 106, 17, fill: white, stroke: c, lw: 0.8)
  arr(212, 74, 230, 50, col: c, lw: 0.8, scale: 0.3)
  arr(212, 94, 231, 98, col: c, lw: 0.8, scale: 0.3)
  txt(205, 31, [2], px: 17)
  txt(214, 119, [1], px: 17)
})
