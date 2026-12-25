// 图 2.30 两个输出图元（Counter TO OFFSPRING / Counter VIA Sw1）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 77 / 535, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(535, 77, wcm: 14)
  bg()
  // 左：右指向输出符号
  pl(((8, 8), (205, 8), (232, 38), (205, 68), (8, 68)), close: true, stroke: ink, lw: 0.8)
  txt(100, 38, [Counter TO OFFSPRING], px: 17)
  // 右：第二个输出符号
  pl(((285, 8), (490, 8), (520, 38), (490, 68), (285, 68)), close: true, stroke: ink, lw: 0.8)
  txt(385, 38, [Counter VIA Sw1], px: 17)
})
