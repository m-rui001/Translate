#import "../_vec_common.typ": *
// 斯坦纳树网络：圆形与方形橙色节点（3、4 为方形）
#fig(640, 720, 9.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 720), fill: rgb("#ebebeb"), stroke: none)
  let n = ((255, 75, "3"), (60, 215, "1"), (185, 215, "2"), (260, 220, "4"), (215, 435, "5"), (355, 435, "6"))
  let edges = ((0, 1), (0, 2), (0, 3), (3, 4), (3, 5))
  for (a, b) in edges {
    let na = n.at(a)
    let nb = n.at(b)
    draw.line(P(na.at(0), na.at(1)), P(nb.at(0), nb.at(1)), stroke: (paint: rgb("#8a8a8a"), thickness: 8pt))
  }
  for (x, y, s) in n {
    if s == "3" or s == "4" {
      draw.rect(P(x - 20, y - 20), P(x + 20, y + 20), fill: rgb("#f08050"), stroke: (paint: rgb("#333333"), thickness: 1.2pt))
    } else {
      draw.circle(P(x, y), radius: 17pt, fill: rgb("#f08050"), stroke: (paint: rgb("#333333"), thickness: 1.2pt))
    }
    t(P, x, y - 6, s, size: 12pt, anchor: "center")
  }
})
