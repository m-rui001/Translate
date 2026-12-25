// 图 4.10 优先级继承后的任务调度（J1/J2 等待）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 287 / 894, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(894, 287, wcm: 14)
  bg()
  txt(25, 80, $J_1$, px: 20, style: "italic")
  txt(25, 150, $J_2$, px: 20, style: "italic")
  ln(60, 90, 860, 90, lw: 0.9)
  ln(60, 160, 860, 160, lw: 0.9)
  // J1 高优先级段
  pl(((60, 78), (140, 78), (140, 90)), lw: 0.8)
  arr(140, 90, 140, 60, lw: 0.8, scale: 0.3)
  txt(150, 54, $P(a)$, px: 17, style: "italic")
  rect(240, 66, 420, 86, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.8)
  txt(330, 110, [a], px: 18, style: "italic")
  txt(470, 60, $P(b)$, px: 17, style: "italic")
  pl(((420, 86), (420, 90)), lw: 0.8)
  ln(60, 76, 240, 76, lw: 0.8)
  // J2
  rect(80, 146, 220, 166, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.8)
  txt(140, 186, [b], px: 18, style: "italic")
  txt(600, 150, $P(a)$, px: 17, style: "italic")
  pl(((560, 160), (700, 160)), lw: 0.8)
  // 时间轴
  ln(60, 220, 860, 220, lw: 0.8)
  txt(872, 220, $t$, px: 19, style: "italic")
})
