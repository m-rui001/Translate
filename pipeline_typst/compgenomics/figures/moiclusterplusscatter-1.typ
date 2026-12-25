// iCluster+ 的二维散点图（dim1 对 dim2，CMS1/CMS3 亚型着色）。原图 960×960。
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
  draw.content(P(480, 40), text(size: 7.4pt)[iCluster+ 散点图], anchor: "center")
  let x0 = 100
  let x1 = 740
  let y0 = 60
  let y1 = 880
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 数据坐标：x ∈ [-2.8, 3.2]，y ∈ [-4.2, 2.2]
  let px(v) = x0 + (x1 - x0) * (v + 2.8) / 6.0
  let py(v) = y1 - (y1 - y0) * (v + 4.2) / 6.4
  for v in (-2, -1, 0, 1, 2, 3) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.2pt + white)
    draw.line(P(px(v), y1), P(px(v), y1 + 8), stroke: 0.9pt + black)
    draw.content(P(px(v), y1 + 26), text(size: 5.0pt)[#v], anchor: "center")
  }
  for v in (-4, -2, 0, 2) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.2pt + white)
    draw.line(P(x0 - 8, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 16, py(v)), text(size: 5.0pt)[#v], anchor: "east")
  }
  let red = rgb("#e45756")
  let teal = rgb("#18b6b6")
  // CMS3（青）：左半部分
  let teal_pts = ((-2.5, 0.1), (-2.4, -1.85), (-2.0, 0.15), (-1.9, 0.2), (-1.75, -1.85), (-1.7, -0.35), (-1.65, 0.85), (-1.6, 1.15), (-1.55, 0.25), (-1.5, 1.3), (-1.45, 0.6), (-1.4, -0.25), (-1.35, 0.2), (-1.3, 0.05), (-1.25, 1.15), (-1.15, 0.2), (-1.1, -0.2), (-1.05, 0.55), (-0.95, 0.55), (-0.9, 0.45), (-0.85, 0.35), (-0.75, 1.55), (-0.7, 0.25), (-0.65, 0.65), (-0.55, 1.25), (-0.5, 1.5), (-0.45, 0.4), (-0.4, -1.95), (-0.35, 0.45), (-0.3, 1.3), (-0.25, 1.7), (-0.25, 0.35), (-0.15, 1.55), (-0.1, 0.25), (-0.55, 0.4), (-1.2, 0.5), (-1.35, 0.45), (-1.9, 0.65), (-1.1, -0.3), (0.0, 1.05), (0.2, 0.7), (0.35, 1.45), (0.45, 0.5), (-0.35, 0.35), (-1.45, 0.45))
  for (x, y) in teal_pts {
    draw.circle(P(px(x), py(y)), radius: 5.5 * u, fill: teal, stroke: none)
  }
  // CMS1（红）：右半部分
  let red_pts = ((1.35, 0.1), (1.5, -0.1), (1.6, -0.1), (1.75, 0.3), (1.85, 0.15), (2.3, -0.45), (2.55, -0.55), (2.85, -0.55),
    (2.8, -1.45), (1.6, -0.8), (1.35, -0.45), (1.25, -0.2), (1.6, 0.0), (1.7, 0.25), (1.45, 0.25), (1.3, 0.15), (1.15, -0.1),
    (0.95, 0.1), (0.85, -0.35), (0.6, -0.55), (0.55, -0.35), (0.4, -0.5), (0.35, -0.35), (0.25, -0.4), (0.15, -1.15), (0.0, -1.2),
    (0.3, -1.1), (0.4, -1.4), (0.55, 0.25), (0.7, 0.45), (0.8, 0.5), (1.0, 0.5), (1.05, 0.58), (1.25, 0.05), (1.3, -0.2),
    (1.45, -0.2), (1.5, -0.5), (0.85, -1.45), (0.55, 0.65), (0.6, 0.95), (1.25, 0.9), (1.35, 0.55), (1.45, 0.7), (-2.0, -3.0),
    (2.75, -3.85), (-1.25, 0.85), (-0.9, 0.38), (-0.55, 0.9), (-0.7, -0.25), (0.45, -1.4), (0.95, -0.45), (1.15, -0.05), (-1.25, 0.5), (-0.85, 0.6), (-1.45, 0.6))
  for (x, y) in red_pts {
    draw.circle(P(px(x), py(y)), radius: 5.5 * u, fill: red, stroke: none)
  }
  draw.content(P(40, 470), text(size: 6.0pt, rot(-90deg, reflow: true)[Dim.2]), anchor: "center")
  draw.content(P(420, 924), text(size: 6.0pt)[Dim.1], anchor: "center")
  // 图例
  draw.content(P(790, 420), text(size: 5.7pt)[亚型], anchor: "west")
  draw.rect(P(782, 452), P(814, 484), fill: if true { rgb("#e45756") } else { rgb("#e45756") }, stroke: none)
  draw.rect(P(782, 452), P(814, 484), fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(798, 468), radius: 5.5 * u, fill: red, stroke: none)
  draw.content(P(822, 468), text(size: 4.6pt)[CMS1], anchor: "west")
  draw.rect(P(782, 498), P(814, 530), fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(798, 514), radius: 5.5 * u, fill: teal, stroke: none)
  draw.content(P(822, 514), text(size: 4.6pt)[CMS3], anchor: "west")
})
