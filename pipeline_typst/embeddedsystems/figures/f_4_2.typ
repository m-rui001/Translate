// 图 4.2 标准操作系统层结构（两种设备驱动组织方式）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 160 / 745, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(745, 160, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let yl = rgb("#fdf3c8")
  let bl = rgb("#cfe2f3")
  let green = rgb("#d5e8d4")
  // 左：设备驱动在 OS 内核之外
  rect(8, 12, 350, 150, fill: white, stroke: ink, lw: 0.9)
  box(8, 12, 350, 46, [application software], px: 20, fill: pink)
  box(8, 46, 350, 80, [middleware], px: 20, fill: pink)
  box(8, 80, 175, 114, [device driver], px: 19, fill: green)
  box(175, 80, 350, 114, [device driver], px: 19, fill: green)
  box(8, 114, 350, 150, [OS kernel], px: 20, fill: bl)
  // 右：两层驱动分别位于 OS 和内核
  rect(380, 12, 738, 150, fill: white, stroke: ink, lw: 0.9)
  box(380, 12, 738, 46, [application software], px: 20, fill: pink)
  box(380, 46, 738, 80, [middleware], px: 20, fill: pink)
  box(380, 80, 738, 114, [OS kernel], px: 20, fill: bl)
  box(380, 114, 562, 150, [device driver], px: 19, fill: green)
  box(562, 114, 738, 150, [device driver], px: 19, fill: green)
})
