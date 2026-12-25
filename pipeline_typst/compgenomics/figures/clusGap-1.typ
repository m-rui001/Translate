// Gap 统计量曲线（Leukemia 数据）：Gap_k 随聚类数 k 的变化，红色误差棒。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(480, 78), text(size: 6.7pt, weight: "bold")[“Leukemia”数据的 Gap 统计量], anchor: "center")
  let x0 = 162
  let x1 = 880
  let y0 = 148
  let y1 = 800
  // 数据坐标：k ∈ [1,8]，Gap ∈ [0.20, 0.58]
  let px(k) = x0 + (x1 - x0) * (k - 1) / 7
  let py(v) = y1 - (y1 - y0) * (v - 0.20) / 0.38
  let pts = ((1, 0.214, 0.012), (2, 0.362, 0.018), (3, 0.466, 0.016), (4, 0.512, 0.014),
    (5, 0.537, 0.017), (6, 0.556, 0.018), (7, 0.565, 0.018), (8, 0.565, 0.016))
  // 连接线
  draw.line(..pts.map(p => P(px(p.at(0)), py(p.at(1)))), stroke: 1.0pt + black)
  // 点与红色误差棒
  for (k, v, e) in pts {
    draw.line(P(px(k), py(v - e)), P(px(k), py(v + e)), stroke: 1.2pt + rgb("#e02020"))
    draw.line(P(px(k) - 7, py(v - e)), P(px(k) + 7, py(v - e)), stroke: 1.2pt + rgb("#e02020"))
    draw.line(P(px(k) - 7, py(v + e)), P(px(k) + 7, py(v + e)), stroke: 1.2pt + rgb("#e02020"))
    draw.circle(P(px(k), py(v)), radius: 4.2 * u, fill: white, stroke: 1.2pt + black)
    draw.line(P(px(k), y1), P(px(k), y1 + 9), stroke: 1.0pt + black)
    draw.content(P(px(k), y1 + 30), text(size: 5.3pt)[#k], anchor: "center")
  }
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.0pt + black)
  for v in (0.25, 0.35, 0.45, 0.55) {
    draw.line(P(x0 - 9, py(v)), P(x0, py(v)), stroke: 1.0pt + black)
    draw.content(P(x0 - 26, py(v)), text(size: 5.3pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(38, 480), text(size: 6.0pt, rot(-90deg, reflow: true)[Gap#sub[k]]), anchor: "center")
  draw.content(P(520, 905), text(size: 6.0pt)[k], anchor: "center")
})
