// 图 3.7 含噪信号（红）与平滑拟合曲线（蓝）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 548 / 688, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(688, 548, wcm: 14)
  bg()
  // 网格 x 0..8, y -2..2
  let x0 = 50
  let y0 = 20
  let x1 = 670
  let y1 = 500
  let X(t) = x0 + t / 8 * (x1 - x0)
  let Y(v) = y0 + (2 - v) / 4 * (y1 - y0)
  for k in range(9) {
    ln(X(k), y0, X(k), y1, stroke: rgb("#cccccc"), lw: 0.6)
    ln(x0, Y(2 - k * 0.5), x1, Y(2 - k * 0.5), stroke: rgb("#cccccc"), lw: 0.6)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: ink, lw: 0.8)
  for k in range(9) {
    txt(X(k), y1 + 20, str(k), px: 17)
  }
  for k in range(9) {
    txt(x0 - 16, Y(2 - k * 0.5), if k == 4 { [0] } else { str(2 - k * 0.5) }, px: 15)
  }
  // 红色噪声曲线
  let redpts = ()
  for i in range(109) {
    let t = i / 108 * 8
    let base = calc.sin(t * 0.95 + 0.2) * 1.25
    let noise = 0.35 * calc.sin(t * 17.3) + 0.18 * calc.sin(t * 29.7 + 1.0)
    redpts.push((X(t), Y(base + noise)))
  }
  pl(redpts, stroke: rgb("#d62728"), lw: 0.8)
  // 蓝色平滑曲线
  let bluepts = ()
  for i in range(81) {
    let t = i / 80 * 8
    bluepts.push((X(t), Y(calc.sin(t * 0.95 + 0.2) * 1.25 + 0.1)))
  }
  curve(bluepts, stroke: rgb("#2b6cb0"), lw: 1.1)
})
