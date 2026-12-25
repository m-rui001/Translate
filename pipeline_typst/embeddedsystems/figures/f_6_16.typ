// 图 6.16 τ1 与其开销叠加后的调度（green/blue）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 335 / 1088, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1088, 335, wcm: 14)
  bg()
  let X(t) = 70 + t * 33
  let ys = (60, 150, 240)
  for y in ys { ln(36, y, 1040, y, lw: 0.8) }
  txt(22, 64, $tau_1$, px: 18, style: "italic")
  txt(18, 154, $tau_1^(o l)$, px: 17, style: "italic")
  txt(14, 244, $tau_1^(o l)'$, px: 17, style: "italic")
  // 第一行：绿色块
  for t in (1, 12, 26) {
    rect(X(t), 42, X(t) + 180, 60, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
  }
  // 第二行：黄色块与箭头
  for t in (2, 13, 27) {
    rect(X(t), 152, X(t) + 60, 170, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
    arr(X(t) + 60, 140, X(t) + 60, 100, lw: 0.6, scale: 0.22)
  }
  // 第三行：绿色块 + 蓝色块
  for (t, w, col) in ((1, 150, rgb("#2ca02c")), (5, 90, rgb("#7fb3d5")), (12, 150, rgb("#2ca02c")), (17, 90, rgb("#7fb3d5")), (26, 150, rgb("#2ca02c"))) {
    rect(X(t), 242, X(t) + w, 260, fill: col, stroke: ink, lw: 0.7)
  }
  // 截止期箭头
  for t in (8, 20, 33) {
    arr(X(t), 70, X(t), 40, lw: 0.6, scale: 0.22)
  }
  arr(36, 290, 1040, 290, lw: 0.9, scale: 0.35)
  txt(1052, 290, $t$, px: 18, style: "italic")
})
