// 图 8.23  A* 算法示例（带启发值的图搜索）
// 原图 1358×1085
#import "_kit.typ": *
#fig(1358, 1085, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, curve) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.curve)
  let redc = rgb("#e34a4a")
  let lred = rgb("#f9d7d7")
  let line = rgb("#e04040")
  let node = rgb("#eef4f8")
  // 节点：名称、启发值、坐标
  let nodes = (
    ("A", "10", (80, 68)),
    ("B", "8", (610, 68)),
    ("C", "3", (1280, 132)),
    ("D", "6", (1108, 400)),
    ("E", "1", (510, 500)),
    ("F", "4", (250, 438)),
    ("G", "5", (332, 900)),
    ("H", "4", (900, 500)),
    ("I", "2", (1192, 790)),
    ("J", "3", (802, 832)),
    ("K", "", (1108, 1012)),
  )
  // 边：起点索引、终点索引、权重、控制点（曲线弯度）
  let edges = (
    (0, 1, "3", ()),
    (1, 2, "7", ()),
    (0, 4, "1", ()),
    (0, 5, "5", (150, 300)),
    (1, 3, "8", ()),
    (2, 3, "4", ()),
    (3, 8, "6", (1230, 590)),
    (4, 5, "6", ()),
    (4, 7, "2", ()),
    (5, 6, "5", (240, 650)),
    (6, 9, "4", ()),
    (9, 7, "2", ()),
    (7, 8, "1", ()),
    (9, 10, "5", ()),
    (10, 8, "2", ()),
  )
  // 先画边
  for (a, b, w, ctrl) in edges {
    let pa = nodes.at(a).at(2)
    let pb = nodes.at(b).at(2)
    if ctrl == () {
      ln(pa, pb, stroke: st(line, 2.4pt))
    } else {
      curve((pa, ctrl, pb), stroke: st(line, 2.4pt))
    }
  }
  // 权重标签框（放在边中点附近）
  for (i, e) in edges.enumerate() {
    let (a, b, w, ctrl) = e
    let pa = nodes.at(a).at(2)
    let pb = nodes.at(b).at(2)
    let mx = (pa.at(0) + pb.at(0)) / 2
    let my = (pa.at(1) + pb.at(1)) / 2
    // 弧线中点在控制点方向
    if ctrl != () {
      mx = (pa.at(0) + 2 * ctrl.at(0) + pb.at(0)) / 4
      my = (pa.at(1) + 2 * ctrl.at(1) + pb.at(1)) / 4
    }
    // 手工偏移到原图标注位置附近
    let offs = (
      (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0),
      (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0),
    )
    let (dx, dy) = offs.at(i)
    rect(mx + dx - 19, my + dy - 28, mx + dx + 19, my + dy + 28, fill: lred, stroke: none, radius: 5pt)
    txt(mx + dx, my + dy, w, size: 12pt, fill: redc)
  }
  // 节点圆
  for (name, hval, pos) in nodes {
    circle(pos.at(0), pos.at(1), 68, fill: node, stroke: st(rgb("#1f6fb2"), 3pt))
    let lab = if hval == "" { name } else { name + "(" + hval + ")" }
    txt(pos.at(0), pos.at(1), lab, size: 12pt)
  }
})
