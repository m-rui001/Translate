// 图 3.41 CPU 与 DRAM 性能增长趋势
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 381 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 381, wcm: 12)
  bg()
  // 坐标轴
  arr(70, 330, 520, 330, lw: 0.9, scale: 0.35)
  arr(70, 330, 70, 20, lw: 0.9, scale: 0.35)
  txt(60, 24, [Speed], px: 22)
  for i in range(6) {
    ln(70 + i * 80, 326, 70 + i * 80, 334, lw: 0.8)
    txt(70 + i * 80, 354, str(i), px: 18)
  }
  txt(500, 354, [years], px: 20)
  for i in range(1, 5) {
    ln(66, 330 - i * 64, 74, 330 - i * 64, lw: 0.8)
    txt(52, 330 - i * 64, str(i * 2), px: 17)
  }
  // CPU 曲线：1.6-2.0 每年
  pl(((70, 330), (470, 30)), stroke: rgb("#2b4fa8"), lw: 1.1)
  txt(230, 90, [CPU (x 1.6-2.0 per year)], px: 22, angle: -38deg)
  // 虚线参考
  let pts = ()
  for i in range(31) {
    let x = 70 + i * 13.3
    let y = 330 - 64 * calc.pow(2, i / 30 * 2.4)
    pts.push((x, y))
  }
  pl(pts, stroke: rgb("#888888"), lw: 0.9, dash: (5pt, 3pt))
  // DRAM 曲线
  pl(((70, 330), (470, 286)), stroke: red, lw: 1.1)
  txt(290, 300, [DRAM (x 1.07 per year)], px: 22, angle: -6deg)
  // 2 年增长箭头
  arr(230, 250, 230, 180, lw: 0.8, scale: 0.3)
  txt(260, 220, [2x every 2 years], px: 19, angle: -58deg)
})
