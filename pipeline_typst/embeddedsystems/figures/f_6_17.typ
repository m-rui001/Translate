// 图 6.17 τ1 与 τ2 的截断/周期调度
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 181 / 1074, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1074, 181, wcm: 14)
  bg()
  let X(t) = 80 + t * 38
  for y in (50, 100) { ln(36, y, 1020, y, lw: 0.8) }
  txt(26, 54, $tau_1$, px: 18, style: "italic")
  txt(26, 104, $tau_2$, px: 18, style: "italic")
  // τ1 黄色小段
  for t in (1, 5, 9, 13, 17, 21) {
    rect(X(t), 32, X(t) + 34, 50, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  }
  // τ2 绿色小段
  for t in (3, 7, 11, 15, 19, 23) {
    rect(X(t), 82, X(t) + 34, 100, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
  }
  for t in (4, 8, 12, 16, 20, 24) {
    arr(X(t), 30, X(t), 16, lw: 0.6, scale: 0.22)
  }
  arr(36, 150, 1020, 150, lw: 0.9, scale: 0.35)
  txt(1036, 150, $t$, px: 18, style: "italic")
  for t in range(0, 25, step: 2) {
    ln(X(t), 146, X(t), 154, lw: 0.6)
    txt(X(t), 172, str(t), px: 14)
  }
})
