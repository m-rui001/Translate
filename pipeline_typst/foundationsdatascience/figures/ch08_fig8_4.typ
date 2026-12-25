// 图 8.4：两个三角形的相对位置：不相交/至多共一顶点、共一条边、完全相同
#set page(width: 16cm, height: 4.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1908.0
#let PH = 517.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#let v(x, y) = draw.circle(P(x, y), radius: 13 * u, fill: rgb("#cccccc"), stroke: 1.0pt)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 第一组：两个不相交三角形 ----------
  let t1 = ((55, 45), (55, 300), (155, 175))
  let t2 = ((235, 45), (235, 300), (335, 175))
  for t in (t1, t2) {
    draw.line(P(..t.at(0)), P(..t.at(1)), P(..t.at(2)), close: true, stroke: 1.0pt)
    for p in t { v(..p) }
  }
  draw.content(P(400, 180), anchor: "center", text(size: 16pt)[或])

  // 两个三角形共用一个顶点
  let t3 = ((465, 45), (465, 300), (565, 175))
  let t4 = ((565, 175), (700, 45), (700, 300))
  for t in (t3, t4) {
    draw.line(P(..t.at(0)), P(..t.at(1)), P(..t.at(2)), close: true, stroke: 1.0pt)
  }
  for p in ((465, 45), (465, 300), (565, 175), (700, 45), (700, 300)) { v(..p) }

  // ---------- 第二组：共一条边（菱形） ----------
  let d = ((890, 45), (890, 300), (1030, 170), (1170, 300))
  draw.line(P(890, 45), P(890, 300), P(1030, 170), close: true, stroke: 1.0pt)
  draw.line(P(890, 45), P(1030, 170), P(1170, 300), P(890, 300), close: true, stroke: 1.0pt)
  for p in ((890, 45), (890, 300), (1030, 170), (1170, 300)) { v(..p) }

  // ---------- 第三组：两个三角形重合 ----------
  draw.line(P(1280, 60), P(1280, 310), P(1440, 190), close: true, stroke: 1.0pt)
  draw.line(P(1296, 78), P(1296, 286), P(1420, 190), close: true, stroke: 1.0pt)

  // 下方说明文字
  draw.content(P(20, 385), anchor: "north-west", text(size: 12pt)[
    The two triangles of Part 1 \
    are either disjoint or share \
    at most one vertex
  ])
  draw.content(P(830, 385), anchor: "north-west", text(size: 12pt)[
    The two triangles \
    of Part 2 share an \
    edge
  ])
  draw.content(P(1250, 385), anchor: "north-west", text(size: 12pt)[
    The two triangles in \
    Part 3 are the same \
    triangle
  ])
})
