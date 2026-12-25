// 图 7.2 矩阵及其行/列置换后的模式与二部图（手工 CeTZ 重绘）
// 上方：左为 R，右为 P_r R P_c；下方：对应的二部图（蓝色虚线为匹配边）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 929
#let H = 814
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let R = 19

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上方左侧矩阵 R ============
  let colsL = (109.6, 147.1, 187.8, 227.6, 269.2, 307.4, 346.4, 386.6)
  let colsR = (614.4, 654.8, 694.7, 734.6, 775.7, 814.6, 853.4, 893.6)
  let rowsM = (47, 72, 98, 123, 148, 174)
  paren(P, 92, 107, 33, 188, st: 1.4pt + ink)
  paren(P, 404, 389, 33, 188, st: 1.4pt + ink)
  paren(P, 597, 612, 33, 188, st: 1.4pt + ink)
  paren(P, 907, 892, 33, 188, st: 1.4pt + ink)
  draw.content(P(16, 109), anchor: "center", text(size: 16pt)[$R =$])
  draw.content(P(471, 109), anchor: "center", text(size: 16pt)[$P_r R P_c =$])

  // 左矩阵列标签 1'..8'
  for c in range(8) { lab(P, colsL.at(c), 15, str(c + 1) + "′", fs: 11pt) }
  for r in range(6) { lab(P, 62, rowsM.at(r), str(r + 1), fs: 11pt) }
  // 右矩阵列标签（置换后顺序 2',3',4',5',1',6',7',8'）
  let clabelsR = ("2′", "3′", "4′", "5′", "1′", "6′", "7′", "8′")
  let rlabelsR = ("4", "6", "1", "5", "2", "3")
  for c in range(8) { lab(P, colsR.at(c), 15, clabelsR.at(c), fs: 11pt) }
  for r in range(6) { lab(P, 569, rowsM.at(r), rlabelsR.at(r), fs: 11pt) }

  // 左矩阵模式（'B' 为蓝色匹配星号）
  let patL = (
    "...B....",
    "B....*..",
    ".....B.*",
    ".B*.**.*",
    "*...B*..",
    "*.B*..*.",
  )
  let patR = (
    "B*.*.*.*",
    ".B*.*.*.",
    "..B.....",
    "...B**..",
    "....B*..",
    ".....B.*",
  )
  for r in range(6) {
    for c in range(8) {
      let a = patL.at(r).at(c)
      if a == "*" { star(P, colsL.at(c), rowsM.at(r)) } else if a == "B" {
        star(P, colsL.at(c), rowsM.at(r), col: blue)
      }
      let b = patR.at(r).at(c)
      if b == "*" { star(P, colsR.at(c), rowsM.at(r)) } else if b == "B" {
        star(P, colsR.at(c), rowsM.at(r), col: blue)
      }
    }
  }

  // ============ 下方二部图 ============
  let ysL = (250, 325, 403, 478, 555, 631)
  let ysR = (249, 325, 402, 478, 555, 631, 707, 784)
  let xL = 350
  let xR = 578
  // 全部边：来自左矩阵的非零元
  let edges = (
    (1, 4), (2, 1), (2, 6), (3, 6), (3, 8),
    (4, 2), (4, 3), (4, 5), (4, 6), (4, 8),
    (5, 1), (5, 5), (5, 6),
    (6, 1), (6, 3), (6, 4), (6, 7),
  )
  let blue-e = ((1, 4), (2, 1), (3, 6), (4, 2), (5, 5), (6, 3))
  for (i, j) in edges {
    let y1 = ysL.at(i - 1)
    let y2 = ysR.at(j - 1)
    let dx = xR - xL
    let dy = y2 - y1
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d
    let uy = dy / d
    let p1 = (xL + ux * (R + 2), y1 + uy * (R + 2))
    let p2 = (xR - ux * (R + 2), y2 - uy * (R + 2))
    let is-blue = (i, j) in blue-e
    let st = if is-blue {
      (paint: blue, thickness: 1.15pt, dash: (6pt, 4pt))
    } else {
      (paint: ink, thickness: 1.0pt)
    }
    draw.line(P(..p1), P(..p2), stroke: st)
  }
  for i in range(6) { node(P, u, xL, ysL.at(i), R, str(i + 1), fs: 15pt) }
  for j in range(8) { node(P, u, xR, ysR.at(j), R, str(j + 1) + "′", fs: 15pt) }
})
