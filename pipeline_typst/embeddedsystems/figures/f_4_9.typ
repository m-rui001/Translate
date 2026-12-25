// 图 4.9 J3 继承 J1 优先级（优先级继承协议）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 441 / 872, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(872, 441, wcm: 14)
  bg()
  // 上板：J1/J2/J3 时序
  txt(22, 80, $J_1$, px: 20, style: "italic")
  txt(22, 140, $J_2$, px: 20, style: "italic")
  txt(22, 200, $J_3$, px: 20, style: "italic")
  ln(55, 80, 480, 80, lw: 0.8)
  ln(55, 140, 480, 140, lw: 0.8)
  ln(55, 200, 480, 200, lw: 0.8)
  rect(140, 72, 240, 88, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  rect(300, 132, 400, 148, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  rect(260, 192, 360, 208, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  arr(160, 70, 160, 42, lw: 0.7, scale: 0.25)
  txt(170, 48, $P(a)$, px: 16, style: "italic")
  arr(360, 160, 360, 132, lw: 0.7, scale: 0.25)
  txt(370, 140, $V(a)$, px: 16, style: "italic")
  arr(220, 160, 220, 132, lw: 0.7, scale: 0.25)
  txt(230, 140, $P(b)$, px: 16, style: "italic")
  arr(400, 190, 400, 162, lw: 0.7, scale: 0.25)
  txt(410, 168, $V(b)$, px: 16, style: "italic")
  // 时间轴
  ln(55, 240, 480, 240, lw: 0.8)
  txt(440, 262, $t_0$, px: 18, style: "italic")
  txt(490, 236, $t$, px: 18, style: "italic")
  // 下板：优先级曲线
  txt(22, 300, $P_1$, px: 18, style: "italic")
  txt(22, 330, $P_2$, px: 18, style: "italic")
  txt(22, 360, $P_3$, px: 18, style: "italic")
  ln(55, 300, 600, 300, lw: 0.8)
  ln(55, 330, 600, 330, lw: 0.8)
  ln(55, 360, 600, 360, lw: 0.8)
  txt(60, 280, [Priority of $J_3$], px: 17)
  pl(((160, 360), (300, 360), (300, 320), (480, 320), (480, 360), (600, 360)), stroke: red, lw: 1.0)
  txt(380, 400, [$J_1$ blocked by $J_2$ & $J_2$ blocked by $J_3$], px: 17)
  txt(360, 425, [$J_3$ inherits priority from $J_1$], px: 17)
  // 箭头
  arr(300, 300, 300, 280, lw: 0.8, scale: 0.3)
  txt(330, 270, [P(a)], px: 16, style: "italic")
})
