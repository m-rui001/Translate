// 图 3.25 VLIW 指令包与并行执行部件
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 221 / 757, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(757, 221, wcm: 14)
  bg()
  // 顶部 instruction packet
  arr(90, 30, 690, 30, lw: 0.9, both: true, scale: 0.3)
  txt(390, 18, [instruction packet], px: 21)
  let cols = (
    (48, "instruction 1", rgb("#f8c8c8")),
    (200, "instruction 2", rgb("#fdf3c8")),
    (352, "instruction 3", rgb("#fdf3c8")),
    (504, "instruction 4", rgb("#fdf3c8")),
  )
  for c in cols {
    rect(c.at(0), 50, c.at(0) + 145, 96, fill: c.at(2), stroke: ink, lw: 0.8)
    txt(c.at(0) + 72, 73, c.at(1), px: 20)
  }
  // 执行部件
  let units = (
    (48, "floating\npoint unit", rgb("#e8d8f0")),
    (200, "integer\nunit", rgb("#fdf3c8")),
    (352, "integer\nunit", rgb("#fdf3c8")),
    (504, "load/store\nunit", rgb("#cfe2f3")),
  )
  for c in units {
    rect(c.at(0), 142, c.at(0) + 145, 206, fill: c.at(2), stroke: ink, lw: 0.8)
    txt(c.at(0) + 72, 174, c.at(1), px: 20)
    arr(c.at(0) + 72, 96, c.at(0) + 72, 140, lw: 0.8, scale: 0.3)
  }
})
