// 图 6.4 任务序列 J_a 与 J_b 的可交换调度
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 164 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 164, wcm: 14)
  bg()
  // 状态 S
  txt(40, 46, $S$, px: 22, style: "italic")
  rect(90, 20, 260, 62, fill: white, stroke: ink, lw: 0.9)
  rect(260, 20, 390, 62, fill: white, stroke: ink, lw: 0.9)
  txt(325, 41, $J_b$, px: 21, style: "italic")
  rect(390, 20, 520, 62, fill: white, stroke: ink, lw: 0.9)
  txt(455, 41, $J_a$, px: 21, style: "italic")
  // 状态 S'
  txt(40, 120, $S'$, px: 22, style: "italic")
  rect(90, 94, 330, 136, fill: white, stroke: ink, lw: 0.9)
  txt(210, 115, $J_a$, px: 21, style: "italic")
  rect(330, 94, 520, 136, fill: white, stroke: ink, lw: 0.9)
  txt(425, 115, $J_b$, px: 21, style: "italic")
  // 时间轴
  arr(20, 150, 520, 150, lw: 0.9, scale: 0.35)
  txt(532, 150, $t$, px: 19, style: "italic")
})
