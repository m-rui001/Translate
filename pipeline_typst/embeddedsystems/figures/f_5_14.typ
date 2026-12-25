// 图 5.14 估计次数 e 与 WCET/BCET 的上下界（γ^u、γ^l）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 324 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 324, wcm: 12)
  bg()
  arr(60, 290, 480, 290, lw: 0.9, scale: 0.35)
  arr(60, 290, 60, 20, lw: 0.9, scale: 0.35)
  txt(488, 298, $e$, px: 21, style: "italic")
  // 纵轴刻度 4,8,12,16
  for (y, lab) in ((260, "4"), (190, "8"), (120, "12"), (50, "16")) {
    txt(42, y, lab, px: 17)
  }
  for (x, lab) in ((150, "1"), (280, "2"), (410, "3")) {
    txt(x, 310, lab, px: 17)
  }
  txt(150, 60, [WCET=4], px: 20)
  txt(150, 86, [BCET=3], px: 20)
  // 蓝线 γ^u 与红线 γ^l
  pl(((70, 280), (480, 40)), stroke: blue, lw: 1.1)
  pl(((70, 280), (480, 100)), stroke: red, lw: 1.1, dash: (5pt, 3pt))
  for x in (150, 280, 410) {
    circ(x, 280 - (x - 70) * 240 / 410, 4, fill: blue, stroke: none)
    circ(x, 280 - (x - 70) * 180 / 410, 4, fill: red, stroke: none)
  }
  txt(300, 80, $gamma^u$, px: 21, style: "italic")
  txt(330, 160, $gamma^l$, px: 21, style: "italic")
})
