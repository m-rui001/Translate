// 图 6.14 两任务（τ1、τ2）的周期性调度时序
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 249 / 1062, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1062, 249, wcm: 14)
  bg()
  let X(t) = 70 + t * 39
  let ys = (80, 140)
  for y in ys { ln(36, y, 1020, y, lw: 0.8) }
  txt(28, 84, $tau_1$, px: 18, style: "italic")
  txt(28, 144, $tau_2$, px: 18, style: "italic")
  // τ1 黄色块
  for t in (1, 5, 9, 15, 19) {
    rect(X(t), 62, X(t) + 58, 80, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  }
  // τ2 绿色块
  for t in (3, 7, 11, 17, 21) {
    rect(X(t), 122, X(t) + 40, 140, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
  }
  // 截止期箭头
  for t in (4, 8, 12, 18, 22) {
    arr(X(t), 60, X(t), 44, lw: 0.6, scale: 0.22)
  }
  // 时间轴
  arr(36, 200, 1020, 200, lw: 0.9, scale: 0.35)
  txt(1034, 200, $t$, px: 18, style: "italic")
  for t in range(0, 25, step: 2) {
    ln(X(t), 196, X(t), 204, lw: 0.6)
    txt(X(t), 222, str(t), px: 14)
  }
})
