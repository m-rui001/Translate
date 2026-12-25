// 图 6.6 抢占/非抢占调度与优先级分配（t=4 时刻）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 301 / 1061, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1061, 301, wcm: 14)
  bg()
  let X(t) = 60 + t * 62
  let ys = (84, 148, 212)
  for y in ys { ln(20, y, 1040, y, lw: 0.8) }
  txt(16, 92, $J_1$, px: 20, style: "italic")
  txt(16, 156, $J_2$, px: 20, style: "italic")
  txt(16, 220, $J_3$, px: 20, style: "italic")
  // 条件标注
  txt(120, 32, $S(t)=3$, px: 19, style: "italic")
  txt(320, 32, $E(t)=2$, px: 19, style: "italic")
  txt(500, 32, $t_E=5$, px: 19, style: "italic")
  txt(760, 32, $S(t_E)=2$, px: 19, style: "italic")
  // 执行块
  rect(X(1), 66, 80, 84, fill: white, stroke: ink, lw: 0.7)
  rect(X(5), 66, X(7), 84, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  rect(X(7), 66, X(11), 84, fill: white, stroke: ink, lw: 0.7)
  rect(X(2), 130, X(4), 148, fill: rgb("#222222"), stroke: ink, lw: 0.7)
  rect(X(4), 130, X(7), 148, fill: white, stroke: ink, lw: 0.7)
  rect(X(8), 130, X(11), 148, fill: white, stroke: ink, lw: 0.7)
  rect(X(9), 194, X(11), 212, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  // t=4 标记
  ln(X(4), 40, X(4), 240, lw: 0.8, dash: (4pt, 3pt))
  txt(X(4), 258, [t=4], px: 18, style: "italic")
  // 时间轴
  arr(20, 240, 1040, 240, lw: 0.9, scale: 0.35)
  txt(1052, 240, $t$, px: 19, style: "italic")
  for t in range(0, 12) {
    ln(X(t), 236, X(t), 244, lw: 0.6)
    txt(X(t), 260, str(t), px: 15)
  }
})
