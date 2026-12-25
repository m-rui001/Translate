#import "../_vec_common.typ": *
// igraph 树状网络：橙色圆形节点与灰色边
#fig(960, 960, 11 / 960, P => {
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let n = ((270, 250, "3"), (130, 505, "1"), (280, 505, "2"), (415, 505, "4"), (340, 710, "5"), (515, 710, "6"))
  let edges = ((0, 1), (0, 2), (0, 3), (3, 4), (3, 5))
  for (a, b) in edges {
    let na = n.at(a)
    let nb = n.at(b)
    draw.line(P(na.at(0), na.at(1)), P(nb.at(0), nb.at(1)), stroke: (paint: rgb("#999999"), thickness: 4pt))
  }
  for (x, y, s) in n {
    draw.circle(P(x, y), radius: 24pt, fill: rgb("#e8642c"), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
    t(P, x, y - 6, s, size: 12pt, anchor: "center")
  }
})
