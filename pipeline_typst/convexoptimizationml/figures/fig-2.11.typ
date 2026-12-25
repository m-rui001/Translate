// 图 2.11 不同 μ 下对数障碍函数的形状
#set page(width: 11.5cm, height: 11.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 725
#let Hpx = 710
#let u = 11.5cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let x0 = 30
  let x1 = 655
  let y0 = 650
  let y1 = 60

  // 坐标框
  seg(x0, y0, x1, y0, color: ink, thick: 1.1pt)
  seg(x0, y1, x1, y1, color: ink, thick: 1.1pt)
  seg(x0, y0, x0, y1, color: ink, thick: 1.1pt)
  seg(x1, y0, x1, y1, color: ink, thick: 1.1pt)
  // 纵轴刻度 0..5
  for k in range(0, 6) {
    let yy = y0 - k * (y0 - y1) / 5
    seg(x0, yy, x0 + 8, yy, color: ink, thick: 0.9pt)
    lbl(x0 - 14, yy, [#k], size: 10pt)
  }
  // 横轴刻度 -3 到 0
  for k in range(0, 7) {
    let xx = x0 + k * (x1 - x0) / 6
    seg(xx, y0, xx, y0 - 8, color: ink, thick: 0.9pt)
    let val = -3 + k * 0.5
    lbl(xx - 8, y0 + 20, [#val], size: 10pt)
  }
  lbl(x1 + 28, y0 - 4, [$z$], size: 18pt)
  lbl(360, 26, [$"LB"(z) := -mu log(-z)$], size: 17pt)

  // 四条曲线：LB = -μ log(-z)，按函数值均匀取样
  let curves = ((1.0, rgb("#d62728")), (0.5, rgb("#2ca02c")), (0.2, rgb("#4bb3e0")), (0.1, rgb("#1f4fa8")))
  let ln3 = calc.ln(3)
  for (mu, col) in curves {
    let pts = ()
    let v0 = mu * ln3
    let vmax = 5.15
    for i in range(0, 161) {
      let val = v0 + (vmax - v0) * i / 160
      let s = val / mu - ln3
      let z = if s > 700 { 0.0 } else { -3.0 * calc.exp(-s) }
      let xx = x0 + (z + 3) / 3 * (x1 - x0)
      let yy = y0 - val / 5 * (y0 - y1)
      pts.push(P(xx, yy))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.5pt))
  }
  seg(x0, y0, x1, y0, color: ink, thick: 0.8pt, dash: "dashed")
  seg(x1, y1, x1, y0, color: ink, thick: 1.0pt, dash: "dotted")

  // 曲线标注
  lbl(612, 180, [$mu = 1$], size: 14pt, fill: rgb("#d62728"))
  lbl(590, 470, [$mu = 0.5$], size: 14pt, fill: rgb("#2ca02c"))
  lbl(585, 520, [$mu = 0.2$], size: 14pt, fill: rgb("#4bb3e0"))
  lbl(585, 580, [$mu = 0.1$], size: 14pt, fill: rgb("#1f4fa8"))
})
