// 图 3.50 采样、A/D、处理与 D/A 的信号链
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 146 / 553, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(553, 146, wcm: 14)
  bg()
  box(8, 14, 92, 92, [Sample-\n& hold], px: 18)
  box(146, 14, 230, 92, [A/D-\nconv.], px: 18)
  box(284, 14, 390, 92, [proces-\nsing], px: 18)
  box(444, 14, 540, 92, [D/A-\nconv.], px: 18)
  txt(112, 24, $g(t)$, px: 19, style: "italic")
  txt(250, 24, $h(t)$, px: 19, style: "italic")
  txt(405, 24, $w(t)$, px: 19, style: "italic")
  txt(556, 24, $x(t)$, px: 19, style: "italic")
  arr(92, 54, 144, 54, lw: 0.9, scale: 0.3)
  arr(230, 54, 282, 54, lw: 0.9, scale: 0.3)
  arr(390, 54, 442, 54, lw: 0.9, scale: 0.3)
  // 底部地线
  ln(8, 118, 550, 118, lw: 0.9)
  for x in (40, 180, 330, 490) {
    ln(x, 100, x, 118, lw: 0.7)
  }
})
