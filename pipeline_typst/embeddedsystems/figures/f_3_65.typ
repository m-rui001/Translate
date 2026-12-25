// 图 3.65 各类处理器/实现技术的 GPPH 增长趋势（对数坐标）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 760 / 877, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(877, 760, wcm: 14)
  bg()
  let x0 = 80
  let x1 = 560
  let y0 = 650
  let y1 = 40
  // 坐标轴与网格
  arr(x0, y0, x1, y0, lw: 0.9, scale: 0.35)
  arr(x0, y0, x0, y1, lw: 0.9, scale: 0.35)
  for k in range(7) {
    let y = y0 - k * (y0 - y1) / 6
    ln(x0, y, x1, y, stroke: rgb("#dddddd"), lw: 0.6)
  }
  for k in range(5) {
    let x = x0 + k * (x1 - x0) / 4
    ln(x, y1, x, y0, stroke: rgb("#dddddd"), lw: 0.6)
    txt(x, y0 + 22, str(1990 + k * 5), px: 17, angle: 90deg)
  }
  // 纵轴刻度 0.001..1000
  for (k, lab) in ((0, "0.001"), (1, "0.01"), (2, "0.1"), (3, "1"), (4, "10"), (5, "100"), (6, "1000")) {
    let y = y0 - k * (y0 - y1) / 6
    txt(x0 - 24, y, lab, px: 16, anchor: "east")
  }
  txt(30, 40, [GPPH], px: 22, style: "italic")
  // 主要增长曲线（按年代近似）
  let seg(x0v, y0v, x1v, y1v) = ((x0v, y0v), (x1v, y1v))
  // 紫色 ASIC 高增长
  curve(((x0, 590), (200, 450), (320, 300), (440, 140), (560, 60)), stroke: rgb("#8e44ad"), lw: 1.3)
  txt(430, 80, [ASIC], px: 18, fill: rgb("#8e44ad"))
  // 绿色 FPGA
  curve(((x0, 560), (200, 460), (320, 320), (440, 220), (560, 150)), stroke: rgb("#2ca02c"), lw: 1.2)
  txt(480, 160, [FPGA], px: 18)
  // 红色 DSP
  curve(((x0, 600), (200, 520), (320, 400), (440, 280), (560, 200)), stroke: red, lw: 1.2)
  txt(500, 230, [DSP], px: 18)
  // 蓝色 MPU
  curve(((x0, 610), (200, 540), (320, 450), (440, 350), (560, 280)), stroke: blue, lw: 1.1)
  txt(470, 300, [MPU], px: 18)
  // 灰色 CISC 与有色 RISC
  curve(((x0, 620), (200, 580), (320, 520), (440, 440), (560, 360)), stroke: gray, lw: 1.0, dash: (5pt, 3pt))
  txt(300, 520, [CISC], px: 18)
  curve(((x0, 600), (200, 540), (320, 480), (440, 420), (560, 380)), stroke: rgb("#17a2b8"), lw: 1.0)
  txt(330, 430, [RISC], px: 18)
  // 离散点簇
  for i in range(40) {
    let x = 90 + calc.rem(i * 37, 460)
    let y = 520 + calc.rem(i * 53, 90)
    circ(x, y, 2.5, fill: rgb("#2b5fb0"), stroke: none)
  }
  // 图例
  rect(680, 30, 860, 230, fill: white, stroke: rgb("#bbbbbb"), lw: 0.7)
  let leg = (("ASIC", rgb("#8e44ad")), ("FPGA", rgb("#2ca02c")), ("DSP", red), ("MPU", blue), ("RISC", rgb("#17a2b8")))
  for i in range(leg.len()) {
    circ(700, 52 + i * 30, 5, fill: white, stroke: leg.at(i).at(1), lw: 1.0)
    txt(716, 52 + i * 30, leg.at(i).at(0), px: 18, anchor: "west")
  }
})
