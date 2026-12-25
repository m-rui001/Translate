// 图 6.2 稀疏模式 A、L+U 及其有向图 G(A)、G(L^T)、G(U)（手工 CeTZ 重绘）
// 黑色实线为原图边，红色虚线为填充边。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1050
#let H = 339
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let R = 21
#let fs = 17pt

// 单个面板的有向图：n 为 1..7 的坐标字典
#let draw-graph(nodes, black, reds) = {
  for (x, y, t) in nodes.values() { node(P, u, x, y, R, t, fs: fs) }
  for (a, b) in black {
    let na = nodes.at(a)
    let nb = nodes.at(b)
    arrow(P, (na.at(0), na.at(1)), (nb.at(0), nb.at(1)), r: R)
  }
  for (a, b) in reds {
    let na = nodes.at(a)
    let nb = nodes.at(b)
    arrow(P, (na.at(0), na.at(1)), (nb.at(0), nb.at(1)), r: R, col: red, dashed: true)
  }
}

// 双向边
#let draw-bi(nodes, a, b) = {
  let na = nodes.at(a)
  let nb = nodes.at(b)
  biarrow(P, (na.at(0), na.at(1)), (nb.at(0), nb.at(1)), r: R)
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 1：G(A) =================
  let g1 = (
    "3": (128, 37, "3"),
    "7": (303, 37, "7"),
    "1": (40, 125, "1"),
    "2": (39, 212, "2"),
    "5": (216, 213, "5"),
    "6": (304, 169, "6"),
    "4": (128, 301, "4"),
  )
  draw-graph(
    g1,
    (("3", "1"), ("3", "5"), ("3", "6"), ("7", "1"), ("2", "7"), ("1", "6"), ("5", "2"), ("2", "4")),
    (),
  )
  // 双向边：1↔5、5↔6、2↔4
  draw-bi(g1, "1", "5")
  draw-bi(g1, "5", "6")
  draw-bi(g1, "2", "4")

  // ================= 面板 2：G(L^T) =================
  let g2 = (
    "3": (480, 36, "3"),
    "7": (656, 37, "7"),
    "1": (392, 124, "1"),
    "2": (391, 212, "2"),
    "5": (568, 212, "5"),
    "6": (656, 169, "6"),
    "4": (480, 301, "4"),
  )
  draw-graph(
    g2,
    (("1", "3"), ("1", "5"), ("1", "6"), ("1", "7"), ("2", "4"), ("2", "5"), ("5", "6")),
    (("3", "7"), ("3", "6"), ("3", "5"), ("4", "5"), ("5", "7"), ("6", "7")),
  )

  // ================= 面板 3：G(U) =================
  let g3 = (
    "3": (832, 36, "3"),
    "7": (1008, 36, "7"),
    "1": (743, 125, "1"),
    "2": (744, 213, "2"),
    "5": (920, 213, "5"),
    "6": (1008, 169, "6"),
    "4": (831, 300, "4"),
  )
  draw-graph(
    g3,
    (("1", "3"), ("1", "5"), ("1", "7"), ("2", "7"), ("2", "4"), ("3", "5"), ("3", "6"), ("5", "6")),
    (("4", "7"), ("5", "7"), ("6", "7")),
  )
})
