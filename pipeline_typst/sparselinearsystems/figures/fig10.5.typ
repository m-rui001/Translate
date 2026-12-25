// 图 10.5 9 点网格的 Laplacian 矩阵、红黑重排矩阵与网格图（手工 CeTZ 重绘）
// 上排：左为原矩阵（网格 5 点格式，对角 4、邻接 -1）；右为红黑序重排后的矩阵。
// 下方：3x3 网格图，红点为奇数编号、黑点为偶数编号。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 619
#let H = 433
#let width = 15.5cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let rednode = rgb("#E1251B")
#let blacknode = rgb("#111111")

// 9 点网格的邻接表（无向边）
#let grid-edges = (
  (1, 2), (1, 4), (2, 3), (2, 5), (3, 6),
  (4, 5), (4, 7), (5, 6), (5, 8), (6, 9),
  (7, 8), (8, 9),
)

// 绘制矩阵：order 给出列/行对应的原节点编号
#let draw-laplacian(order, cols, rowlblx, brl, brr) = {
  paren(P, brl, brl + 14, 30, 233, st: 1.6pt + ink)
  paren(P, brr, brr - 14, 30, 233, st: 1.6pt + ink)
  let rows = (40.3, 63.3, 86.1, 108.8, 132.4, 155.4, 177.9, 200.6, 222.8)
  for j in range(9) {
    lab(P, cols.at(j), 11.7, str(order.at(j)), fs: 10.5pt)
    lab(P, rowlblx, rows.at(j), str(order.at(j)), fs: 10.5pt)
  }
  for r in range(9) {
    let node-r = order.at(r)
    for c in range(9) {
      let node-c = order.at(c)
      let is-nei = (node-r, node-c) in grid-edges or (node-c, node-r) in grid-edges
      let val = if node-r == node-c { "4" } else if is-nei { "−1" } else { none }
      if val != none {
        lab(P, cols.at(c), rows.at(r), val, fs: 10.5pt)
      }
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左矩阵：自然顺序 1..9
  let colsL = (43, 72, 101, 130, 159, 188, 217, 246, 275)
  draw-laplacian((1, 2, 3, 4, 5, 6, 7, 8, 9), colsL, 12.9, 27, 293)
  // 右矩阵：红黑顺序 1,3,5,7,9,2,4,6,8
  let colsR = (369, 396.5, 424, 451.5, 479, 506.5, 534, 561.5, 589)
  draw-laplacian((1, 3, 5, 7, 9, 2, 4, 6, 8), colsR, 333.7, 350, 607)

  // ---- 下方 3x3 网格图 ----
  let gx = (247, 310, 373)
  let gy = (280, 343, 406)
  let R = 20
  // 网格编号：下排 1,2,3；中排 4,5,6；上排 7,8,9
  let pos = (
    "7": (gx.at(0), gy.at(0)), "8": (gx.at(1), gy.at(0)), "9": (gx.at(2), gy.at(0)),
    "4": (gx.at(0), gy.at(1)), "5": (gx.at(1), gy.at(1)), "6": (gx.at(2), gy.at(1)),
    "1": (gx.at(0), gy.at(2)), "2": (gx.at(1), gy.at(2)), "3": (gx.at(2), gy.at(2)),
  )
  // 先画网格连线
  for (a, b) in grid-edges {
    let pa = pos.at(str(a))
    let pb = pos.at(str(b))
    let dx = pb.at(0) - pa.at(0)
    let dy = pb.at(1) - pa.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    draw.line(
      P(pa.at(0) + dx / d * (R + 1), pa.at(1) + dy / d * (R + 1)),
      P(pb.at(0) - dx / d * (R + 1), pb.at(1) - dy / d * (R + 1)),
      stroke: (paint: ink, thickness: 1.1pt),
    )
  }
  // 再画节点（红：奇；黑：偶）
  for n in range(1, 10) {
    let p = pos.at(str(n))
    let col = if calc.odd(n) { rednode } else { blacknode }
    draw.circle(P(p.at(0), p.at(1)), radius: R * u, fill: col, stroke: (paint: col, thickness: 0.8pt))
    draw.content(P(p.at(0), p.at(1)), anchor: "center", text(size: 16pt, fill: white, str(n)))
  }
})
