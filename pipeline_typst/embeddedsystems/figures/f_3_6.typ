// 图 3.6 带纹波的方波信号（采样保持/量化误差示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 362 / 454, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(454, 362, wcm: 12)
  bg()
  rect(28, 14, 440, 350, fill: white, stroke: ink, lw: 0.9)
  // 上部/下部带纹波的平台
  let top = 70
  let bot = 280
  // 平台1：高电平 0..1.9，低电平 2.0..4.1，高 4.3..6.0，低 6.1..8
  let pts = ((30, top + 20), (48, top), (70, top - 6), (100, top + 4), (130, top - 4), (160, top + 5), (190, top - 2), (210, top + 8), (220, 180))
  pl(pts, stroke: rgb("#2b6cb0"), lw: 0.9)
  // 第一低段
  pl(((220, 180), (222, bot - 10), (240, bot), (265, bot - 5), (290, bot + 4), (320, bot - 4), (345, bot + 3), (360, bot - 2), (380, bot + 6), (395, 180), (397, top + 10), (420, top), (445, top + 2)), stroke: rgb("#2b6cb0"), lw: 0.9)
  // 第二低段到右边界
  ln(30, bot + 4, 220, bot + 4, lw: 0.1)
  pl(((30, bot + 4), (40, bot - 2), (60, bot + 2), (90, bot - 3), (120, bot + 4), (160, bot - 2), (200, bot + 3), (220, bot + 2)), stroke: rgb("#2b6cb0"), lw: 0.9)
  pl(((397, bot + 4), (415, bot - 2), (440, bot + 2)), stroke: rgb("#2b6cb0"), lw: 0.9)
})
