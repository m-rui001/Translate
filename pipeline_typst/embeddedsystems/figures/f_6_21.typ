// 图 6.21 三任务 J1/J2/J3 的释放与截止时间
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 252 / 343, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(343, 252, wcm: 12)
  bg()
  let X(t) = 60 + t * 65
  for (y, lab) in ((50, $J_1$), (120, $J_2$), (190, $J_3$)) {
    ln(40, y + 20, 320, y + 20, lw: 0.8)
    txt(30, y + 16, lab, px: 20, style: "italic")
  }
  // J1 黄色块：0-1 与 2-4
  rect(X(0.1), 50, X(0.9), 70, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  rect(X(2.0), 50, X(3.8), 70, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  // J2 绿色块：0-2
  rect(X(0.1), 120, X(2.0), 140, fill: rgb("#2ca02c"), stroke: ink, lw: 0.8)
  // J3 蓝色块：1-3
  rect(X(1.0), 190, X(3.0), 210, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.8)
  // 箭头：释放/截止
  arr(30, 50, 30, 40, lw: 0.7, scale: 0.25)
  arr(X(3), 34, X(3), 24, lw: 0.7, scale: 0.25)
  arr(X(2), 100, X(2), 90, lw: 0.7, scale: 0.25)
  arr(X(3), 170, X(3), 160, lw: 0.7, scale: 0.25)
  // 时间轴
  arr(40, 232, 330, 232, lw: 0.9, scale: 0.35)
  txt(340, 232, $t$, px: 19, style: "italic")
  for t in range(0, 5) {
    txt(X(t), 248, str(t), px: 17)
  }
})
