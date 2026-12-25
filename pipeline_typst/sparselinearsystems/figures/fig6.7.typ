// 图 6.7 18x18 对称正定矩阵的符号 Cholesky 模式与消去树（手工 CeTZ 重绘）
// 上方左：A 的稀疏模式；右：填入 f 后的模式；下方：对应的消去树。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 929
#let H = 678
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let patL = (
  "*.*.......",
  "**..*..*.*",
  "*.**......",
  "..**....**",
  "...***.*..",
  ".*...*....",
  "...*..*...",
  "**.....*..",
  "........**",
  "....*.*..*",
)
#let patR = (
  "*.*.......",
  "**f.*..*.*",
  "*.**......",
  "..**....**",
  "...***.*ff",
  ".*fff*.fff",
  "...*..*.ff",
  "**ffff.*ff",
  "........**",
  "....*f*ff*",
)

#let drawmat(pat, cols, rowlblx, brl, brr, y0, y1) = {
  paren(P, brl, brl + 15, y0, y1, st: 1.35pt + ink)
  paren(P, brr, brr - 15, y0, y1, st: 1.35pt + ink)
  for c in range(10) {
    lab(P, cols.at(c), 12, str(c + 1), fs: 11pt)
  }
  for r in range(10) {
    let y = 45 + r * 26.3
    lab(P, rowlblx, y, str(r + 1), fs: 11pt)
    for c in range(10) {
      let ch = pat.at(r).at(c)
      if ch == "*" { star(P, cols.at(c), y, rr: 4.0, th: 0.85pt) } else if ch == "f" {
        flet(P, cols.at(c), y, fs: 14pt)
      }
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左矩阵
  drawmat(patL, (69.9, 103.5, 137.2, 171.1, 205.0, 238.8, 272.6, 306.3, 340.2, 379.7), 20, 48, 403, 38, 292)
  // 右矩阵
  drawmat(patR, (569.9, 604.0, 638.8, 674.7, 710.3, 746.0, 781.0, 815.6, 851.8, 892.0), 518, 548, 916, 38, 292)

  // 消去树
  let R = 19
  let T = (
    "10": (475, 338, "10"),
    "4": (310, 456, "4"),
    "7": (428, 456, "7"),
    "8": (522, 456, "8"),
    "9": (615, 456, "9"),
    "3": (311, 549, "3"),
    "6": (522, 550, "6"),
    "1": (310, 652, "1"),
    "2": (467, 652, "2"),
    "5": (577, 652, "5"),
  )
  let edges = (("10", "4"), ("10", "7"), ("10", "8"), ("10", "9"), ("4", "3"), ("3", "1"), ("8", "6"), ("6", "2"), ("6", "5"))
  for (a, b) in edges {
    let na = T.at(a)
    let nb = T.at(b)
    let dx = nb.at(0) - na.at(0)
    let dy = nb.at(1) - na.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    draw.line(
      P(na.at(0) + dx / d * (R + 1), na.at(1) + dy / d * (R + 1)),
      P(nb.at(0) - dx / d * (R + 1), nb.at(1) - dy / d * (R + 1)),
      stroke: (paint: ink, thickness: 1.0pt),
    )
  }
  for (x, y, t) in T.values() { node(P, u, x, y, R, t, fs: 14pt) }
})
