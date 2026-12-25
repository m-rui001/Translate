// 旋转后的 PCA 散点图：Comp.1 vs Comp.2，按白血病亚型着色，带方向箭头。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let cols = (ALL: rgb("#000000"), AML: rgb("#d81e4a"), CLL: rgb("#4cc83a"), CML: rgb("#1f6fd4"), NoL: rgb("#2bc8d8"))
#let pts = (
  (-1.4, 0.65, "AML"), (-1.3, 0.35, "AML"), (-1.2, 0.25, "AML"), (-0.6, 0.45, "AML"),
  (-0.15, 0.1, "AML"), (-1.4, 0.5, "AML"), (-1.35, 0.55, "AML"), (0.15, 0.55, "AML"),
  (-1.3, 0.1, "CLL"), (-0.2, 0.55, "CLL"), (0.45, 0.45, "CLL"), (0.55, 0.3, "CLL"),
  (1.0, 0.35, "CLL"), (1.1, 0.15, "CLL"), (1.3, 0.1, "CLL"), (1.4, -0.1, "CLL"),
  (1.65, -0.2, "CLL"), (1.55, 0.05, "CLL"), (0.7, 0.25, "CLL"), (1.9, 0.1, "CLL"),
  (1.95, -0.1, "CLL"), (1.85, -0.55, "CLL"), (1.25, -0.55, "CLL"), (-0.05, 0.2, "CLL"),
  (-0.7, -0.15, "CML"), (-0.85, -0.25, "CML"), (-0.95, -0.1, "CML"), (-1.05, -0.35, "CML"),
  (-1.2, -0.5, "CML"), (-1.25, -0.75, "CML"), (-0.6, -0.05, "CML"),
  (-0.75, -0.15, "NoL"), (-0.55, 0.0, "NoL"), (-0.8, -0.05, "NoL"), (-0.65, 0.1, "NoL"),
  (-0.85, -0.2, "NoL"), (-0.5, -0.2, "NoL"),
  (0.15, 0.9, "ALL"), (0.45, 0.55, "ALL"), (0.95, 0.65, "ALL"), (0.6, -0.45, "ALL"),
  (1.1, -0.35, "ALL"), (1.2, -0.55, "ALL"), (0.05, -0.25, "ALL"), (-1.55, 0.35, "ALL"),
  (0.35, 0.05, "ALL"),
)
#let bx0 = 130
#let bx1 = 830
#let by0 = 150
#let by1 = 780
#let px(v) = bx0 + (v + 4.2) / 8.4 * (bx1 - bx0)
#let py(v) = by0 + (2.2 - v) / 4.4 * (by1 - by0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), P(bx0, by0), stroke: 1.8pt + black)
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(px(v), by1), P(px(v), by1 + 22), stroke: 1.6pt + black)
    draw.content(P(px(v), by1 + 58), text(size: 5.6pt)[#v], anchor: "center")
  }
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(bx0, py(v)), P(bx0 - 22, py(v)), stroke: 1.6pt + black)
    draw.content(P(bx0 - 48, py(v)), text(size: 5.6pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for (x, y, g) in pts {
    draw.circle(P(px(x), py(y)), radius: 8.5 * u, fill: cols.at(g), stroke: none)
  }
  draw.line(P(px(0), py(0)), P(px(0), py(-1.05)), stroke: 4.5pt + rgb("#8d8d8d"), mark: (end: "stealth", size: 2.9pt))
  draw.line(P(px(0), py(0)), P(px(-1.55), py(0.0)), stroke: 4.5pt + rgb("#f0a0b0"), mark: (end: "stealth", size: 2.9pt))
  draw.line(P(px(-0.9), py(0.2)), P(px(-0.5), py(0.35)), stroke: 4.5pt + rgb("#f0a0b0"), mark: (end: "stealth", size: 2.5pt))
  draw.content(P((bx0 + bx1) / 2, by1 + 110), text(size: 5.8pt)[Comp.1], anchor: "center")
  draw.content(P(bx0 - 160, (by0 + by1) / 2), text(size: 5.8pt, rot(-90deg, reflow: true)[Comp.2]), anchor: "center")
})
