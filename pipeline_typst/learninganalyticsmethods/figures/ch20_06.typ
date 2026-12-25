// 图 20.6：主成分分析（PCA）几何示意（左：原始正交坐标轴上的点云及其投影；右：旋转后的坐标轴上的同一批点）
// 原图 735×269 px；11 个黑点构成斜向椭圆点云，虚线箭头表示点到两条坐标轴的投影。
#import "/figures/ch1922_util.typ": *
#let W = 735
#let H = 269
#let u = 12.6cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 7pt, fill: INK)
#let DOTS = rgb("#1b1b1b")

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 左图坐标轴（L 形原点在左下）
  draw.line(P(8, 14), P(8, 259), stroke: 1.1pt + INK)
  draw.line(P(8, 257), P(288, 257), stroke: 1.1pt + INK)
  // 右图旋转后的坐标轴（原点在底部中央）
  draw.line(P(478, 250), P(347, 14), stroke: 1.1pt + INK)
  draw.line(P(478, 250), P(717, 189), stroke: 1.1pt + INK)
  // 点云（右侧为左侧整体右移 473 px）
  let pts = (
    (64.5, 181.5), (81.5, 158.5), (102.5, 175.5), (123.5, 134.5), (129, 161),
    (151, 140.5), (167.5, 122), (173, 166.5), (186.5, 140), (204.5, 106), (224, 125),
  )
  for q in pts {
    draw.circle(P(q.at(0), q.at(1)), radius: 2.4 * u, fill: DOTS, stroke: none)
    draw.circle(P(q.at(0) + 473, q.at(1)), radius: 2.4 * u, fill: DOTS, stroke: none)
  }
  // 左图投影虚线（到 y 轴、x 轴）
  draw.line(P(63, 181.5), P(10, 181.5), stroke: (paint: INK, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: INK, scale: 0.4))
  draw.line(P(64.5, 183), P(64.5, 255), stroke: (paint: INK, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: INK, scale: 0.4))
  // 右图投影虚线（到两条旋转轴）
  draw.line(P(536, 181.5), P(464, 223), stroke: (paint: INK, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: INK, scale: 0.4))
  draw.line(P(537.5, 183), P(549.5, 231), stroke: (paint: INK, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: INK, scale: 0.4))
})
