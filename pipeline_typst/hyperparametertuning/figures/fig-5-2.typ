// 图 5.2：功效随参数 μ1 变化的曲线（红色为较优检验，黑色为另一检验），标注 α 与 0.8 参考线
#set page(width: 14cm, height: 14cm * 608 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 608
#let u = 14cm / W
#let X(v) = 175 + v * 48.8
#let Y(p) = 450 - p * 380

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  let sig(x, k, m) = 1 / (1 + calc.exp(-k * (x - m))) * 0.95 + 0.03
  let mk(k, m, col, th) = {
    let pts = ()
    for i in range(0, 201) { let x = i / 10; pts.push((X(x), Y(calc.min(1.0, sig(x, k, m))))) }
    poly(u, pts, color: col, thick: th)
  }
  mk(0.55, 4.2, rgb("#D93A2B"), 1.5pt)
  mk(0.42, 6.0, ink, 1.7pt)
  seg(u, 175, Y(0.8), 1120, Y(0.8), color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  seg(u, 175, Y(0.0), 1120, Y(0.0), color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  rect(u, 175, 70, 1120, 450, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0, "0"), (5, "5"), (10, "10"), (15, "15"), (20, "20")) { seg(u, X(v), 450, X(v), 462, color: ink, thick: 1.1pt); lbl(u, X(v), 488, s, size: 10.5pt) }
  for (p, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 163, Y(p), 175, Y(p), color: ink, thick: 1.1pt); lbl(u, 155, Y(p) + 1, s, size: 10.5pt, anchor: "east") }
  lbl(u, 68, 270, [功效], size: 11.5pt, rot: -90deg)
  lbl(u, 640, 520, [$mu_1$], size: 12pt)
  lbl(u, 1108, 480, [$alpha$], size: 11pt)
})
