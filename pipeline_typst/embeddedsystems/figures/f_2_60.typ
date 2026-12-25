// 图 2.60 四态抽象：'X' → '0'/'1' → 'Z'
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 8cm, height: 8cm * 191 / 132, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(132, 191, wcm: 8)
  bg()
  let c = rgb("#2b4fa8")
  txt(66, 28, ['X'], px: 26)
  txt(28, 100, ['0'], px: 26)
  txt(102, 100, ['1'], px: 26)
  txt(66, 162, ['Z'], px: 26)
  arr(56, 44, 34, 82, col: c, lw: 0.9, scale: 0.35)
  arr(76, 44, 98, 82, col: c, lw: 0.9, scale: 0.35)
  arr(34, 118, 56, 146, col: c, lw: 0.9, scale: 0.35)
  arr(98, 118, 76, 146, col: c, lw: 0.9, scale: 0.35)
})
