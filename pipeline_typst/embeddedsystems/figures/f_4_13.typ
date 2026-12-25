// 图 4.13 嵌套临界区（带阻断箭头）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 437 / 614, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(614, 437, wcm: 14)
  bg()
  let ys = (70, 140, 210, 280)
  for y in ys { ln(40, y, 590, y, lw: 0.8) }
  for (x, lab) in ((110, "t1"), (190, "t2"), (270, "t3"), (350, "t4"), (430, "t5")) {
    ln(x, 20, x, 390, lw: 0.5, dash: (2pt, 3pt))
    txt(x, 418, lab, px: 17)
  }
  rect(90, 62, 190, 78, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(140, 96, [a], px: 17)
  rect(200, 132, 300, 148, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(250, 166, [b], px: 17)
  rect(430, 202, 520, 218, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7); txt(475, 236, [c], px: 17)
  txt(90, 42, $P(a)$, px: 16, style: "italic")
  txt(170, 42, $V(a)$, px: 16, style: "italic")
  txt(230, 42, $P(b)$, px: 16, style: "italic")
  txt(300, 42, $V(b)$, px: 16, style: "italic")
  txt(380, 42, $P(c)$, px: 16, style: "italic")
  txt(440, 42, $V(c)$, px: 16, style: "italic")
  for x in (90, 170, 230, 300, 380, 440) {
    arr(x, 60, x, 44, lw: 0.7, scale: 0.25)
  }
})
