// 甲基化比例与片段长度 log10 的散点图（按甲基化水平聚类分组着色的 4 个簇）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 生成 4 个簇的点（x=甲基化比例，y=log10(片段长度)）
#let cluster(n, mx, my, sx, sy, seed) = range(n).map(i => {
  // 近似正态：Box-Muller 变换
  let u1 = calc.max(1e-6, rnd(i + seed * 101, 1))
  let u2 = rnd(i + seed * 101, 2)
  let r = calc.sqrt(-2 * calc.ln(u1))
  let z1 = r * calc.cos(2 * calc.pi * u2)
  let z2 = r * calc.sin(2 * calc.pi * u2)
  (mx + sx * z1, my + sy * z2)
})
#let c1 = cluster(330, 0.075, 3.05, 0.025, 0.38, 1)
#let c2 = cluster(360, 0.40, 2.55, 0.14, 0.45, 2)
#let c3 = cluster(150, 0.705, 3.55, 0.035, 0.55, 3)
#let c4 = cluster(170, 0.835, 4.45, 0.028, 0.55, 4)
// 坐标框：x 0..0.95，y 1..6.5
#let x0 = 150
#let x1 = 850
#let y0 = 86
#let y1 = 700
#let px(v) = x0 + v / 0.95 * (x1 - x0)
#let py(v) = y1 - (v - 1) / 5.5 * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2.8pt + black)
  for (pts, col) in ((c1, rgb("#f02020")), (c2, rgb("#5ae05a")), (c3, rgb("#20e0f0")), (c4, rgb("#7030e0"))) {
    for (x, y) in pts {
      let xx = calc.max(0.01, calc.min(0.94, x))
      let yy = calc.max(1.05, calc.min(6.45, y))
      draw.circle(P(px(xx), py(yy)), radius: 6.0 * u, fill: col.transparentize(35%), stroke: none)
    }
  }
  for v in (0.0, 0.2, 0.4, 0.6, 0.8) {
    draw.line(P(px(v), y1), P(px(v), y1 + 18), stroke: 2.6pt + black)
    draw.content(P(px(v), y1 + 52), text(size: 11.3pt)[#v], anchor: "center")
  }
  for v in (1, 2, 3, 4, 5, 6) {
    draw.line(P(x0, py(v)), P(x0 - 18, py(v)), stroke: 2.6pt + black)
    draw.content(P(x0 - 46, py(v)), text(size: 11.3pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 870), text(size: 12.8pt)[甲基化比例], anchor: "center")
  draw.content(P(44, (y0 + y1) / 2), text(size: 12.8pt, rot(-90deg, reflow: true)[log10(length)]), anchor: "center")
})
