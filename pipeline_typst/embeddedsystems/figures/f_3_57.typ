// 图 3.57 完整信号处理链：A/D、处理、D/A 与滤波器
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 158 / 528, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(528, 158, wcm: 14)
  bg()
  box(8, 14, 96, 88, [A/D-\nconv.], px: 18)
  box(150, 14, 264, 88, [proces-\nsing], px: 18)
  box(322, 14, 410, 88, [D/A-\nconv.], px: 18)
  box(452, 14, 520, 88, [filter], px: 18)
  arr(96, 52, 148, 52, lw: 0.9, scale: 0.3)
  arr(264, 52, 320, 52, lw: 0.9, scale: 0.3)
  arr(410, 52, 450, 52, lw: 0.9, scale: 0.3)
  txt(122, 24, $w(t)$, px: 19, style: "italic")
  txt(292, 24, $x(t)$, px: 19, style: "italic")
  txt(432, 24, $y(t)$, px: 19, style: "italic")
  // 地线
  ln(0, 86, 520, 86, lw: 0.9)
  for x in (50, 210, 370, 486) {
    ln(x, 86, x, 108, lw: 0.7)
  }
})
