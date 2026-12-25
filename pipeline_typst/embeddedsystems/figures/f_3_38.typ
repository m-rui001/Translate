// 图 3.38 FPGA 典型资源列与 LUT 单元
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 593 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 593, wcm: 14)
  bg()
  let green = rgb("#d5e8d4")
  let pink = rgb("#f8c8c8")
  let yl = rgb("#fdf3c8")
  let bl = rgb("#cfe2f3")
  // 六列资源
  let cols = (
    (16, 88, "Transceivers", green),
    (96, 150, "CLB", yl),
    (158, 225, "DSP Block RAM", yl),
    (233, 300, "IO, Clocking,\nMemory Interface\nLogic", bl),
    (308, 360, "CLB", yl),
    (368, 435, "DSP Block RAM", yl),
  )
  for c in cols {
    rect(c.at(0), 8, c.at(1), 380, fill: c.at(3), stroke: ink, lw: 0.9)
    txt((c.at(0) + c.at(1)) / 2, 194, c.at(2), px: 20, angle: 90deg)
  }
  // 右侧两列：Transceivers 与 Memory Interface Logic
  rect(443, 8, 520, 380, fill: bl, stroke: ink, lw: 0.9)
  txt(481, 194, [IO, Clocking,\nMemory Interface\nLogic], px: 20, angle: 90deg)
  rect(528, 8, 640, 380, fill: green, stroke: ink, lw: 0.9)
  txt(584, 194, [Transceivers], px: 20, angle: 90deg)

  // 底部 LUT 逻辑图
  box(20, 410, 80, 470, [LUT], px: 19, fill: bl)
  arr(0, 440, 18, 440, lw: 0.8, scale: 0.35)
  txt(10, 424, [6], px: 17)
  pl(((80, 440), (110, 440), (110, 500), (140, 500)), lw: 0.8)
  // 多路器梯形
  pl(((140, 480), (200, 480), (185, 520), (155, 520)), close: true, stroke: ink, lw: 0.8)
  ln(150, 520, 150, 550, lw: 0.8)
  ln(190, 520, 190, 550, lw: 0.8)
  ln(130, 550, 210, 550, lw: 0.8)
  txt(170, 562, [FF], px: 19)
  // 竖直输出箭头
  arr(360, 550, 360, 430, lw: 0.8, scale: 0.35)
  pl(((360, 550), (210, 550)), lw: 0.8)
})
