// 图 6.7 抢占式调度的优先级反转示例
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 313 / 1061, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1061, 313, wcm: 14)
  bg()
  let X(t) = 60 + t * 62
  let ys = (90, 154, 218)
  for y in ys { ln(20, y, 1040, y, lw: 0.8) }
  txt(16, 98, $J_1$, px: 20, style: "italic")
  txt(16, 162, $J_2$, px: 20, style: "italic")
  txt(16, 226, $J_3$, px: 20, style: "italic")
  txt(480, 34, $S(t_E)=2$, px: 19, style: "italic")
  // 执行块
  rect(X(1), 72, 80, 90, fill: white, stroke: ink, lw: 0.7)
  rect(X(3), 72, X(7), 90, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  rect(X(7), 72, X(11), 90, fill: white, stroke: ink, lw: 0.7)
  rect(X(2), 136, X(4), 154, fill: rgb("#222222"), stroke: ink, lw: 0.7)
  rect(X(4), 136, X(7), 154, fill: white, stroke: ink, lw: 0.7)
  rect(X(8), 136, X(11), 154, fill: white, stroke: ink, lw: 0.7)
  rect(X(9), 200, X(11), 218, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  ln(X(4), 40, X(4), 250, lw: 0.8, dash: (4pt, 3pt))
  txt(X(4), 268, [t=4], px: 18, style: "italic")
  arr(20, 250, 1040, 250, lw: 0.9, scale: 0.35)
  txt(1052, 250, $t$, px: 19, style: "italic")
  for t in range(0, 12) {
    ln(X(t), 246, X(t), 254, lw: 0.6)
    txt(X(t), 272, str(t), px: 15)
  }
})
