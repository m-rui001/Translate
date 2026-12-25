// 图 11.5：有（左）无（右）输入特征缩放时的梯度下降
#import "../fig_common.typ": *
#let W = 1381
#let H = 540
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let axes(ox, oy) = {
    draw.line(P(ox, oy), P(ox, 40), stroke: (paint: black, thickness: 2.2pt))
    poly(P, ((ox - 10, 60), (ox, 34), (ox + 10, 60)), fill: black, stroke: none, close: true)
    draw.line(P(ox, oy), P(ox + 470, oy), stroke: (paint: black, thickness: 2.2pt))
    poly(P, ((ox + 450, oy - 10), (ox + 478, oy), (ox + 450, oy + 10)), fill: black, stroke: none, close: true)
  }
  let th(cx, cy, s) = {
    draw.content(P(cx - 22, cy - 14), [θ#sub[2]], anchor: "center", padding: 0pt)
    draw.content(P(cx + 30, cy - 14), [θ#sub[1]], anchor: "center", padding: 0pt)
  }
  // 左图：圆等高线
  axes(25, 505)
  th(60, 40, 0)
  let cx1 = 345
  let cy1 = 305
  let cols = (rgb("#0b3d62"), rgb("#2b7fb8"), rgb("#7fb2d8"), rgb("#c0d4ec"), white)
  for (i, r) in (225, 175, 128, 82, 40).enumerate() {
    draw.circle(P(cx1, cy1), radius: r * u, fill: cols.at(i), stroke: rgb("#1a4a6a"), w: 1pt)
  }
  // 左图下降路径
  let path1 = ((240, 180), (275, 270), (310, 310), (345, 340), (375, 370))
  for i in range(path1.len() - 1) { ln(P, path1.at(i).at(0), path1.at(i).at(1), path1.at(i + 1).at(0), path1.at(i + 1).at(1), color: black, w: 1.6pt) }
  for (x, y) in path1 { draw.circle(P(x, y), radius: 8 * u, fill: rgb("#e03030"), stroke: none) }
  // 右图：椭圆等高线
  axes(715, 505)
  th(750, 40, 0)
  let cx2 = 1130
  let cy2 = 340
  let ells = ((440, 128), (350, 102), (255, 76), (160, 50), (75, 24))
  for (i, (rx, ry)) in ells.enumerate() {
    draw.circle(P(cx2, cy2), radius: (rx * u, ry * u), fill: cols.at(i), stroke: rgb("#1a4a6a"), w: 1pt)
  }
  let path2 = ((1060, 220), (1070, 300), (1095, 345), (1150, 365), (1215, 365))
  for i in range(path2.len() - 1) { ln(P, path2.at(i).at(0), path2.at(i).at(1), path2.at(i + 1).at(0), path2.at(i + 1).at(1), color: black, w: 1.6pt) }
  for (x, y) in path2 { draw.circle(P(x, y), radius: 8 * u, fill: rgb("#e03030"), stroke: none) }
  // 右图水平箭头
  arrow(P, 1215, 365, 1330, 365, w: 1.6pt, size: 7pt)
  // 图例（右上角颜色条）
  let lx = 800
  let ly = 22
  for (i, c) in (rgb("#f2f2f2"), rgb("#c0d4ec"), rgb("#7fb2d8"), rgb("#2b7fb8"), rgb("#0b3d62")).enumerate() {
    draw.rect(P(lx + i * 62, ly), P(lx + (i + 1) * 62, ly + 38), fill: c, stroke: rgb("#555555"), w: 0.7pt)
  }
  draw.content(P(lx + 330, ly + 19), text(size: 14pt, weight: "bold", "代价"), anchor: "west", padding: 0pt)
})
