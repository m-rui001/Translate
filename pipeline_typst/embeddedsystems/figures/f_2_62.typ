// 图 2.62 七态抽象：'X'、'0'/'1'、'W'、'L'/'H'、'Z'
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 9cm, height: 9cm * 311 / 168, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(168, 311, wcm: 9)
  bg()
  let c = rgb("#2b4fa8")
  txt(84, 24, ['X'], px: 22)
  txt(44, 100, ['0'], px: 22)
  txt(124, 100, ['1'], px: 22)
  txt(84, 160, ['W'], px: 22)
  txt(44, 222, ['L'], px: 22)
  txt(124, 222, ['H'], px: 22)
  txt(84, 290, ['Z'], px: 22)
  arr(74, 38, 48, 84, col: c, lw: 0.9, scale: 0.35)
  arr(94, 38, 120, 84, col: c, lw: 0.9, scale: 0.35)
  arr(48, 116, 74, 144, col: c, lw: 0.9, scale: 0.35)
  arr(120, 116, 94, 144, col: c, lw: 0.9, scale: 0.35)
  arr(74, 176, 48, 206, col: c, lw: 0.9, scale: 0.35)
  arr(94, 176, 120, 206, col: c, lw: 0.9, scale: 0.35)
  arr(48, 238, 72, 274, col: c, lw: 0.9, scale: 0.35)
  arr(120, 238, 96, 274, col: c, lw: 0.9, scale: 0.35)
  // 右侧分组括号
  pl(((146, 86), (160, 86), (160, 114), (146, 114)), stroke: c, lw: 1.0)
  pl(((146, 146), (160, 146), (160, 176), (146, 176)), stroke: c, lw: 1.0)
  pl(((146, 208), (160, 208), (160, 238), (146, 238)), stroke: c, lw: 1.0)
  pl(((146, 274), (160, 274), (160, 304), (146, 304)), stroke: c, lw: 1.0)
})
