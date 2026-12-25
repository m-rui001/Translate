// 有无 RUVg 校正的主成分散点对比（左：without RUVg, PC1 27.3%；右：with RUVg, PC1 25.96%）。原图 1536×960。
#set page(width: 16cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1536
#let P(x, y) = (x * u, -y * u)

#let panel(cx, title, xlab, ylab, labs) = {
  let xa = cx - 330
  let xb = cx + 330
  let ya = 140
  let yb = 700
  let px(v) = xa + (v + 0.6) / 1.2 * (xb - xa)
  let py(v) = yb - (v + 1.1) / 1.9 * (yb - ya)
  draw.content(P(cx, 60), text(size: 10.0pt, weight: "bold")[#title], anchor: "center")
  draw.line(P(xa, ya), P(xb, ya), P(xb, yb), P(xa, yb), P(xa, ya), stroke: 1.6pt + black)
  for v in (-0.4, -0.2, 0.0, 0.2, 0.4) {
    draw.line(P(px(v), yb), P(px(v), yb + 10), stroke: 1.5pt + black)
    draw.content(P(px(v), yb + 40), text(size: 7.1pt)[#v], anchor: "center")
  }
  for v in (-1.0, -0.5, 0.0, 0.5) {
    draw.line(P(xa, py(v)), P(xa - 10, py(v)), stroke: 1.5pt + black)
    draw.content(P(xa - 28, py(v)), text(size: 7.1pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for (x, y, s, is-ctrl) in labs {
    let col = if is-ctrl { rgb("#c03030") } else { black }
    draw.content(P(px(x), py(y)), text(size: 7.1pt, fill: col)[#s], anchor: "center")
  }
  draw.content(P(cx, 900), text(size: 8.0pt)[#xlab], anchor: "center")
  draw.content(P(xa - 120, (ya + yb) / 2), text(size: 8.0pt, rot(-90deg, reflow: true)[#ylab]), anchor: "center")
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  panel(420, "无 RUVg", "PC 1 (27.3%)", "PC 2 (14.38%)", (
    (-0.30, 0.52, "CASE_1", false), (-0.45, 0.05, "CASE_4", false),
    (-0.45, 0.0, "CASE_2", false), (-0.43, 0.0, "CASE_3", false),
    (0.02, 0.20, "CASE_5", false), (0.24, 0.45, "CTRL_1", true),
    (0.26, 0.41, "CTRL_2", true), (0.12, -0.30, "CTRL_3", true),
    (0.12, -0.34, "CTRL_4", true), (0.0, -0.75, "CTRL_5", true),
  ))
  panel(1120, "使用 RUVg", "PC 1 (25.96%)", "PC 2 (13.42%)", (
    (-0.32, 0.07, "CASE_1", false), (-0.32, 0.05, "CASE_4", false),
    (-0.30, 0.0, "CASE_2", false), (-0.30, 0.02, "CASE_3", false),
    (0.02, -0.9, "CASE_5", false), (-0.24, 0.22, "CTRL_2", true),
    (-0.20, 0.20, "CTRL_1", true), (0.25, 0.18, "CTRL_3", true),
    (0.26, 0.14, "CTRL_5", true), (0.27, 0.10, "CTRL_4", true),
  ))
})
