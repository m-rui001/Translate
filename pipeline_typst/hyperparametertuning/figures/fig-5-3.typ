// 图 5.3：三种情形下检验功效（Power）随 Δ 变化的曲线（Δ=200、Power=0.8 参考线）
#set page(width: 14cm, height: 14cm * 614 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 614
#let u = 14cm / W
#let X(v) = 140 + v * 2.44
#let Y(p) = 450 - p * 380

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  let sig(x, k, m) = 1 / (1 + calc.exp(-k * (x - m))) * 0.94 + 0.035
  let mk(k, m, col, th) = {
    let pts = ()
    for i in range(0, 201) { let x = i * 2.0; pts.push((X(x), Y(calc.min(1.0, sig(x, k, m))))) }
    poly(u, pts, color: col, thick: th)
  }
  mk(0.018, 95, rgb("#3BA63B"), 1.3pt)
  mk(0.012, 145, rgb("#D93A2B"), 1.3pt)
  mk(0.0085, 178, ink, 2.0pt)
  seg(u, 140, Y(0.8), 1120, Y(0.8), color: ink, thick: 1.4pt)
  seg(u, X(200), 70, X(200), 450, color: ink, thick: 1.4pt)
  rect(u, 140, 70, 1120, 450, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0, "0"), (100, "100"), (200, "200"), (300, "300"), (400, "400")) { seg(u, X(v), 450, X(v), 462, color: ink, thick: 1.1pt); lbl(u, X(v), 488, s, size: 10.5pt) }
  for (p, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 128, Y(p), 140, Y(p), color: ink, thick: 1.1pt); lbl(u, 120, Y(p) + 1, s, size: 10.5pt, anchor: "east") }
  lbl(u, 58, 260, [功效], size: 11.5pt, rot: -90deg)
  lbl(u, 632, 520, [$Delta$], size: 12pt)
})
