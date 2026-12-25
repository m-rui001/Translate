// 图 6.9 两任务（τ1、τ2）的调度与截止期
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 234 / 1074, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1074, 234, wcm: 14)
  bg()
  let X(t) = 90 + t * 100
  let ys = (80, 160)
  for y in ys { ln(40, y, 1030, y, lw: 0.8) }
  txt(30, 88, $tau_1$, px: 20, style: "italic")
  txt(30, 168, $tau_2$, px: 20, style: "italic")
  // 黄色块
  rect(X(1), 62, X(2), 80, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  rect(X(2), 62, X(5), 80, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  rect(X(7), 62, X(8), 80, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  // 红色块
  rect(X(5), 142, X(6), 160, fill: rgb("#e03030"), stroke: ink, lw: 0.8)
  // 到达箭头
  arr(X(1), 44, X(1), 60, lw: 0.8, scale: 0.3)
  arr(X(5), 44, X(5), 140, lw: 0.8, scale: 0.3)
  // 截止期箭头
  arr(X(3), 100, X(3), 70, lw: 0.6, scale: 0.25)
  arr(X(8), 100, X(8), 70, lw: 0.6, scale: 0.25)
  arr(X(6), 180, X(6), 170, lw: 0.6, scale: 0.25)
  // 时间轴
  arr(40, 200, 1030, 200, lw: 0.9, scale: 0.35)
  txt(1044, 200, $t$, px: 19, style: "italic")
  for t in range(0, 10) {
    ln(X(t), 196, X(t), 204, lw: 0.6)
    txt(X(t), 220, str(t), px: 15)
  }
})
