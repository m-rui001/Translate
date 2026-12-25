// 图 4.5 信号量 P/V 操作的临界区与阻塞时序
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 583 / 685, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(685, 583, wcm: 14)
  bg()
  // 图例（下方）
  let legend(y) = {
    rect(100, y, 180, y + 14, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
    txt(190, y + 7, [normal execution], px: 16, anchor: "west")
    rect(390, y, 470, y + 14, fill: white, stroke: ink, lw: 0.7)
    txt(480, y + 7, [critical section], px: 16, anchor: "west")
  }
  // —— 上板 ——
  txt(30, 80, $J_1$, px: 20, style: "italic")
  txt(30, 190, $J_2$, px: 20, style: "italic")
  ln(60, 100, 640, 100, lw: 0.9)
  ln(60, 210, 640, 210, lw: 0.9)
  // J1 执行与临界区
  ln(60, 84, 160, 84, lw: 0.8)
  pl(((160, 84), (160, 100)), lw: 0.8)
  arr(160, 100, 160, 68, lw: 0.8, scale: 0.3)
  txt(160, 56, $P(S)$, px: 17, style: "italic")
  pl(((160, 84), (160, 100)), lw: 0.8)
  rect(160, 74, 250, 94, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.8)
  ln(250, 94, 340, 94, lw: 0.8)
  pl(((340, 84), (340, 100)), lw: 0.8)
  arr(340, 100, 340, 68, lw: 0.8, scale: 0.3)
  txt(360, 64, $V(S)$, px: 17, style: "italic")
  ln(340, 84, 520, 84, lw: 0.8)
  txt(180, 130, [block], px: 16)
  txt(320, 130, $J_1$, px: 17, style: "italic")
  // J2 执行
  ln(60, 194, 110, 194, lw: 0.8)
  pl(((110, 194), (110, 210)), lw: 0.8)
  arr(110, 210, 110, 178, lw: 0.8, scale: 0.3)
  txt(110, 166, $P(S)$, px: 17, style: "italic")
  ln(110, 194, 200, 194, lw: 0.8)
  rect(200, 180, 300, 200, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.8)
  ln(300, 194, 380, 194, lw: 0.8)
  arr(380, 210, 380, 178, lw: 0.8, scale: 0.3)
  txt(390, 166, $V(S)$, px: 17, style: "italic")
  ln(380, 194, 520, 194, lw: 0.8)
  // 时间轴
  for (x, lab) in ((110, "0"), (200, "1"), (290, "2"), (380, "3"), (470, "4"), (560, "5"), (640, "6")) {
    txt(x, 240, lab, px: 17)
  }
  txt(660, 236, $t$, px: 19, style: "italic")
  legend(280)

  // —— 下板 ——
  txt(25, 370, $J_1$, px: 19, style: "italic")
  txt(25, 430, $J_2$, px: 19, style: "italic")
  txt(25, 490, $J_3$, px: 19, style: "italic")
  ln(60, 380, 640, 380, lw: 0.9)
  ln(60, 440, 640, 440, lw: 0.9)
  ln(60, 500, 640, 500, lw: 0.9)
  // J1
  ln(60, 364, 140, 364, lw: 0.8)
  arr(140, 380, 140, 348, lw: 0.8, scale: 0.3)
  txt(140, 336, [$P(S)$ sleep], px: 16, style: "italic")
  rect(150, 354, 400, 374, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.8)
  ln(400, 364, 520, 364, lw: 0.8)
  txt(470, 340, [resume], px: 16)
  // J2
  rect(60, 424, 220, 444, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.8)
  ln(220, 434, 520, 434, lw: 0.8)
  // J3
  ln(60, 484, 300, 484, lw: 0.8)
  txt(220, 464, $P(S)$, px: 17, style: "italic")
  ln(300, 484, 520, 484, lw: 0.8)
  txt(380, 464, $V(S)$, px: 17, style: "italic")
  arr(140, 380, 300, 500, lw: 0.7, scale: 0.25, dash: (3pt, 2pt))
  txt(240, 520, [blocking], px: 17)
  legend(550)
})
