// 图 3.45 地址空间：大容量存储器与暂存器（scratch pad）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 263 / 408, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(408, 263, wcm: 12)
  bg()
  let bl = rgb("#cfe2f3")
  let pink = rgb("#fadce4")
  // 主存储器条
  rect(105, 28, 390, 226, fill: bl, stroke: ink, lw: 1.0)
  // scratch pad 条
  rect(105, 48, 390, 88, fill: pink, stroke: ink, lw: 0.9)
  txt(247, 68, [scratch pad memory], px: 22)
  txt(247, 150, [large memory], px: 24)
  // 地址首尾
  txt(20, 34, [0x00], px: 24)
  txt(35, 232, [FFFF...], px: 22)
})
