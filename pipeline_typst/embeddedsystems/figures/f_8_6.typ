// 图 8.6 响应压缩模块
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 7cm, height: 7cm * 108 / 186, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(186, 116, wcm: 7)
  bg()
  rect(36, 24, 178, 88, fill: white, stroke: ink, lw: 0.9, radius: 0.04)
  txt(107, 56, [响应压缩], px: 16)
  arr(6, 56, 34, 56, lw: 0.85, scale: 0.32)
  arr(180, 56, 198, 56, lw: 0.85, scale: 0.32)
})
