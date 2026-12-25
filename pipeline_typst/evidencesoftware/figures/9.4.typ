// =====================================================================
// 图 9.4 —— 概率分布之间的关系图
// 原图：figures/9.4.png（1170×1147 px）
// 左侧为离散分布，右侧为连续分布；蓝色箭头及文字给出极限关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.6
#let u = W / 1170
#set page(width: W*1cm, height: 1147 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BL = rgb("#3030c0")
#let RD = rgb("#d02020")

#let node(x, y, t, sz: 10pt) = {
  draw.content(P(x, y), text(size: sz)[#t], anchor: "center")
}
#let arrow(pts, col: BL) = {
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: 1.1pt + col)
  }
  let n = pts.len()
  let (x1, y1) = pts.at(n - 2)
  let (x2, y2) = pts.at(n - 1)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let hl = 15.0
  let hw = 6.0
  let bx = x2 - ux * hl
  let by = y2 - uy * hl
  draw.line(P(bx - uy * hw, by + ux * hw), P(x2, y2), stroke: 1pt + col)
  draw.line(P(bx + uy * hw, by - ux * hw), P(x2, y2), stroke: 1pt + col)
  draw.line(P(bx - uy * hw, by + ux * hw), P(bx + uy * hw, by - ux * hw), stroke: 1pt + col)
}
#let curvePts(x1, y1, x2, y2, bend: 0, n: 24) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / l
  let ny = dx / l
  let mx = (x1 + x2) / 2 + nx * bend
  let my = (y1 + y2) / 2 + ny * bend
  let out = ()
  for i in range(n + 1) {
    let t = i / n
    let xx = (1 - t) * (1 - t) * x1 + 2 * t * (1 - t) * mx + t * t * x2
    let yy = (1 - t) * (1 - t) * y1 + 2 * t * (1 - t) * my + t * t * y2
    out.push((xx, yy))
  }
  out
}
#let lbl(x, y, t) = { draw.content(P(x, y), text(size: 9pt, fill: K)[#t], anchor: "west") }

#context canvas({
  draw.rect(P(0, 0), P(1170, 1147), fill: white, stroke: none)
  // 节点
  node(390, 55, [Beta binomial(θ, n)])
  node(713, 55, [均匀])
  node(392, 230, [Binomial(n, p)])
  node(722, 230, [Beta(a, b)])
  node(352, 435, [Poisson(λ)])
  node(632, 600, [Normal(μ, σ)])
  node(215, 770, [Negative binomial(k, μ)])
  node(630, 770, [Gamma(shape, scale)])
  node(1000, 770, [Log normal(μ, σ)])
  node(215, 940, [Geometric(p)])
  node(630, 940, [Exponential(λ)])
  draw.content(P(215, 1075), text(size: 11.5pt, fill: RD)[离散], anchor: "center")
  draw.content(P(630, 1075), text(size: 11.5pt, fill: RD)[连续], anchor: "center")

  // 蓝色箭头
  arrow(curvePts(390, 80, 390, 205))
  arrow(curvePts(372, 252, 357, 410))
  arrow(curvePts(452, 250, 590, 580, bend: -47))
  arrow(curvePts(372, 455, 520, 580, bend: 20))
  arrow(curvePts(713, 205, 713, 80))
  arrow(curvePts(703, 255, 645, 580, bend: 8))
  arrow(curvePts(258, 750, 346, 458, bend: 38))
  arrow(curvePts(215, 795, 215, 915))
  arrow(curvePts(630, 628, 630, 745))
  arrow(curvePts(676, 610, 910, 735, bend: -28))
  arrow(curvePts(630, 795, 630, 915))

  // 关系标注
  lbl(425, 145, [大 θ])
  lbl(405, 305, [大样本 n])
  lbl(412, 350, [小 p])
  lbl(590, 400, [大样本 n])
  lbl(448, 520, [大 λ])
  lbl(740, 145, [a=b=1])
  lbl(755, 440, [大 a 与 b])
  lbl(332, 585, [大 k])
  lbl(240, 875, [k=1])
  lbl(668, 688, [大形状])
  lbl(660, 875, [shape=1])
})
