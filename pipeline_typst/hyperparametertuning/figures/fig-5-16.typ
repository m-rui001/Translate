// 图 5.16：检验功效（Power）随效应量 Δ 的变化（三种情形，参考线 Power=0.8、Δ=0.5）
#set page(width: 14cm, height: 14cm * 611 / 1238, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1238
#let H = 611
#let u = 14cm / W
#let X(v) = 150 + v * 960
#let Y(v) = 470 - v * 420
#let curve(x, k, m) = 1 / (1 + calc.exp(-k * (x - m))) * 0.90 + 0.06

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for v in (0.2, 0.4, 0.6, 0.8) { seg(u, X(v), 45, X(v), 470, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) { seg(u, 150, Y(v), 1110, Y(v), color: rgb("#EBEBEB"), thick: 0.6pt) }
  let mk(k, m, col, th) = {
    let pts = ()
    for i in range(0, 101) { let x = i / 100; pts.push((X(x), Y(calc.min(1.0, curve(x, k, m))))) }
    poly(u, pts, color: col, thick: th)
  }
  mk(5.5, 0.45, rgb("#3BA63B"), 1.2pt)
  mk(4.6, 0.52, rgb("#D93A2B"), 1.2pt)
  mk(3.2, 0.60, ink, 1.9pt)
  seg(u, 150, Y(0.8), 1110, Y(0.8), color: ink, thick: 1.3pt, dash: "dashed")
  seg(u, X(0.5), 45, X(0.5), 470, color: ink, thick: 1.3pt, dash: "dashed")
  rect(u, 150, 45, 1110, 470, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, X(v), 470, X(v), 482, color: ink, thick: 1.1pt); lbl(u, X(v), 508, s, size: 10.5pt) }
  for (v, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 138, Y(v), 150, Y(v), color: ink, thick: 1.1pt); lbl(u, 130, Y(v) + 1, s, size: 10.5pt, anchor: "east") }
  lbl(u, 65, 260, [功效], size: 11.5pt, rot: -90deg)
  lbl(u, 630, 562, [$Delta$], size: 12pt)
})
