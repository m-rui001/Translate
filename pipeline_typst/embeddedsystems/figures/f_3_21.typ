// 图 3.21 混合信号处理链路（抗混叠、采样保持、A/D、处理）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 143 / 575, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(575, 143, wcm: 14)
  bg()
  box(8, 30, 120, 82, [anti-\naliasing], px: 19)
  box(160, 30, 280, 82, [Sample-\n& hold], px: 19)
  box(322, 30, 430, 82, [A/D-\nconv.], px: 19)
  box(478, 30, 568, 82, [proces-\nsing], px: 19)
  arr(120, 56, 158, 56, lw: 0.9, scale: 0.3)
  arr(280, 56, 320, 56, lw: 0.9, scale: 0.3)
  arr(430, 56, 476, 56, lw: 0.9, scale: 0.3)
  txt(138, 32, $e(t)$, px: 20, style: "italic")
  txt(300, 32, $g(t)$, px: 20, style: "italic")
  txt(452, 32, $h(t)$, px: 20, style: "italic")
  txt(566, 32, $w(t)$, px: 20, style: "italic")
  // 底部地线
  ln(8, 112, 568, 112, lw: 0.9)
  for x in (30, 100, 175, 270, 340, 420, 500, 560) {
    ln(x, 112, x, 126, lw: 0.8)
    ln(x - 10, 126, x + 10, 126, lw: 0.8)
  }
})
