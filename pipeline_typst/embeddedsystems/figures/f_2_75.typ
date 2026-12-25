// 图 2.75 模型表达能力包含关系（KPN ⊃ CSDF ⊃ SDF ⊃ HSDF）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 310 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 310, wcm: 12)
  bg()
  // 最外层虚线椭圆
  ell(226, 160, 195, 128, fill: white, stroke: ink, lw: 0.9)
  // 内部三层实线椭圆
  ell(226, 160, 163, 108, fill: white, stroke: red, lw: 0.9)
  ell(226, 160, 126, 84, fill: white, stroke: green, lw: 0.9)
  ell(226, 160, 88, 58, fill: white, stroke: purple, lw: 0.9)
  txt(226, 82, [KPN], px: 27)
  txt(226, 128, [CSDF], px: 25)
  txt(226, 170, [SDF], px: 24)
  txt(226, 212, [HSDF], px: 22)
})
