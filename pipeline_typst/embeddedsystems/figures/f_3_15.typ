// 图 3.15 连续曲线与阶梯量化逼近
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 546 / 688, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(688, 546, wcm: 14)
  bg()
  let x0 = 60
  let y0 = 20
  let x1 = 660
  let y1 = 500
  let X(t) = x0 + t / 4 * (x1 - x0)
  let Y(v) = y0 + (1.5 - v) / 2 * (y1 - y0)
  // 网格
  for k in range(5) {
    ln(X(k), y0, X(k), y1, stroke: rgb("#dddddd"), lw: 0.6)
  }
  for k in range(9) {
    let v = -0.5 + k * 0.25
    ln(x0, Y(v), x1, Y(v), stroke: rgb("#dddddd"), lw: 0.6)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: ink, lw: 0.8)
  // 坐标轴刻度
  for k in range(5) {
    txt(X(k), y1 + 20, str(k), px: 17)
  }
  for (v, lab) in ((-0.5, "-0.5"), (0, "0"), (0.5, "0.5"), (1, "1"), (1.5, "1.5")) {
    txt(x0 - 18, Y(v), lab, px: 15)
  }
  // 蓝色平滑曲线
  let pts = ()
  for i in range(81) {
    let t = i / 80 * 4
    let v = 1.28 * calc.sin(t * PI / 4.1) + 0.03 * t
    pts.push((X(t), Y(v)))
  }
  curve(pts, stroke: rgb("#2b5fb0"), lw: 1.1)
  // 红色阶梯逼近曲线
  let step = 0.085
  let i = 0
  while i < 90 {
    let t0 = i * 0.045
    if t0 > 4 { break }
    let t1 = calc.min(4, t0 + 0.045)
    let tm = (t0 + t1) / 2
    let v = 1.28 * calc.sin(tm * PI / 4.1)
    let q = if v < -0.04 { calc.floor(v / step) * step } else if v > 0.04 { calc.ceil(v / step) * step } else { 0 }
    pl(((X(t0), Y(q)), (X(t1), Y(q))), stroke: red, lw: 0.8)
    if i > 0 {
      let vp = 1.28 * calc.sin((t0 - 0.0225) * PI / 4.1)
      let qp = if vp < -0.04 { calc.floor(vp / step) * step } else if vp > 0.04 { calc.ceil(vp / step) * step } else { 0 }
      ln(X(t0), Y(qp), X(t0), Y(q), stroke: red, lw: 0.8)
    }
    i += 1
  }
})
