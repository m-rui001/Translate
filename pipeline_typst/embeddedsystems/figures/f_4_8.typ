// 图 4.8 任务优先级与 P/V 同步（优先级不变情形）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 395 / 626, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(626, 395, wcm: 14)
  bg()
  // 顶部标注与图例
  txt(40, 26, $P(S)$, px: 18, style: "italic")
  txt(360, 26, $V(S)$, px: 18, style: "italic")
  rect(20, 48, 100, 62, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  txt(110, 55, [normal execution], px: 16, anchor: "west")
  rect(300, 48, 380, 62, fill: white, stroke: ink, lw: 0.7)
  txt(390, 55, [critical section], px: 16, anchor: "west")
  // 三条轨迹
  let ys = (120, 180, 260)
  for y in ys { ln(20, y, 600, y, lw: 0.8) }
  rect(80, 112, 200, 128, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  rect(260, 172, 380, 188, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  rect(400, 252, 520, 268, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  arr(100, 112, 100, 88, lw: 0.7, scale: 0.25)
  txt(110, 92, $P(a)$, px: 16, style: "italic")
  arr(140, 112, 140, 88, lw: 0.7, scale: 0.25)
  txt(150, 92, $P(b)$, px: 16, style: "italic")
  arr(300, 172, 300, 148, lw: 0.7, scale: 0.25)
  txt(310, 152, $V(b)$, px: 16, style: "italic")
  arr(330, 172, 330, 148, lw: 0.7, scale: 0.25)
  txt(340, 152, $V(a)$, px: 16, style: "italic")
  arr(430, 252, 430, 228, lw: 0.7, scale: 0.25)
  txt(440, 232, $P(b)$, px: 16, style: "italic")
  // 优先级
  txt(20, 320, [Priority], px: 18)
  txt(20, 346, [of $J_3$], px: 18)
  ln(160, 340, 600, 340, lw: 0.8)
  pl(((160, 370), (300, 370), (300, 400), (420, 400), (420, 370), (600, 370)), stroke: red, lw: 0.9)
  txt(440, 386, [priority does not change], px: 16)
})
