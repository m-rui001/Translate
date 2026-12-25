// 图 6.23 两种调度方案对比（左/右）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 326 / 1111, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1111, 326, wcm: 14)
  bg()
  let panel(x0, pattern) = {
    let X(t) = x0 + 50 + t * 32
    for (y, lab) in ((60, $tau_1$), (130, $tau_2$), (200, $tau_3$)) {
      ln(x0, y + 20, x0 + 420, y + 20, lw: 0.8)
      txt(x0 + 18, y + 16, lab, px: 17, style: "italic")
    }
    for t in pattern.at(0) {
      rect(X(t), 42, X(t) + 55, 60, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
    }
    for t in pattern.at(1) {
      rect(X(t), 112, X(t) + 55, 130, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
    }
    for t in pattern.at(2) {
      rect(X(t), 182, X(t) + 55, 200, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
    }
    arr(x0, 260, x0 + 420, 260, lw: 0.8, scale: 0.3)
    txt(x0 + 430, 260, $t$, px: 17, style: "italic")
    for t in range(0, 7) {
      txt(X(t), 278, str(t), px: 14)
    }
  }
  panel(10, ((0, 2, 3), (0, 4), (1.5, 5)))
  panel(560, ((1, 4), (1, 4), (0, 5)))
  // 周期边界的双向竖箭头（调度检查点）
  for x0 in (10, 560) {
    for t in (0, 3, 6) {
      let x = x0 + 50 + t * 32
      arr(x, 50, x, 30, lw: 0.7, both: true, scale: 0.2)
      arr(x, 120, x, 100, lw: 0.7, both: true, scale: 0.2)
      arr(x, 190, x, 170, lw: 0.7, both: true, scale: 0.2)
    }
  }
})
