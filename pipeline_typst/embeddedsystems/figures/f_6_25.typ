// 图 6.25 三任务周期调度（另一相位/周期配置）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 356 / 970, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(970, 356, wcm: 14)
  bg()
  let X(t) = 80 + t * 52
  for (y, lab) in ((70, $tau_1$), (150, $tau_2$), (230, $tau_3$)) {
    ln(36, y + 20, 900, y + 20, lw: 0.8)
    txt(26, y + 16, lab, px: 19, style: "italic")
  }
  for t in (0, 3, 6, 9, 12, 15) {
    rect(X(t), 52, X(t) + 76, 70, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  }
  for t in (1, 5, 9, 13) {
    rect(X(t), 132, X(t) + 90, 150, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
  }
  for t in (2, 6, 10, 14) {
    rect(X(t), 212, X(t) + 110, 230, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  }
  for t in (3, 6, 9, 12, 15) {
    arr(X(t), 52, X(t), 40, lw: 0.6, scale: 0.2)
  }
  for t in (5, 9, 13) {
    arr(X(t), 132, X(t), 120, lw: 0.6, scale: 0.2)
  }
  arr(36, 300, 900, 300, lw: 0.9, scale: 0.35)
  txt(910, 300, $t$, px: 18, style: "italic")
  for t in range(0, 18, step: 2) {
    ln(X(t), 296, X(t), 304, lw: 0.6)
    txt(X(t), 322, str(t), px: 15)
  }
})
