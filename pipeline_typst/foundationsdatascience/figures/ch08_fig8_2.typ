// 图 8.2：40 个顶点、24 条边的确定性图（上）与随机生成的 G(n,p) 图（下）
#set page(width: 16cm, height: 15.82cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1766.0
#let PH = 1746.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#let vnode(x, y, lab) = {
  draw.circle(P(x, y), radius: 23 * u, fill: white, stroke: 1.0pt)
  draw.content(P(x, y), anchor: "center", text(size: 11pt)[#lab])
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 上半部：确定性图 ----------
  // 4 个块，每块 2 列 × 5 行，节点编号按列递减
  let blocks = (
    (30, 30, 10, 6, 5),      // 左列顶部 5，右列顶部 10
    (390, 30, 20, 16, 15),
    (750, 30, 30, 26, 25),
    (1110, 30, 40, 36, 35),
  )
  // 记录坐标以便连边
  let pos = (:)
  for (bx, by, rt, rb, lt) in blocks {
    for r in range(5) {
      let y = by + r * 62
      let xl = bx
      let xr = bx + 285
      let lv = lt - r
      let rv = rt - r
      pos.insert(str(lv), (xl, y))
      pos.insert(str(rv), (xr, y))
      draw.line(P(xl + 23, y), P(xr - 23, y), stroke: 0.9pt)
      vnode(xl, y, lv)
      vnode(xr, y, rv)
    }
  }
  // 四条对角边
  let diag = ((5, 9), (3, 7), (20, 14), (12, 16))
  for (a, b) in diag {
    let pa = pos.at(str(a))
    let pb = pos.at(str(b))
    draw.line(P(pa.at(0) + 18, pa.at(1) + 14), P(pb.at(0) - 18, pb.at(1) - 14), stroke: 0.9pt)
  }
  draw.content(P(480, 500), anchor: "center", text(size: 14pt)[一个有 40 个顶点和 24 条边的图])

  // ---------- 下半部：随机图 G(n,p) ----------
  let rpos = (
    (60, 660, 17), (240, 660, 18), (415, 660, 19),
    (60, 745, 22), (240, 745, 23),
    (520, 705, 7), (705, 705, 9),
    (460, 770, 6), (615, 770, 8),
    (190, 835, 3), (270, 835, 4), (455, 835, 5),
    (60, 900, 1), (190, 980, 2),
    (520, 835, 10),
    (1040, 660, 20), (1220, 660, 21),
    (1040, 745, 24), (1220, 745, 25),
    (1040, 835, 26), (1220, 835, 27),
    (1040, 925, 28), (1220, 925, 29),
    (290, 990, 11), (455, 990, 12), (615, 990, 13), (785, 990, 14),
    (455, 1075, 15), (705, 1075, 16),
    (60, 1150, 30), (240, 1150, 31),
    (60, 1235, 34), (240, 1235, 35), (415, 1235, 36),
    (615, 1235, 37), (785, 1235, 38),
    (1040, 1040, 32), (1220, 1040, 33),
    (1040, 1150, 39), (1220, 1150, 40),
  )
  let rmap = (:)
  for (x, y, l) in rpos { rmap.insert(str(l), (x, y)) }
  let redges = (
    (17, 18), (18, 19), (22, 23),
    (7, 6), (6, 5), (6, 4), (8, 9), (8, 10),
    (3, 4), (4, 5), (3, 1), (1, 2),
    (2, 11), (11, 12), (12, 13), (13, 14), (11, 15), (13, 16),
    (20, 21), (24, 25), (26, 27),
    (30, 31), (34, 35), (35, 36),
  )
  for (a, b) in redges {
    let pa = rmap.at(str(a))
    let pb = rmap.at(str(b))
    let dx = pb.at(0) - pa.at(0)
    let dy = pb.at(1) - pa.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    draw.line(P(pa.at(0) + dx / len * 24, pa.at(1) + dy / len * 24),
      P(pb.at(0) - dx / len * 24, pb.at(1) - dy / len * 24), stroke: 0.9pt)
  }
  for (x, y, l) in rpos { vnode(x, y, l) }
  draw.content(P(800, 1310), anchor: "center", text(size: 13pt)[
    A randomly generated $G(n, p)$ graph with 40 vertices and 24 edges
  ])
})
