// t-SNE 降维后的样本分布散点图（按白血病亚型着色：ALL/AML/CLL/CML/NoL）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let cols = (ALL: rgb("#111111"), AML: rgb("#e03050"), CLL: rgb("#3cd030"), CML: rgb("#1f6fd4"), NoL: rgb("#30d8e8"))
// 各簇样本点坐标（tsne_out$Y[,1], tsne_out$Y[,2]）
#let pts = (
  // ALL 黑（上方中央）
  (-1.5, 12.0, "ALL"), (-0.6, 12.5, "ALL"), (-0.3, 13.0, "ALL"), (0.4, 12.2, "ALL"),
  (-0.9, 10.5, "ALL"), (-0.4, 11.0, "ALL"), (0.0, 11.5, "ALL"), (-0.5, 9.5, "ALL"),
  (0.5, 11.2, "ALL"), (0.2, 13.2, "ALL"), (0.7, 12.5, "ALL"),
  // AML 红（中央）
  (-4.5, 3.5, "AML"), (-2.5, 2.8, "AML"), (-1.7, 3.0, "AML"), (-1.7, 3.8, "AML"),
  (-1.7, 4.2, "AML"), (-0.4, -0.8, "AML"), (-0.2, -0.5, "AML"), (-0.1, 0.0, "AML"),
  (0.2, 1.8, "AML"), (0.5, -3.2, "AML"), (0.6, -2.7, "AML"), (0.1, -2.5, "AML"),
  (1.0, -0.8, "AML"), (-1.5, 2.8, "AML"),
  // CLL 绿（左侧）
  (-12.3, 4.0, "CLL"), (-12.6, 3.4, "CLL"), (-11.8, 3.2, "CLL"), (-11.6, 2.2, "CLL"),
  (-12.4, 4.4, "CLL"), (-11.0, 4.5, "CLL"), (-11.0, 3.4, "CLL"), (-12.8, 3.9, "CLL"),
  (-12.0, 2.9, "CLL"), (-11.5, 3.8, "CLL"), (-11.6, 2.6, "CLL"),
  // CML 蓝（右下）
  (6.0, -5.0, "CML"), (6.3, -5.4, "CML"), (6.7, -4.0, "CML"), (6.5, -3.2, "CML"),
  (7.4, -3.9, "CML"), (7.8, -4.5, "CML"), (7.6, -2.6, "CML"), (8.0, -4.4, "CML"),
  (8.2, -5.6, "CML"), (8.0, -7.2, "CML"), (8.6, -5.6, "CML"), (9.8, -3.5, "CML"),
  (8.4, -6.0, "CML"), (9.0, -5.3, "CML"), (10.0, -3.8, "CML"),
  // NoL 青（右下角 CML 附近）
  (4.5, -10.8, "NoL"), (5.5, -10.2, "NoL"), (6.5, -10.8, "NoL"), (6.7, -11.5, "NoL"),
  (5.6, -11.5, "NoL"), (6.2, -11.8, "NoL"), (6.3, -12.0, "NoL"), (5.8, -10.5, "NoL"),
  (7.0, -11.7, "NoL"), (6.8, -10.1, "NoL"),
)
#let x0 = 120
#let x1 = 878
#let y0 = 130
#let y1 = 756
#let px(v) = x0 + (v + 15) / 27 * (x1 - x0)
#let py(v) = y1 - (v + 14) / 28 * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2pt + black)
  for (x, y, g) in pts {
    draw.circle(P(px(x), py(y)), radius: 8.2 * u, fill: cols.at(g), stroke: none)
  }
  for v in (-15, -10, -5, 0, 5, 10) {
    draw.line(P(px(v), y1), P(px(v), y1 + 18), stroke: 2pt + black)
    draw.content(P(px(v), y1 + 56), text(size: 12.0pt)[#v], anchor: "center")
  }
  for v in (-10, -5, 0, 5, 10) {
    draw.line(P(x0, py(v)), P(x0 - 18, py(v)), stroke: 2pt + black)
    draw.content(P(x0 - 54, py(v)), text(size: 12.0pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 910), text(size: 12.8pt)[tsne_out\$Y\[,1\]], anchor: "center")
  draw.content(P(38, (y0 + y1) / 2), text(size: 12.8pt, rot(-90deg, reflow: true)[tsne_out\$Y\[,2\]]), anchor: "center")
  // 图例（左下角）
  let lx = 150
  let ly = 520
  for (i, g) in ("ALL", "AML", "CLL", "CML", "NoL").enumerate() {
    let yy = ly + i * 52
    draw.rect(P(lx, yy), P(lx + 40, yy + 32), fill: cols.at(g), stroke: none)
    draw.content(P(lx + 56, yy - 2), text(size: 11.3pt)[#g], anchor: "west")
  }
})
