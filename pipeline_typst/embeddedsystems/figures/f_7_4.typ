// 图 7.4 裕量检测：仅检查少量边界像素
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 134 / 279, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(279, 134, wcm: 10)
  bg()
  // 左侧加号
  txt(18, 70, [+], px: 24)
  // 黄色边框
  rect(40, 28, 265, 126, fill: white, stroke: rgb("#f2e21a"), lw: 3.0)
  rect(52, 40, 253, 114, fill: white, stroke: ink, lw: 0.8)
  // 左右 margin 箭头
  arr(56, 70, 128, 70, lw: 0.8, scale: 0.3)
  txt(92, 56, [Margin], px: 19)
  arr(249, 70, 177, 70, lw: 0.8, scale: 0.3)
  // 文字
  txt(152, 72, [checking,], px: 19)
  txt(152, 104, [few pixels], px: 19)
})
