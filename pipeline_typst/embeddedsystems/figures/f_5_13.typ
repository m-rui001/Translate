// 图 5.13 容量包络：下界 β^l 与上界 β^u
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 231 / 450, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(450, 231, wcm: 12)
  bg()
  arr(30, 200, 420, 200, lw: 0.9, scale: 0.35)
  arr(30, 200, 30, 20, lw: 0.9, scale: 0.35)
  txt(428, 210, $Delta$, px: 21, style: "italic")
  txt(40, 26, [capacity], px: 21)
  // 蓝色上界阶梯
  pl(((30, 150), (120, 150), (120, 100), (250, 100), (250, 50), (380, 50)), stroke: blue, lw: 1.1)
  txt(270, 36, $beta^u$, px: 21, style: "italic")
  // 红色虚线继续上升
  pl(((380, 50), (420, 30)), stroke: red, lw: 1.0, dash: (5pt, 3pt))
  // 红色下界
  pl(((30, 180), (100, 180), (100, 150), (210, 150), (210, 120), (330, 120), (330, 90), (380, 90)), stroke: red, lw: 1.0, dash: (5pt, 3pt))
  txt(240, 146, $beta^l$, px: 21, style: "italic")
  // 时间标签
  txt(50, 176, $b s$, px: 19, style: "italic")
  txt(120, 220, $s$, px: 19, style: "italic")
  txt(122, 112, $T-s$, px: 19, style: "italic")
  txt(210, 220, [T], px: 19)
  txt(330, 220, [2T], px: 19)
  ln(210, 200, 210, 214, lw: 0.8)
  ln(330, 200, 330, 214, lw: 0.8)
})
