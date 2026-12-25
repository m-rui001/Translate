#import "../_vec_common.typ": *
// 趋化因子子网络：节点为基因（紫色标签 + 橙色小点），边为灰色连线
#fig(640, 720, 9.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 720), fill: white, stroke: none)
  for x in (120, 230, 340, 450, 560) { draw.line(P(x, 30), P(x, 660), stroke: (paint: rgb("#ebebeb"), thickness: 0.7pt)) }
  for y in (80, 230, 380, 530, 650) { draw.line(P(60, y), P(610, y), stroke: (paint: rgb("#ebebeb"), thickness: 0.7pt)) }
  draw.rect(P(60, 30), P(610, 660), fill: none, stroke: (paint: rgb("#666666"), thickness: 1pt))
  let nodes = (("EED", 105, 90), ("THBD", 330, 75), ("ITGA4", 130, 255), ("SRGN", 420, 160),
    ("PF4", 380, 220), ("CCR7", 240, 300), ("CD44", 65, 305), ("CXCR3", 215, 390),
    ("CXCR5", 270, 480), ("CXCL13", 210, 515), ("CCL19", 280, 570), ("IRF4", 315, 430), ("CXCR5", 290, 560))
  let edges = ((0, 2), (0, 5), (2, 5), (2, 6), (3, 4), (3, 5), (4, 5), (4, 7), (4, 8), (5, 7), (5, 8), (5, 9),
    (5, 10), (5, 11), (7, 8), (7, 9), (7, 10), (7, 11), (8, 9), (8, 10), (8, 11), (9, 10), (9, 11), (10, 11),
    (1, 4), (1, 7), (1, 8), (3, 8))
  let map = (:)
  for (i, n) in nodes.enumerate() { map.insert(str(i), n) }
  for (a, b) in edges {
    let na = nodes.at(a)
    let nb = nodes.at(b)
    draw.line(P(na.at(1), na.at(2)), P(nb.at(1), nb.at(2)), stroke: (paint: rgb("#555555"), thickness: 2.2pt))
  }
  for (s, x, y) in nodes {
    draw.circle(P(x, y), radius: 4.5pt, fill: rgb("#f5a623"), stroke: (paint: rgb("#b06a00"), thickness: 0.8pt))
    t(P, x - 2, y - 18, s, size: 12pt, fill: rgb("#5b2a9a"))
  }
  t(P, 300, 695, [x], size: 11pt, anchor: "center")
  t(P, 20, 345, [y], size: 11pt, anchor: "center", rot: -90deg)
  for (x, s) in ((100, [-2]), (230, [0]), (360, [2]), (490, [4])) { t(P, x, 675, s, size: 8pt, anchor: "center") }
  for (y, s) in ((90, [2]), (230, [1]), (390, [0]), (545, [-1])) { t(P, 52, y, s, size: 8pt, anchor: "end") }
})
