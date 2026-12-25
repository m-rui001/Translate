#import "../_vec_common.typ": *
// 最小生成树（蓝色边，黑色节点）
#fig(640, 400, 10.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 400), fill: white, stroke: none)
  let nodes = ((100, 70), (380, 70), (100, 310), (380, 310), (490, 195), (590, 195))
  let edges = ((0, 2), (2, 3), (1, 4), (3, 4), (4, 5))
  for (a, b) in edges {
    let na = nodes.at(a)
    let nb = nodes.at(b)
    draw.line(P(na.at(0), na.at(1)), P(nb.at(0), nb.at(1)), stroke: (paint: rgb("#3f8fc4"), thickness: 10pt))
  }
  for (x, y) in nodes { draw.circle(P(x, y), radius: 13pt, fill: black, stroke: none) }
})
