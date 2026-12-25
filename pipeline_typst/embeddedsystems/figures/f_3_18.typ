// 图 3.18 存储器寻址与指令读取（两种结构对比）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 307 / 887, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(887, 307, wcm: 14)
  bg()
  // 画一个等轴测盒子
  let cube(x0, y0, x1, y1, lab, col: rgb("#cfe2f3")) = {
    rect(x0, y0, x1, y1, fill: col, stroke: ink, lw: 0.8)
    pl(((x0, y0), (x0 + 18, y0 - 16), (x1 + 18, y0 - 16), (x1, y0)), close: true, fill: col, stroke: ink, lw: 0.8)
    pl(((x1, y0), (x1 + 18, y0 - 16), (x1 + 18, y1 - 16), (x1, y1)), close: true, fill: col, stroke: ink, lw: 0.8)
    txt((x0 + x1) / 2 + 8, (y0 + y1) / 2 - 6, lab, px: 19)
  }
  // 左：无 Decoder
  rect(55, 24, 238, 54, fill: rgb("#fdf3c8"), stroke: ink, lw: 0.8)
  txt(146, 39, [µP], px: 21)
  cube(30, 112, 148, 208, [ROM])
  arr(92, 54, 92, 110, lw: 0.9, scale: 0.35)
  txt(130, 78, [Address], px: 18, angle: 90deg)
  arr(146, 82, 66, 82, lw: 0.8, scale: 0.3)
  txt(46, 72, [Instruction], px: 18)
  // 中间箭头
  arr(268, 128, 308, 128, lw: 1.2, scale: 0.4)
  // 右：带 Decoder
  rect(360, 18, 540, 48, fill: rgb("#fdf3c8"), stroke: ink, lw: 0.8)
  txt(450, 33, [µP], px: 21)
  rect(335, 76, 518, 110, fill: rgb("#f8c8c8"), stroke: ink, lw: 0.8)
  txt(426, 93, [Decoder], px: 20)
  cube(355, 140, 473, 232, [ROM])
  arr(450, 48, 450, 74, lw: 0.9, scale: 0.35)
  arr(426, 48, 400, 74, lw: 0.8, scale: 0.3)
  txt(332, 60, [Address], px: 18, angle: 90deg)
  arr(410, 110, 410, 138, lw: 0.9, scale: 0.35)
  arr(470, 110, 470, 138, lw: 0.9, scale: 0.35)
  txt(500, 128, [Address], px: 18, angle: 90deg)
  // Instruction 箭头
  arr(335, 132, 300, 132, lw: 0.8, scale: 0.3)
  txt(268, 120, [Instruction], px: 18)
  arr(400, 94, 350, 94, lw: 0.8, scale: 0.3)
})
