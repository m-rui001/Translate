// 图 7.5 空洞检测、运动估计与 QSDPCM 到目标体系结构
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 8cm, height: 8cm * 293 / 213, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(213, 293, wcm: 8)
  bg()
  // 三项说明与色块
  txt(10, 34, [Cavity detection], px: 21)
  rect(10, 54, 70, 70, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  txt(10, 92, [Motion], px: 21)
  txt(10, 118, [estimation], px: 21)
  rect(10, 136, 70, 152, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  txt(10, 180, [QSDPCM], px: 21)
  // 长箭头 -> target architecture
  arr(70, 206, 196, 206, lw: 0.9, scale: 0.35)
  txt(130, 230, [target], px: 21)
  txt(130, 258, [architecture], px: 21)
})
