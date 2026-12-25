// 图 15.05：构建网络的几种方式：(a) 多重图，(b) 加权，(c) 简化
// 原图 869×301：同一组 8 个顶点的三种网络表示，并排三面板。
#set page(width: 14.0cm, height: 14.0cm * 301 / 869, margin: 0pt, fill: white)
#set text(font: "Arial", size: 6pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 869.0
#let H = 301.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let green = rgb("#8fc94b")
#let dark = rgb("#222222")

#let node(x, y, ch) = {
  draw.circle((x * u, -y * u), radius: 15 * u, fill: green, stroke: 0.8pt + dark)
  draw.content((x * u, -y * u), anchor: "center", text(size: 8.5pt, fill: dark, ch))
}

#let pos = (
  A: (20, 120), E: (95, 25), H: (185, 38), G: (130, 100),
  B: (268, 143), F: (170, 170), D: (58, 220), C: (160, 228),
)

// 简化网络的有向边（each pair 表示一条有向边）
#let simple-edges = (
  ("A", "F"), ("F", "A"), ("A", "G"), ("G", "A"), ("G", "F"), ("F", "G"),
  ("G", "B"), ("G", "H"), ("G", "E"), ("E", "G"), ("E", "H"), ("H", "E"),
  ("H", "B"), ("B", "F"), ("F", "B"), ("B", "C"), ("C", "B"), ("C", "F"),
  ("F", "C"), ("F", "D"), ("D", "F"), ("C", "D"), ("D", "C"), ("C", "A"),
)

// 在面板 ox 内绘制一条有向边（bend 表示平行边/回边的偏移）
#let dedge(ox, a, b, bend: 0, lw: 0.65pt, col: dark, arrow: true) = {
  let (x1, y1) = pos.at(a)
  let (x2, y2) = pos.at(b)
  x1 += ox; x2 += ox
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / l
  let ny = dx / l
  let r = 15.0
  let mx = (x1 + x2) / 2 + nx * bend
  let my = (y1 + y2) / 2 + ny * bend
  let d1x = mx - x1
  let d1y = my - y1
  let l1 = calc.sqrt(d1x * d1x + d1y * d1y)
  let d2x = mx - x2
  let d2y = my - y2
  let l2 = calc.sqrt(d2x * d2x + d2y * d2y)
  let s = (x1 + d1x / l1 * r, y1 + d1y / l1 * r)
  let e = (x2 + d2x / l2 * r, y2 + d2y / l2 * r)
  draw.bezier((s.at(0) * u, -s.at(1) * u), (e.at(0) * u, -e.at(1) * u), (mx * u, -my * u),
    stroke: lw + col, mark: if arrow { (end: "stealth", fill: col, scale: 0.5) } else { none })
}

#let panel-nodes(ox) = {
  for (k, p) in pos { node(p.at(0) + ox, p.at(1), k) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 面板 a：多重图（平行边 + 自环） ============
  let oa = 0
  for e in simple-edges { dedge(oa, e.at(0), e.at(1), bend: 0, lw: 0.6pt) }
  // 平行边：A↔F 多条，F↔B 多条，B↔C 多条，C↔D 多条
  for b in (-18, -9, 9, 18) { dedge(oa, "A", "F", bend: b, lw: 0.55pt) }
  for b in (-26, -18, 18, 26) { dedge(oa, "F", "B", bend: b, lw: 0.55pt) }
  for b in (-14, -6, 6, 14) { dedge(oa, "B", "C", bend: b, lw: 0.55pt) }
  for b in (-12, 12) { dedge(oa, "C", "D", bend: b, lw: 0.55pt) }
  // 自环（E、C、B）
  for (k, r) in (("E", 9), ("C", 9), ("B", 8)) {
    let (x, y) = pos.at(k)
    draw.circle(((x + oa) * u, -(y - 18) * u), radius: r * u, stroke: 0.55pt + dark, fill: none)
  }
  panel-nodes(oa)

  // ============ 面板 b：加权图（粗细表示权重） ============
  let ob = 290
  // 权重较大的边：A-F、B-C、F-D、G-F、G-B、E-H
  let weights = (("A", "F", 2.4pt), ("F", "A", 2.0pt), ("F", "B", 2.2pt), ("B", "F", 2.0pt),
    ("B", "C", 2.4pt), ("C", "B", 2.0pt), ("F", "D", 2.0pt), ("D", "F", 1.6pt),
    ("G", "F", 1.8pt), ("G", "B", 1.6pt), ("E", "H", 1.8pt), ("H", "E", 1.8pt))
  for (a, b, lw) in weights { dedge(ob, a, b, bend: 0, lw: lw) }
  for e in simple-edges {
    let handled = weights.any(w => w.at(0) == e.at(0) and w.at(1) == e.at(1))
    if not handled { dedge(ob, e.at(0), e.at(1), bend: 0, lw: 0.65pt) }
  }
  panel-nodes(ob)

  // ============ 面板 c：简化图（单边、等权） ============
  let oc = 580
  for e in simple-edges { dedge(oc, e.at(0), e.at(1), bend: 0, lw: 0.7pt) }
  panel-nodes(oc)

  // 面板标签
  draw.content((140 * u, -(H - 12) * u), anchor: "center", text(size: 10pt, fill: dark, weight: "bold", "A"))
  draw.content((430 * u, -(H - 12) * u), anchor: "center", text(size: 10pt, fill: dark, weight: "bold", "B"))
  draw.content((720 * u, -(H - 12) * u), anchor: "center", text(size: 10pt, fill: dark, weight: "bold", "C"))
})
