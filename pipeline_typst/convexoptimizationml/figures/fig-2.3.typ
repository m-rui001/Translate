// 图 2.3 不同控制参数 μ 下的对数障碍函数
#set page(width: 12.6cm, height: 12.32cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 823
#let Hpx = 805
#let u = 12.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let x0 = 55
  let x1 = 770
  let y0 = 760
  let y1 = 60

  // 绘图区坐标框
  seg(x0, y0, x1, y0, color: ink, thick: 1.2pt)
  seg(x0, y1, x1, y1, color: ink, thick: 1.2pt)
  seg(x0, y0, x0, y1, color: ink, thick: 1.2pt)
  seg(x1, y0, x1, y1, color: ink, thick: 1.2pt)
  // 刻度
  for k in range(0, 7) {
    let xx = x0 + k * (x1 - x0) / 6
    seg(xx, y0, xx, y0 - 10, color: ink, thick: 1.0pt)
    let val = -3 + k * 0.5
    lbl(xx - 8, y0 + 24, [#(if k == 0 { "-3" } else if k == 6 { "0" } else { str(val) })], size: 10pt)
  }
  for k in range(0, 6) {
    let yy = y0 - k * (y0 - y1) / 5
    seg(x0, yy, x0 + 10, yy, color: ink, thick: 1.0pt)
    seg(x1 - 10, yy, x1, yy, color: ink, thick: 1.0pt)
    lbl(x0 - 18, yy, [#k], size: 10pt)
  }
  lbl(x1 + 28, y0 + 10, [$z$], size: 18pt)

  // 标题公式
  lbl(360, 30, [$"LB"(z) := -mu log(-z)$], size: 17pt)

  // 四条对数障碍曲线
  let curves = ((1.0, rgb("#d62728")), (0.5, rgb("#2ca02c")), (0.2, rgb("#4bb3e0")), (0.1, rgb("#1f4fa8")))
  let ln3 = calc.ln(3)
  for (mu, col) in curves {
    let pts = ()
    let v0 = mu * ln3
    let vmax = 5.15
    for i in range(0, 181) {
      // 按函数值均匀取样：LB = val，z = -exp(-val/mu)
      let val = v0 + (vmax - v0) * i / 180
      let s = val / mu - ln3
      let z = if s > 700 { 0.0 } else { -3.0 * calc.exp(-s) }
      let xx = x0 + (z + 3) / 3 * (x1 - x0)
      let yy = y0 - val / 5 * (y0 - y1)
      pts.push(P(xx, yy))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.7pt))
  }
  // y=0 虚线
  seg(x0, y0, x1, y0, color: ink, thick: 0.8pt, dash: "dashed")
  seg(x1, y1, x1, y0, color: ink, thick: 1.0pt, dash: "dotted")

  // 曲线标注
  lbl(638, 208, [$mu = 1$], size: 15pt, fill: rgb("#d62728"))
  lbl(615, 538, [$mu = 0.5$], size: 15pt, fill: rgb("#2ca02c"))
  lbl(610, 598, [$mu = 0.2$], size: 15pt, fill: rgb("#4bb3e0"))
  lbl(610, 672, [$mu = 0.1$], size: 15pt, fill: rgb("#1f4fa8"))
})
