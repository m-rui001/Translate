// 图 7.3 图像帧划分：绿色大块与蓝色水平条带
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 248 / 255, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(255, 248, wcm: 10)
  bg()
  // 大矩形（绿色）与蓝色条带
  rect(60, 50, 245, 240, fill: rgb("#2ca02c"), stroke: ink, lw: 0.8)
  rect(60, 162, 245, 192, fill: rgb("#2b8fd0"), stroke: ink, lw: 0.8)
  // 坐标说明
  txt(150, 24, [X], px: 22)
  txt(20, 150, [=], px: 22)
})
