#import "../_vec_common.typ": *
// 简单树形网络（编号 1–6 节点，紫色圆点）
#fig(480, 480, 9 / 480, P => {
  draw.rect(P(0, 0), P(480, 480), fill: rgb("#ebebeb"), stroke: none)
  let n3 = (200, 40)
  let n1 = (75, 270)
  let n2 = (200, 270)
  let n4 = (320, 260)
  let n5 = (210, 430)
  let n6 = (410, 430)
  for (a, b) in ((n3, n1), (n3, n2), (n3, n4), (n4, n5), (n4, n6)) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: black, thickness: 2.4pt))
  }
  let node(x, y, s) = {
    draw.circle(P(x, y), radius: 20pt, fill: rgb("#8b5cf6"), stroke: none)
    t(P, x, y - 7, s, size: 11pt, anchor: "center", fill: white)
  }
  node(n1.at(0), n1.at(1), [1])
  node(n2.at(0), n2.at(1), [2])
  node(n3.at(0), n3.at(1), [3])
  node(n4.at(0), n4.at(1), [4])
  node(n5.at(0), n5.at(1), [5])
  node(n6.at(0), n6.at(1), [6])
})
