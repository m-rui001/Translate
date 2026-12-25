// 图 7.13 基本块树与基本块序列集合
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 216 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 216, wcm: 12)
  bg()
  // 二叉树 BB1 -> BB2, BB3
  circ(110, 34, 26, fill: white, lw: 0.9); txt(110, 34, [BB1], px: 19)
  circ(58, 128, 26, fill: white, lw: 0.9); txt(58, 128, [BB2], px: 19)
  circ(166, 128, 26, fill: white, lw: 0.9); txt(166, 128, [BB3], px: 19)
  arr(94, 52, 68, 104, lw: 0.8, scale: 0.3)
  arr(126, 52, 156, 104, lw: 0.8, scale: 0.3)
  arr(52, 154, 44, 190, lw: 0.8, scale: 0.3)
  arr(172, 154, 180, 190, lw: 0.8, scale: 0.3)
  // 右侧序列集合
  txt(250, 44, [Multi basic blocks:], px: 21)
  txt(250, 84, [{BB1, BB2, BB3}], px: 20)
  txt(250, 122, [{BB1, BB2}], px: 20)
  txt(250, 160, [{BB1, BB3}], px: 20)
})
