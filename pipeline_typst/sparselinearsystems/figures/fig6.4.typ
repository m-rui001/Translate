// 图 6.4 消去过程中的填充与消去树（手工 CeTZ 重绘）
// 上方：矩阵第 4-6 行局部；左下：带填充边的有向图（红色虚线为填充）；
// 右下：对应的消去树。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1050
#let H = 441
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let R = 23

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部矩阵片段（行 4,5,6，列 1..6） ----
  let mcx = (420, 460, 501, 543, 585, 627)
  let mcy = (11, 42, 73)
  paren(P, 388, 403, -10, 90, st: 1.35pt + ink)
  paren(P, 655, 640, -10, 90, st: 1.35pt + ink)
  for r in range(3) {
    lab(P, 367, mcy.at(r), str(r + 4), fs: 12pt)
  }
  // 逐行显式绘制（避免模式串歧义）
  // 行 4：c2 *, c4 *, c5 f
  star(P, mcx.at(1), mcy.at(0))
  star(P, mcx.at(3), mcy.at(0))
  flet(P, mcx.at(4), mcy.at(0), col: red)
  // 行 5：c1 *, c2 *, c3 *, c4 f(red), c5 *
  star(P, mcx.at(0), mcy.at(1))
  star(P, mcx.at(1), mcy.at(1))
  star(P, mcx.at(2), mcy.at(1))
  flet(P, mcx.at(3), mcy.at(1), col: red)
  star(P, mcx.at(4), mcy.at(1))
  // 行 6：c1 *, c3 f(red), c4 *, c5 f(red), c6 *
  star(P, mcx.at(0), mcy.at(2))
  flet(P, mcx.at(2), mcy.at(2), col: red)
  star(P, mcx.at(3), mcy.at(2))
  flet(P, mcx.at(4), mcy.at(2), col: red)
  star(P, mcx.at(5), mcy.at(2))

  // ---- 左下：带填充边（红虚线）的有向图 ----
  let A = (272, 115, "6")
  let B = (272, 248, "5")
  let C = (405, 261, "4")
  let D = (40, 400, "1")
  let E = (165, 381, "3")
  let F = (475, 381, "2")
  // 黑色实线边
  for (a, b) in ((D, A), (D, E), (D, B), (E, B), (C, A), (F, C)) {
    arrow(P, (a.at(0), a.at(1)), (b.at(0), b.at(1)), r: R)
  }
  // 红色虚线填充边
  arrow(P, (E.at(0), E.at(1)), (A.at(0), A.at(1)), r: R, col: red, dashed: true)
  arrow(P, (F.at(0), F.at(1)), (A.at(0), A.at(1)), r: R, col: red, dashed: true)
  arrow(P, (C.at(0), C.at(1)), (B.at(0), B.at(1)), r: R, col: red, dashed: true)
  for (x, y, t) in (A, B, C, D, E, F) { node(P, u, x, y, R, t, fs: 17pt) }

  // ---- 右下：消去树（无向边） ----
  let T1 = (803, 115, "6")
  let T2 = (803, 248, "5")
  let T3 = (936, 261, "4")
  let T4 = (697, 381, "3")
  let T5 = (1007, 381, "2")
  let T6 = (573, 401, "1")
  for (a, b) in ((T1, T2), (T2, T3), (T2, T4), (T3, T5), (T4, T6)) {
    // 树边连接两圆边界
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d
    let uy = dy / d
    draw.line(
      P(a.at(0) + ux * (R + 1), a.at(1) + uy * (R + 1)),
      P(b.at(0) - ux * (R + 1), b.at(1) - uy * (R + 1)),
      stroke: (paint: ink, thickness: 1.1pt),
    )
  }
  for (x, y, t) in (T1, T2, T3, T4, T5, T6) { node(P, u, x, y, R, t, fs: 17pt) }
})
