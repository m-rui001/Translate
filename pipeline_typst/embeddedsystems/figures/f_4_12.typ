// 图 4.12 嵌套临界区与 P/V 操作（五列时序）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 431 / 614, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(614, 431, wcm: 14)
  bg()
  // 五条轨迹行
  let ys = (60, 130, 200, 270)
  for y in ys { ln(40, y, 590, y, lw: 0.8) }
  // 时间刻度与虚线
  for (x, lab) in ((90, "t1"), (170, "t2"), (250, "t3"), (330, "t4"), (400, "t5")) {
    ln(x, 20, x, 380, lw: 0.5, dash: (2pt, 3pt))
    txt(x, 408, lab, px: 17)
  }
  // 各行临界区
  rect(70, 52, 150, 68, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(110, 86, [a], px: 17)
  rect(180, 52, 260, 68, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(220, 86, [a], px: 17)
  rect(70, 122, 150, 138, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(110, 156, [b], px: 17)
  rect(260, 122, 340, 138, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(300, 156, [c], px: 17)
  rect(200, 192, 280, 208, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(240, 226, [c], px: 17)
  rect(390, 192, 470, 208, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(430, 226, [c], px: 17)
  // P/V 标注
  txt(70, 36, $P(a)$, px: 16, style: "italic")
  txt(180, 36, $V(a)$, px: 16, style: "italic")
  txt(250, 36, $P(b)$, px: 16, style: "italic")
  txt(300, 36, $V(b)$, px: 16, style: "italic")
  txt(350, 36, $P(c)$, px: 16, style: "italic")
  txt(390, 36, $V(c)$, px: 16, style: "italic")
  arr(70, 50, 70, 40, lw: 0.7, scale: 0.25)
  arr(180, 50, 180, 40, lw: 0.7, scale: 0.25)
  arr(250, 50, 250, 40, lw: 0.7, scale: 0.25)
  arr(300, 50, 300, 40, lw: 0.7, scale: 0.25)
  arr(350, 50, 350, 40, lw: 0.7, scale: 0.25)
  arr(390, 50, 390, 40, lw: 0.7, scale: 0.25)
})
