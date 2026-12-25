// NMF 降维后的患者白血病基因表达：组分 1 对组分 3 的散点图（按簇着色）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 158
  let x1 = 878
  let y0 = 156
  let y1 = 762
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x ∈ [1.7, 6.35]，y ∈ [-0.45, 6.45]
  let px(v) = x0 + (x1 - x0) * (v - 1.7) / 4.65
  let py(v) = y1 - (y1 - y0) * (v + 0.45) / 6.9
  let grn = rgb("#4ad04a")
  let blk = rgb("#101010")
  let red = rgb("#d83a5a")
  let cyn = rgb("#20d0d0")
  let blu = rgb("#2040e0")
  // 黑色点：左上高 y
  for (x, y) in ((2.02, 5.72), (2.18, 4.78), (2.28, 6.12), (2.31, 5.48), (2.32, 5.75), (2.42, 6.12), (2.52, 4.96), (2.55, 4.76), (2.56, 4.46), (2.75, 4.42), (3.14, 4.22), (3.22, 3.46), (3.28, 2.94), (3.58, 4.0)) {
    draw.circle(P(px(x), py(y)), radius: 8 * u, fill: blk, stroke: none)
  }
  // 绿色点：底部 y≈0，x 2.1–3.1
  for (x, y) in ((2.12, 0.02), (2.22, 0.02), (2.32, 0.02), (2.36, 0.30), (2.48, 0.02), (2.68, 0.02), (2.9, 0.02), (3.05, 0.02), (3.12, 0.02), (2.25, 0.08)) {
    draw.circle(P(px(x), py(y)), radius: 8 * u, fill: grn, stroke: none)
  }
  // 红色点：中部下降序列
  for (x, y) in ((2.94, 2.98), (3.06, 2.62), (3.12, 3.72), (3.16, 3.68), (3.4, 2.94), (3.6, 2.78), (4.02, 2.48), (3.62, 1.0), (4.44, 1.44), (4.46, 1.34), (4.72, 0.72), (5.28, 1.0)) {
    draw.circle(P(px(x), py(y)), radius: 8 * u, fill: red, stroke: none)
  }
  // 青色点：底部 y≈0，x>5
  for (x, y) in ((5.14, 0.02), (5.2, 0.02), (5.52, 0.44), (5.9, 0.02), (5.94, 0.02), (6.02, 0.02), (6.12, 0.02), (5.0, 1.5)) {
    draw.circle(P(px(x), py(y)), radius: 8 * u, fill: cyn, stroke: none)
  }
  // 蓝色点：底部 y≈0，x 5.5–5.95
  for x in (5.56, 5.62, 5.68, 5.73, 5.78, 5.83, 5.88) {
    draw.circle(P(px(x), py(0.0)), radius: 8 * u, fill: blu, stroke: none)
  }
  // 刻度
  for v in (2, 3, 4, 5, 6) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 46), text(size: 6.7pt)[#v], anchor: "center")
  }
  for v in (0, 1, 2, 3, 4, 5, 6) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 34, py(v)), text(size: 6.7pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(52, 458), text(size: 7.4pt, rot(-90deg, reflow: true)[h[3, ]]), anchor: "center")
  draw.content(P(520, 918), text(size: 7.4pt)[h[1, ]], anchor: "center")
})
