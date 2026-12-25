// 图 11.6：随机梯度下降（SGD）在损失等高线上的轨迹
#import "../fig_common.typ": *
#let W = 920
#let H = 787
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(22, 760), P(22, 30), stroke: (paint: black, thickness: 2.2pt))
  poly(P, ((12, 50), (22, 24), (32, 50)), fill: black, stroke: none, close: true)
  draw.line(P(22, 760), P(710, 760), stroke: (paint: black, thickness: 2.2pt))
  poly(P, ((690, 750), (716, 760), (690, 770)), fill: black, stroke: none, close: true)
  draw.content(P(46, 36), [θ#sub[2]], anchor: "center", padding: 0pt)
  draw.content(P(695, 746), [θ#sub[1]], anchor: "center", padding: 0pt)
  // 同心圆等高线
  let cx = 390
  let cy = 420
  let cols = (rgb("#0b3d62"), rgb("#2b7fb8"), rgb("#7fb2d8"), rgb("#c0d4ec"), white)
  for (i, r) in (300, 240, 180, 118, 62).enumerate() {
    draw.circle(P(cx, cy), radius: r * u, fill: cols.at(i), stroke: rgb("#1a4a6a"), w: 1pt)
  }
  // 折线轨迹（不规则抖动）
  let path = ((205, 210), (270, 220), (255, 285), (240, 290), (310, 345), (280, 355), (295, 390), (330, 385), (360, 370), (335, 435), (370, 465), (425, 455), (365, 365), (415, 380), (425, 462))
  for i in range(path.len() - 1) { ln(P, path.at(i).at(0), path.at(i).at(1), path.at(i + 1).at(0), path.at(i + 1).at(1), color: black, w: 1.8pt) }
  for (x, y) in path { draw.circle(P(x, y), radius: 9 * u, fill: rgb("#e03030"), stroke: none) }
  arrow(P, 425, 462, 425, 490, w: 1.6pt, size: 6pt)
  // 右侧 Cost 色条
  draw.content(P(870, 80), text(size: 18pt, weight: "bold", "代价"), anchor: "center", padding: 0pt)
  for (i, c) in (rgb("#0b3d62"), rgb("#2b7fb8"), rgb("#7fb2d8"), rgb("#c0d4ec"), rgb("#f2f2f2")).enumerate() {
    draw.rect(P(850, 130 + i * 58), P(905, 188 + i * 58), fill: c, stroke: rgb("#555555"), w: 0.7pt)
  }
})
