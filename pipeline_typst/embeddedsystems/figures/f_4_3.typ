// 图 4.3 实时操作系统中的标准 OS 层与实时内核
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 141 / 685, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(685, 141, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let yl = rgb("#fdf3c8")
  let bl = rgb("#cfe2f3")
  let green = rgb("#d5e8d4")
  // 四个顶层进程/中间件框
  box(8, 10, 180, 56, [real-time\nprocess 1], px: 19, fill: pink)
  box(180, 10, 352, 56, [real-time\nprocess 2], px: 19, fill: pink)
  box(352, 10, 520, 56, [non-real-time\nprocess 1], px: 19, fill: yl)
  box(520, 10, 678, 56, [non-real-time\nprocess 2], px: 19, fill: yl)
  // 驱动与标准 OS
  box(8, 56, 94, 90, [device driver], px: 17, fill: green)
  box(94, 56, 180, 90, [device driver], px: 17, fill: green)
  box(180, 56, 352, 90, [Standard OS], px: 20, fill: bl)
  // 实时内核
  box(8, 90, 678, 132, [real-time kernel], px: 21, fill: bl)
})
