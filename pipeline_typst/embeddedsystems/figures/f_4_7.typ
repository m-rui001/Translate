// 图 4.7 优先级继承/调度与界面刷新时序
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 592 / 641, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(641, 592, wcm: 14)
  bg()
  // 顶部 J1 时序与 sleep/resume
  txt(30, 50, [resumed], px: 17)
  arr(70, 48, 100, 48, lw: 0.8, scale: 0.3)
  txt(130, 36, [$P(S)$ sleep], px: 17, style: "italic")
  txt(350, 36, $V(S)$, px: 17, style: "italic")
  rect(110, 60, 330, 82, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.8)
  ln(330, 72, 520, 72, lw: 0.8)
  ln(60, 90, 600, 90, lw: 0.9)
  // 中间：J1,J2,J3 行与 P/V
  txt(25, 150, $J_1$, px: 19, style: "italic")
  txt(25, 190, $J_2$, px: 19, style: "italic")
  txt(25, 230, $J_3$, px: 19, style: "italic")
  ln(60, 150, 600, 150, lw: 0.8)
  ln(60, 190, 600, 190, lw: 0.8)
  ln(60, 230, 600, 230, lw: 0.8)
  rect(120, 142, 220, 158, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  rect(320, 182, 420, 198, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  rect(440, 222, 540, 238, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  arr(150, 140, 150, 112, lw: 0.7, scale: 0.25)
  txt(160, 118, $P(a)$, px: 16, style: "italic")
  arr(340, 140, 340, 112, lw: 0.7, scale: 0.25)
  txt(350, 118, $P(a)$, px: 16, style: "italic")
  txt(390, 160, $V(a)$, px: 16, style: "italic")
  arr(460, 200, 460, 172, lw: 0.7, scale: 0.25)
  txt(470, 178, $V(b)$, px: 16, style: "italic")
  // 底部优先级曲线
  txt(20, 300, [Priority], px: 18)
  txt(20, 326, [of $J_3$], px: 18)
  ln(160, 320, 600, 320, lw: 0.8)
  pl(((160, 460), (240, 460), (240, 400), (380, 400), (380, 440), (460, 440), (460, 380), (600, 380)), stroke: red, lw: 0.9)
  txt(250, 480, [priority does not change], px: 17)
})
