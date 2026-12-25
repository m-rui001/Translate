// 图 19.10：边权重（bootnet 非参数自助法，按样本估计值排序的边权区间图）
// 原图 767×474 px；灰色带为 95% 置信区间，深红折线/圆点为样本估计值，顶部灰条标题 "边"。
#import "/figures/ch1922_util.typ": *
#let W = 767
#let H = 474
#let u = 12.8cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 7.5pt, fill: INK)
#let EDGE_RED = rgb("#a52c2c")
#let BAND = rgb("#e6e6e6")
#let STRIP = rgb("#d9d9d9")
#let GRIDC = rgb("#ebebeb")

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 面板与标题条
  let x0 = 176
  let x1 = 754
  let yt = 11
  let yb = 438
  draw.rect(P(x0, yt), P(x1, yb), fill: white, stroke: 1pt + INK)
  draw.rect(P(x0, yt), P(x1, yt + 27), fill: STRIP, stroke: 1pt + INK)
  T(P, (x0 + x1) / 2, yt + 14, "边", size: 9pt)
  // 15 条边（自上而下，按原图顺序）；x = 样本值，ci 为 95% CI（大致对称）
  let rows = (
    ("Competence--Emotion", 0.320, 0.295, 0.345),
    ("Competence--Autonomy", 0.312, 0.286, 0.338),
    ("Competence--Motivation", 0.305, 0.278, 0.332),
    ("Autonomy--Motivation", 0.288, 0.252, 0.324),
    ("Emotion--Motivation", 0.150, 0.123, 0.181),
    ("Autonomy--SRL", 0.138, 0.110, 0.169),
    ("Relatedness--Autonomy", 0.135, 0.105, 0.166),
    ("Motivation--SRL", 0.134, 0.103, 0.166),
    ("Relatedness--Emotion", 0.102, 0.071, 0.134),
    ("Relatedness--Competence", 0.083, 0.051, 0.117),
    ("Competence--SRL", 0.045, 0.011, 0.084),
    ("Relatedness--Motivation", 0.039, 0.004, 0.076),
    ("Relatedness--SRL", 0.035, -0.001, 0.075),
    ("Autonomy--Emotion", 0.018, -0.021, 0.064),
    ("Emotion--SRL", -0.014, -0.055, 0.030),
  )
  let xm(v) = x0 + (v + 0.075) / 0.41 * (x1 - x0)
  // 纵向网格（0.0,0.1,0.2,0.3）
  for (v, lab) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3")) {
    let xx = xm(v)
    draw.line(P(xx, yt + 28), P(xx, yb), stroke: 0.8pt + GRIDC)
    draw.line(P(xx, yb), P(xx, yb + 5), stroke: 1pt + INK)
    T(P, xx, yb + 20, lab, size: 7.5pt)
  }
  // 行标签、灰色 CI 带、点与连线
  let pts = ()
  for (i, r) in rows.enumerate() {
    let (name, v, lo, hi) = r
    let yy = yt + 48 + i * 25.2
    T(P, x0 - 6, yy, name, size: 7.0pt, anchor: "east")
    draw.line(P(xm(lo), yy - 8), P(xm(hi), yy + 8), stroke: 8pt + BAND)
    pts.push((xm(v), yy))
  }
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 1.4pt + EDGE_RED)
  for q in pts {
    draw.circle(P(q.at(0), q.at(1)), radius: 2.8 * u, fill: EDGE_RED, stroke: none)
  }
})
