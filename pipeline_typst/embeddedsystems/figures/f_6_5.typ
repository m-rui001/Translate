// 图 6.5 多任务周期调度（到达时间表与甘特图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 279 / 1111, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1111, 279, wcm: 14)
  bg()
  let X(t) = 70 + t * 32
  // 顶部到达时间表
  let x0 = 470
  let y0 = 8
  let cw = 70
  let rh = 22
  rect(x0, y0, x0 + cw * 4, y0 + rh * 4, fill: white, stroke: ink, lw: 0.8)
  for i in range(1, 4) { ln(x0 + i * cw, y0, x0 + i * cw, y0 + rh * 4, lw: 0.7) }
  for j in range(1, 4) { ln(x0, y0 + j * rh, x0 + cw * 4, y0 + j * rh, lw: 0.7) }
  let tab = (
    ("", "arrival", "deadline", "WCET"),
    ("$J_1$", "0", "10", "10"),
    ("$J_2$", "3", "26", "15"),
    ("$J_3$", "5", "29", "10"),
  )
  for j in range(4) {
    for i in range(4) {
      txt(x0 + i * cw + cw / 2, y0 + j * rh + 12, tab.at(j).at(i), px: 14)
    }
  }
  // 三条轨迹
  let ys = (72, 128, 184)
  for y in ys { ln(20, y, 1085, y, lw: 0.8) }
  txt(20, 80, $J_1$, px: 17, style: "italic")
  txt(20, 136, $J_2$, px: 17, style: "italic")
  txt(20, 192, $J_3$, px: 17, style: "italic")
  // 到达箭头
  txt(20, 46, [arrivals], px: 17)
  for (t, y) in ((1, 72), (4, 128), (8, 184)) {
    arr(X(t), 54, X(t), y - 8, lw: 0.8, scale: 0.3)
  }
  // J1 执行块（黄）0-2 与 12-24
  rect(X(0), 54, X(2), 72, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  rect(X(12), 54, X(20), 72, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  // J2 蓝块
  rect(X(4), 112, X(8), 128, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  rect(X(8), 112, X(11), 128, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  // J3 绿块
  rect(X(8), 166, X(11), 184, fill: rgb("#8fd18f"), stroke: ink, lw: 0.7)
  rect(X(11), 166, X(18), 184, fill: rgb("#8fd18f"), stroke: ink, lw: 0.7)
  // 时间轴
  arr(20, 240, 1085, 240, lw: 0.9, scale: 0.35)
  txt(1100, 244, $t$, px: 18, style: "italic")
  for t in range(0, 33, step: 2) {
    ln(X(t), 236, X(t), 244, lw: 0.6)
    if calc.rem(t, 4) == 0 { txt(X(t), 260, str(t), px: 14) }
  }
})
