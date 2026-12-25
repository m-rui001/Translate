// 图 7.12 带存储层次描述的编译器流程
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 245 / 668, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(668, 245, wcm: 14)
  bg()
  box(12, 12, 130, 54, [Source\ncode], px: 17)
  box(170, 12, 340, 54, [Pre-pass\noptimizations], px: 17)
  box(380, 12, 530, 54, [(ARM- or gcc)\ncompiler], px: 17)
  box(570, 12, 652, 54, [Target\ncode], px: 17)
  arr(130, 33, 168, 33, lw: 0.8, scale: 0.3)
  arr(340, 33, 378, 33, lw: 0.8, scale: 0.3)
  arr(530, 33, 568, 33, lw: 0.8, scale: 0.3)
  box(170, 118, 340, 190, [Memory hierarchy\ndescription\n(e.g. SPM size)], px: 16)
  arr(255, 118, 255, 56, lw: 0.8, scale: 0.3)
})
