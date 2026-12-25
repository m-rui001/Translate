// 图 3.39 FPGA 资源列与 LUT+寄存器组
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 845 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 845, wcm: 12)
  bg()
  let green = rgb("#d5e8d4")
  let yl = rgb("#fdf3c8")
  let bl = rgb("#cfe2f3")
  let cols = (
    (16, 78, "Transceivers", green),
    (86, 130, "CLB", yl),
    (138, 190, "DSP Block RAM", yl),
    (198, 250, "IO, Clocking,\nMemory Interface\nLogic", bl),
    (258, 310, "CLB", yl),
    (318, 372, "DSP Block RAM", yl),
    (380, 440, "IO, Clocking,\nMemory Interface\nLogic", bl),
    (448, 500, "CLB", yl),
    (508, 560, "DSP Block RAM", yl),
    (568, 650, "Transceivers", green),
  )
  for c in cols {
    rect(c.at(0), 10, c.at(1), 400, fill: c.at(3), stroke: ink, lw: 0.9)
    txt((c.at(0) + c.at(1)) / 2, 205, c.at(2), px: 20, angle: 90deg)
  }
  // 下方 LUT 与四个 D 寄存器
  box(20, 460, 80, 520, [LUT], px: 19, fill: bl)
  arr(0, 490, 18, 490, lw: 0.8, scale: 0.35)
  txt(10, 474, [6], px: 17)
  for i in range(4) {
    let x = 150 + i * 50
    pl(((80, 490), (110, 490), (110, 470 + i * 30), (x, 470 + i * 30)), lw: 0.8)
    rect(x, 454 + i * 30, x + 34, 486 + i * 30, fill: white, stroke: ink, lw: 0.8)
    txt(x + 17, 470 + i * 30, [D], px: 17)
    ln(x, 486 + i * 30, x, 520, lw: 0.7)
  }
  // 右侧 8x 括号
  pl(((390, 448), (410, 448), (410, 570), (390, 570)), stroke: red, lw: 1.0)
  txt(430, 510, [8x], px: 21, fill: red)
})
