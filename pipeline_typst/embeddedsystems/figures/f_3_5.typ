// 图 3.5 正弦采样信号（0–8 区间内两个周期）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 445 / 457, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(457, 445, wcm: 12)
  bg()
  // 边框与网格
  rect(30, 20, 445, 400, fill: white, stroke: ink, lw: 0.9)
  for y in (20, 157, 300, 400) {
    ln(30, y, 445, y, stroke: rgb("#dddddd"), lw: 0.7)
  }
  for x in (30, 150, 270, 365, 445) {
    ln(x, 20, x, 400, stroke: rgb("#dddddd"), lw: 0.7)
  }
  // 正弦曲线：两个周期（0..8）
  let X(t) = 30 + t * 51.8
  let Y(v) = 300 - v * 110
  let pts = ()
  for i in range(121) {
    let t = i / 120 * 8
    pts.push((X(t), Y(calc.sin(t * PI / 2))))
  }
  curve(pts, stroke: rgb("#2b6cb0"), lw: 0.9)
  // 轴标签
  for (t, lab) in ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")) {
    txt(X(t), 425, lab, px: 18)
  }
  txt(445, 425, [8], px: 18)
})
