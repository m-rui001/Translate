// 图 5.11：检验功效（Power）随效应量 Δ 的变化（三种情形）
#set page(width: 14cm, height: 14cm * 610 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 610
#let u = 14cm / W

// 坐标换算：Δ ∈ [0, 1] → [170, 1140]；Power ∈ [0, 1] → y 500..60
#let X(v) = 170 + v * 970
#let Y(v) = 500 - v * 440
// 逻辑型功效曲线
#let curve(x, k, m) = 1 / (1 + calc.exp(-k * (x - m))) * 0.94 + 0.03

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 网格
  for v in (0.2, 0.4, 0.6, 0.8) { seg(u, X(v), 60, X(v), 500, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) { seg(u, 170, Y(v), 1140, Y(v), color: rgb("#EBEBEB"), thick: 0.6pt) }

  // 三条曲线：黑、红、绿
  let mk(k, m, col, th) = {
    let pts = ()
    for i in range(0, 101) {
      let x = i / 100
      pts.push((X(x), Y(calc.min(1.0, curve(x, k, m)))))
    }
    poly(u, pts, color: col, thick: th)
  }
  mk(2.8, 0.47, ink, 1.9pt)
  mk(4.0, 0.42, rgb("#D93A2B"), 1.2pt)
  mk(5.0, 0.33, rgb("#3BA63B"), 1.2pt)

  // 参考虚线：Power = 0.8 与 Δ = 0.5
  seg(u, 170, Y(0.8), 1140, Y(0.8), color: ink, thick: 1.3pt, dash: "dashed")
  seg(u, X(0.5), 60, X(0.5), 500, color: ink, thick: 1.3pt, dash: "dashed")

  rect(u, 170, 60, 1140, 500, fill: none, color: ink, thick: 1.2pt)

  // 刻度
  for (v, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    seg(u, X(v), 500, X(v), 512, color: ink, thick: 1.1pt)
    lbl(u, X(v), 540, s, size: 10.5pt)
  }
  for (v, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    seg(u, 158, Y(v), 170, Y(v), color: ink, thick: 1.1pt)
    lbl(u, 150, Y(v) + 1, s, size: 10.5pt, anchor: "east")
  }
  lbl(u, 68, 300, [功效], size: 11.5pt, rot: -90deg)
  lbl(u, 655, 580, [$Delta$], size: 12pt)
})
