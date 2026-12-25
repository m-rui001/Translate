// 图 19.4：中心性图（bootnet 中心性估计，ExpectedInfluence 与 Strength 两个面板）
// 原图 768×474 px；每个面板为折线连接的中心性标准分数（黑点 + 黑线），灰白网格。
#import "/figures/ch1922_util.typ": *
#let W = 768
#let H = 474
#let u = 12.8cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 7pt, fill: INK)
#let BORDER = rgb("#b3b3b3")
#let GRIDC = rgb("#efefef")

// 单个中心性面板：title 标题条，pts 为 (节点名, 值) 列表（自上而下），范围/刻度固定
#let cent-panel(P, u, x0, x1, title, pts, show-y: false) = {
  let yt = 36
  let yb = 408
  let xl = x0 + 126
  let xr = x1 - 14
  let lo = -1.3
  let hi = 1.5
  let xv(v) = xl + (v - lo) / (hi - lo) * (xr - xl)
  // 面板外框 + 顶标题条
  draw.rect(P(x0 + 6, yt), P(x1 - 6, yb), fill: white, stroke: 0.9pt + BORDER)
  draw.rect(P(x0 + 6, yt), P(x1 - 6, yt + 28), fill: rgb("#ededed"), stroke: 0.9pt + BORDER)
  T(P, (x0 + x1) / 2, yt + 15, title, size: 8.2pt)
  // 竖向网格与 x 轴刻度
  for t in (-1.0, -0.5, 0.0, 0.5, 1.0) {
    draw.line(P(xv(t), yt + 29), P(xv(t), yb), stroke: 0.8pt + GRIDC)
  }
  let labs = ("-1.0", "-0.5", "0.0", "0.5", "1.0")
  for (i, t) in (-1.0, -0.5, 0.0, 0.5, 1.0).enumerate() {
    T(P, xv(t), yb + 16, labs.at(i), size: 7.5pt)
  }
  // 折线与点
  let pts2 = ()
  for (i, item) in pts.enumerate() {
    let (name, val) = item
    let yy = yt + 52 + i * 62
    pts2.push((xv(val), yy))
    if show-y {
      T(P, xl - 8, yy, name, size: 8.0pt, anchor: "east")
    }
  }
  draw.line(..pts2.map(q => P(q.at(0), q.at(1))), stroke: 1.25pt + INK)
  for q in pts2 {
    draw.circle(P(q.at(0), q.at(1)), radius: 3.6 * u, fill: INK, stroke: none)
  }
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 纵轴自上而下顺序：SRL、Relatedness、Motivation、Emotion、Competence、Autonomy
  let pts1 = (
    ("SRL", -1.04),
    ("Relatedness", -0.92),
    ("Motivation", 0.55),
    ("Emotion", -0.41),
    ("Competence", 1.24),
    ("Autonomy", 0.68),
  )
  let pts2 = (
    ("SRL", -1.06),
    ("Relatedness", -0.92),
    ("Motivation", 0.60),
    ("Emotion", -0.43),
    ("Competence", 1.30),
    ("Autonomy", 0.70),
  )
  cent-panel(P, u, 0, 384, "预期影响", pts1, show-y: true)
  cent-panel(P, u, 384, 768, "强度", pts2, show-y: false)
})
