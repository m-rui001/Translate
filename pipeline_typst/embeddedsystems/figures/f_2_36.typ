// 图 2.36 Block Processor A 与 Block Router 的分层结构
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 349 / 484, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(484, 349, wcm: 14)
  bg()
  // 左：Block Processor A
  txt(12, 32, [Block Processor A], px: 20, anchor: "west")
  rect(22, 50, 262, 342, fill: white, stroke: ink, lw: 0.8)
  rect(58, 68, 222, 122, fill: white, stroke: ink, lw: 0.8)
  txt(140, 95, [layer-n], px: 22)
  // 省略号
  for i in range(4) {
    circ(140 + i * 14 - 21, 158, 2.2, fill: ink, stroke: none)
  }
  rect(58, 178, 222, 234, fill: white, stroke: ink, lw: 0.8)
  txt(140, 206, [layer-1], px: 22)
  // 层间双向箭头
  arr(120, 122, 120, 174, lw: 0.7, scale: 0.3)
  arr(160, 174, 160, 124, lw: 0.7, scale: 0.3)
  arr(120, 234, 120, 290, lw: 0.7, scale: 0.3)
  arr(160, 290, 160, 236, lw: 0.7, scale: 0.3)
  ln(140, 290, 246, 290, lw: 0.7)

  // 右：Block Router
  txt(280, 112, [Block Router], px: 20, anchor: "west")
  rect(280, 132, 472, 342, fill: white, stroke: ink, lw: 0.8)
  rect(312, 152, 440, 206, fill: white, stroke: ink, lw: 0.8)
  txt(376, 179, [layer-2], px: 22)
  rect(312, 236, 440, 292, fill: white, stroke: ink, lw: 0.8)
  txt(376, 264, [layer-1], px: 22)
  arr(356, 206, 356, 232, lw: 0.7, scale: 0.3)
  arr(396, 232, 396, 208, lw: 0.7, scale: 0.3)
  arr(356, 292, 356, 322, lw: 0.7, scale: 0.3)
  arr(396, 322, 396, 294, lw: 0.7, scale: 0.3)
  ln(376, 322, 430, 322, lw: 0.7)
})
