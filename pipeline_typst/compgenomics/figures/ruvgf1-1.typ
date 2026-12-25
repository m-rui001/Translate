// RUV 诊断图 2（步骤 2）：RUVg 采用不同 k=1..4 时样本在 PC1/PC2 上的分布。原图 1536×960（2×2 面板）。
#set page(width: 16cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1536
#let P(x, y) = (x * u, -y * u)

// 四个面板的数据：标签位置 (x, y, label, is_ctrl)
#let panels = (
  (360, 250, "使用 RUVg，k = 1", "PC 1 (25.96%)", "PC 2 (13.42%)", (
    (-0.28, 0.02, "CASE_1", false), (-0.27, 0.02, "CASE_2", false), (-0.26, 0.01, "CASE_3", false),
    (-0.29, 0.01, "CASE_4", false), (0.02, -0.82, "CASE_5", false),
    (0.02, 0.22, "CTRL_1", true), (0.06, 0.24, "CTRL_2", true), (0.08, 0.20, "CTRL_3", true),
    (0.10, 0.19, "CTRL_4", true), (0.06, 0.21, "CTRL_5", true), (0.2, 0.10, "CTRL_6", true),
  )),
  (1120, 250, "使用 RUVg，k = 2", "PC 1 (18.68%)", "PC 2 (16.19%)", (
    (-0.10, 0.62, "CASE_1", false), (-0.04, 0.42, "CASE_4", false), (-0.14, 0.05, "CASE_2", false),
    (-0.08, -0.12, "CASE_3", false), (0.82, 0.10, "CASE_5", false),
    (-0.30, 0.28, "CTRL_3", true), (-0.30, 0.20, "CTRL_4", true), (-0.28, 0.12, "CTRL_2", true),
    (-0.30, 0.06, "CTRL_1", true), (-0.26, -0.14, "CTRL_5", true), (-0.22, -0.20, "CTRL_6", true),
  )),
  (360, 750, "使用 RUVg，k = 3", "PC 1 (19.88%)", "PC 2 (17.62%)", (
    (-0.40, 0.50, "CASE_4", false), (-0.05, 0.12, "CASE_2", false), (-0.22, -0.02, "CASE_5", false),
    (0.30, 0.10, "CASE_3", false), (-0.62, -0.32, "CASE_1", false),
    (-0.32, 0.40, "CTRL_5", true), (-0.10, 0.18, "CTRL_2", true), (-0.08, 0.16, "CTRL_1", true),
    (-0.26, -0.16, "CTRL_3", true), (-0.02, -0.52, "CTRL_4", true),
  )),
  (1120, 750, "使用 RUVg，k = 4", "PC 1 (22.69%)", "PC 2 (20.79%)", (
    (-0.45, 0.35, "CASE_1", false), (-0.08, 0.06, "CASE_5", false), (-0.06, 0.04, "CASE_2", false),
    (0.20, -0.06, "CASE_3", false), (-0.05, -0.28, "CASE_4", false),
    (-0.27, 0.52, "CTRL_3", true), (0.28, 0.32, "CTRL_4", true), (0.02, -0.13, "CTRL_1", true),
    (0.06, -0.17, "CTRL_2", true), (-0.42, -0.52, "CTRL_5", true),
  )),
)

#let draw-scatter(cx, cy, title, xlab, ylab, labs) = {
  let hw = 196
  let hh = 128
  let xa = cx - hw
  let xb = cx + hw
  let ya = cy - hh
  let yb = cy + hh
  let px(v) = xa + (v + 1.1) / 2.2 * (xb - xa)
  let py(v) = yb - (v + 1.1) / 2.2 * (yb - ya)
  draw.content(P(cx, ya - 28), text(size: 7.1pt, weight: "bold")[#title], anchor: "center")
  draw.line(P(xa, ya), P(xb, ya), P(xb, yb), P(xa, yb), P(xa, ya), stroke: 1.5pt + black)
  for v in (-1.0, -0.5, 0.0, 0.5, 1.0) {
    draw.line(P(px(v), yb), P(px(v), yb + 8), stroke: 1.4pt + black)
    draw.content(P(px(v), yb + 26), text(size: 4.4pt)[#v], anchor: "center")
    draw.line(P(xa, py(v)), P(xa - 8, py(v)), stroke: 1.4pt + black)
  }
  for (x, y, s, is-ctrl) in labs {
    let col = if is-ctrl { rgb("#c03030") } else { black }
    draw.content(P(px(x), py(y)), text(size: 4.6pt, fill: col)[#s], anchor: "center")
  }
  draw.content(P(cx, yb + 58), text(size: 5.3pt)[#xlab], anchor: "center")
  draw.content(P(xa - 62, cy), text(size: 5.3pt, rot(-90deg, reflow: true)[#ylab]), anchor: "center")
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  for (cx, cy, title, xl, yl, labs) in panels {
    draw-scatter(cx, cy, title, xl, yl, labs)
  }
})
