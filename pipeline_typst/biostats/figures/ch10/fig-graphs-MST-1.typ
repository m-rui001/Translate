#import "../_vec_common.typ": *
// 最小生成树（红色边，黑色节点）
#fig(640, 400, 10.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 400), fill: white, stroke: none)
  let nodes = ((100, 70), (380, 70), (100, 310), (380, 310), (490, 195), (590, 195))
  let edges = ((0, 1), (0, 2), (3, 4), (1, 3), (4, 5))
  for (a, b) in edges {
    let na = nodes.at(a)
    let nb = nodes.at(b)
    draw.line(P(na.at(0), na.at(1)), P(nb.at(0), nb.at(1)), stroke: (paint: rgb("#e01b1b"), thickness: 10pt))
  }
  for (x, y) in nodes { draw.circle(P(x, y), radius: 13pt, fill: black, stroke: none) }
})
