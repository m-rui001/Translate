// MFA 二维散点图（Dim.1 对 Dim.2，CMS1/CMS3 着色）。原图 960×960。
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
  draw.content(P(480, 40), text(size: 7.4pt)[MFA 散点图], anchor: "center")
  let x0 = 100
  let x1 = 740
  let y0 = 60
  let y1 = 880
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 数据坐标：x ∈ [-3.2, 3.6]，y ∈ [-4.4, 2.5]
  let px(v) = x0 + (x1 - x0) * (v + 3.2) / 6.8
  let py(v) = y1 - (y1 - y0) * (v + 4.4) / 6.9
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
  // 青点（左/上方较多）
  let teal_pts = ((-2.45, 0.12), (-2.25, -0.62), (-2.0, 0.5), (-1.95, 0.28), (-1.9, -1.9), (-1.85, -0.62), (-1.75, 0.72), (-1.7, 0.7),
    (-1.65, 0.1), (-1.6, -0.62), (-1.55, 0.28), (-1.45, -0.2), (-1.4, 0.1), (-1.35, -0.45), (-1.3, 1.05), (-1.28, 0.5), (-1.22, 1.15),
    (-1.2, 0.92), (-1.15, -0.05), (-1.1, -1.2), (-1.05, 0.82), (-1.0, 0.65), (-0.95, -0.6), (-0.9, -0.3), (-0.85, 0.0), (-0.8, -1.35),
    (-0.75, -1.5), (-0.72, -1.45), (-0.68, 0.9), (-0.6, -0.5), (-0.55, -0.9), (-0.5, 0.75), (-0.45, 1.02), (-0.42, 0.62), (-0.4, -0.5),
    (-0.32, 1.15), (-0.25, 0.35), (-0.2, 0.98), (-0.12, 0.3), (-0.1, 1.25), (-0.05, 0.72), (-0.02, 0.4), (0.08, -1.35), (0.12, 0.6),
    (0.25, 0.9), (0.35, 1.28), (0.42, -0.65), (0.55, 0.55), (0.65, 1.2), (0.72, 0.5), (0.78, 0.4), (0.85, -1.15), (1.0, 0.35), (1.3, -0.5),
    (1.55, 1.05), (1.72, 0.95))
  for (x, y) in teal_pts {
    draw.circle(P(px(x), py(y)), radius: 5.5 * u, fill: teal, stroke: none)
  }
  // 红点（右/中下方较多）
  let red_pts = ((-1.95, -3.0), (-1.15, 0.1), (-1.08, 0.45), (-0.98, -0.9), (-0.9, 0.62), (-0.7, -0.75), (-0.5, 0.58), (-0.42, 0.95),
    (-0.35, -0.5), (-0.3, -0.22), (-0.25, 0.05), (-0.15, 0.25), (-0.05, 0.18), (0.0, 0.9), (0.02, -0.2), (0.05, -0.55), (0.12, -0.75),
    (0.18, 0.22), (0.25, -0.3), (0.3, 0.1), (0.35, -1.5), (0.42, -1.35), (0.45, -1.6), (0.5, -1.2), (0.55, -0.35), (0.6, 0.18),
    (0.68, 0.3), (0.75, 0.78), (0.8, 0.4), (0.85, -0.5), (0.9, 0.2), (0.92, 0.25), (0.98, 0.48), (1.05, 0.45), (1.1, -0.22),
    (1.15, 0.25), (1.2, -0.72), (1.25, 0.5), (1.35, -0.5), (1.42, 0.0), (1.5, -0.02), (1.55, 0.72), (1.6, 0.0), (1.65, 0.62),
    (1.72, -0.35), (1.75, 0.18), (1.82, 0.05), (1.9, 0.02), (2.28, -0.42), (2.42, -0.8), (2.62, -0.72), (2.82, -0.35))
  for (x, y) in red_pts {
    draw.circle(P(px(x), py(y)), radius: 5.5 * u, fill: red, stroke: none)
  }
  draw.content(P(40, 470), text(size: 6.0pt, rot(-90deg, reflow: true)[Dim.2]), anchor: "center")
  draw.content(P(420, 924), text(size: 6.0pt)[Dim.1], anchor: "center")
  // 图例
  draw.content(P(790, 420), text(size: 5.7pt)[亚型], anchor: "west")
  draw.rect(P(782, 452), P(814, 484), fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(798, 468), radius: 5.5 * u, fill: red, stroke: none)
  draw.content(P(822, 468), text(size: 4.6pt)[CMS1], anchor: "west")
  draw.rect(P(782, 498), P(814, 530), fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(798, 514), radius: 5.5 * u, fill: teal, stroke: none)
  draw.content(P(822, 514), text(size: 4.6pt)[CMS3], anchor: "west")
})
