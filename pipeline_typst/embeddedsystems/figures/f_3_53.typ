// 图 3.53 sinc 重建脉冲与阶梯波形（上下两图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 689 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 689, wcm: 14)
  bg()
  // 上图：sinc 脉冲
  let x0 = 60
  let x1 = 640
  let y0 = 40
  let y1 = 310
  rect(x0, y0, x1, y1, fill: none, stroke: ink, lw: 0.8)
  // 网格
  for k in range(7) {
    let x = x0 + k * 96.7
    ln(x, y0, x, y1, stroke: rgb("#e0e0e0"), lw: 0.6)
  }
  for k in range(6) {
    let y = y0 + k * 54
    ln(x0, y, x1, y, stroke: rgb("#e0e0e0"), lw: 0.6)
  }
  txt(x0 - 30, 120, "1", px: 16)
  txt(x0 - 30, 200, "0.4", px: 16)
  txt(x0 - 30, 280, "-0.4", px: 16)
  for (x, lab) in ((60, "-15"), (170, "-10"), (280, "-5"), (390, "0"), (500, "5"), (610, "10")) {
    txt(x, 328, lab, px: 16)
  }
  txt(640, 348, [15], px: 15)
  // sinc 曲线
  let pts = ()
  for i in range(121) {
    let t = -15 + i / 120 * 30
    let v = if calc.abs(t) < 0.01 { 1.0 } else { calc.sin(t * PI / 5) / (t * PI / 5) }
    pts.push((390 + t * 17.5, 175 - v * 115))
  }
  curve(pts, stroke: rgb("#2b5fb0"), lw: 1.0)
  // 下图：阶梯（重建）
  let y2 = 380
  let y3 = 610
  rect(x0, y2, x1, y3, fill: none, stroke: ink, lw: 0.8)
  let stairs = ((60, 590), (100, 590), (100, 450), (140, 450), (140, 590), (200, 590), (200, 500), (260, 500), (260, 560), (380, 560), (380, 588), (440, 588), (440, 580), (520, 580), (520, 596), (640, 596))
  pl(stairs, stroke: red, lw: 0.9)
})
