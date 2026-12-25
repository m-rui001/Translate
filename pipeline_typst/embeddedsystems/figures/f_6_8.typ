// 图 6.8 最早截止期优先（EDF）调度示例
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 423 / 815, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(815, 423, wcm: 14)
  bg()
  let X(t) = 120 + t * 25
  // 顶部表
  let x0 = 400
  let y0 = 12
  let cw = 105
  let rh = 28
  rect(x0, y0, x0 + cw * 4, y0 + rh * 4, fill: white, stroke: ink, lw: 0.8)
  for i in range(1, 4) { ln(x0 + i * cw, y0, x0 + i * cw, y0 + rh * 4, lw: 0.7) }
  for j in range(1, 4) { ln(x0, y0 + j * rh, x0 + cw * 4, y0 + j * rh, lw: 0.7) }
  let tab = (
    ("", "arrival", "duration", "deadline"),
    ("$J_1$", "0", "10", "33"),
    ("$J_2$", "4", "3", "28"),
    ("$J_3$", "5", "10", "29"),
  )
  for j in range(4) {
    for i in range(4) {
      txt(x0 + i * cw + cw / 2, y0 + j * rh + 15, tab.at(j).at(i), px: 15)
    }
  }
  // 计算标注
  txt(430, 150, $l(J_1)=33-15-6=12$, px: 17, style: "italic")
  txt(430, 178, $l(J_2)=29-15-2=12$, px: 17, style: "italic")
  txt(430, 206, $l(J_3)=29-15-2=12$, px: 17, style: "italic")
  // 三条轨迹
  let ys = (190, 280, 360)
  for y in ys { ln(40, y, 800, y, lw: 0.8) }
  txt(20, 198, $J_1$, px: 19, style: "italic")
  txt(20, 288, $J_2$, px: 19, style: "italic")
  txt(20, 368, $J_3$, px: 19, style: "italic")
  // 到达与执行块（黄/绿/蓝）
  rect(X(0), 172, X(4), 190, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  rect(X(15), 172, X(18), 190, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  rect(X(4), 262, X(7), 280, fill: rgb("#8fd18f"), stroke: ink, lw: 0.7)
  rect(X(11), 262, X(14), 280, fill: rgb("#8fd18f"), stroke: ink, lw: 0.7)
  rect(X(7), 342, X(11), 360, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  rect(X(18), 342, X(22), 360, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  rect(X(22), 342, X(24), 360, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  // 底部时隙与方程
  for (t1, t2, lab) in ((0, 4, "[0,4]"), (4, 7, "[4,7]"), (7, 11, "[7,11]"), (11, 14, "[11,14]"), (14, 18, "[14,18]"), (18, 22, "[18,22]"), (22, 24, "[22,24]")) {
    ln(X(t1), 380, X(t1), 400, lw: 0.6)
  }
  txt(150, 404, [$l (J_1) = 33 - 4 - 6 = 23 quad l (J_1) = 33 - 5 - 6 = 22 quad l (J_1) = 33 - 13 - 6 = 14 quad l (J_1) = 33 - 16 - 6 = 11$], px: 15, style: "italic")
  txt(150, 422, [$l (J_2) = 28 - 4 - 3 = 21 quad l (J_2) = 28 - 5 - 2 = 21 quad l (J_2) = 28 - 13 - 2 = 13 quad l (J_2) = 29 - 16 - 1 = 12$], px: 15, style: "italic")
  // 时间轴
  arr(40, 400, 800, 400, lw: 0.8, scale: 0.3)
  txt(808, 396, $t$, px: 18, style: "italic")
})
