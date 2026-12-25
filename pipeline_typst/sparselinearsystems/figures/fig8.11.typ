// 图 8.11 块结构图与对应的稀疏矩阵（手工 CeTZ 重绘）
// 上：13x13 邻接模式；中：分块 B、V_S、W 的图；下：按块重排后的矩阵。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 601
#let H = 1127
#let width = 13.5cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let cols = (86.7, 126.1, 165.5, 205.0, 244.3, 284.0, 323.2, 362.6, 402.0, 441.5, 481.0, 520.5, 560.0)
#let rowsTop = (14.5, 40.9, 67.0, 93.4, 119.7, 146.0, 172.3, 198.6, 225.0, 251.0, 277.5, 303.7, 330.0)
#let rowsBot = (790, 816, 843, 869, 895, 922, 949, 975, 1001, 1028, 1055, 1081, 1108)
#let labelsBot = ("1", "2", "3", "4", "5", "9", "10", "11", "12", "13", "6", "7", "8")

#let patTop = (
  "****.........",
  "**.**........",
  "*.**.**......",
  "*****.**.....",
  ".*.**.**.....",
  "..*..**.**...",
  "..******.**..",
  "...**.**.*..*",
  ".....*..**.*.",
  ".....********",
  "......*..**.*",
  "........**.**",
  ".......*.****",
)
#let patBot = (
  "****.........",
  "**.**........",
  "*.**......**.",
  "*****......**",
  ".*.**......**",
  ".....**.*.*..",
  ".....********",
  "......**.*.*.",
  ".....**.**...",
  "......****..*",
  "..*..**...**.",
  "..***.**..***",
  "...**.*..*.**",
)

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上方矩阵 =================
  paren(P, 42, 62, 4, 345, st: 1.7pt + ink)
  paren(P, 604, 584, 4, 345, st: 1.7pt + ink)
  for r in range(13) {
    lab(P, 30, rowsTop.at(r), str(r + 1), fs: 10.5pt)
    for c in range(13) {
      if patTop.at(r).at(c) == "*" {
        star(P, cols.at(c), rowsTop.at(r), rr: 4.0, th: 0.85pt)
      }
    }
  }

  // ================= 中间分块图 =================
  // V_S 方框
  draw.rect(P(266, 355), P(322, 648), stroke: (paint: rgb("#6B1F1F"), thickness: 1.4pt))
  let N = (
    "1": (57, 442, "1"),
    "2": (57, 560, "2"),
    "3": (175, 383, "3"),
    "4": (175, 501, "4"),
    "5": (175, 619, "5"),
    "6": (293, 383, "6"),
    "7": (293, 501, "7"),
    "8": (292, 620, "8"),
    "9": (412, 383, "9"),
    "10": (411, 501, "10"),
    "11": (410, 620, "11"),
    "12": (529, 442, "12"),
    "13": (529, 560, "13"),
  )
  // 由邻接矩阵得到的无向边（每对只画一次）
  let edges = (
    ("1", "2"), ("1", "3"), ("1", "4"),
    ("2", "4"), ("2", "5"),
    ("3", "4"), ("3", "6"), ("3", "7"),
    ("4", "5"), ("4", "7"), ("4", "8"),
    ("5", "7"), ("5", "8"),
    ("6", "7"), ("6", "9"), ("6", "10"),
    ("7", "8"), ("7", "10"), ("7", "11"),
    ("8", "10"), ("8", "13"),
    ("9", "10"), ("9", "12"),
    ("10", "11"), ("10", "12"), ("10", "13"),
    ("11", "13"),
    ("12", "13"),
  )
  let R = 19
  for (a, b) in edges {
    let na = N.at(a)
    let nb = N.at(b)
    let dx = nb.at(0) - na.at(0)
    let dy = nb.at(1) - na.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    draw.line(
      P(na.at(0) + dx / d * (R + 1), na.at(1) + dy / d * (R + 1)),
      P(nb.at(0) - dx / d * (R + 1), nb.at(1) - dy / d * (R + 1)),
      stroke: (paint: ink, thickness: 1.05pt),
    )
  }
  for (x, y, t) in N.values() { node(P, u, x, y, R, t, fs: 14pt) }
  // 分块名称
  draw.content(P(63, 682), anchor: "center", text(size: 15pt)[$cal(B)$])
  draw.content(P(293, 682), anchor: "center", text(size: 15pt)[$cal(V)_S$])
  draw.content(P(529, 682), anchor: "center", text(size: 15pt)[$cal(W)$])

  // ================= 下方分块矩阵 =================
  paren(P, 42, 62, 775, 1125, st: 1.7pt + ink)
  paren(P, 604, 584, 775, 1125, st: 1.7pt + ink)
  // 分块分隔线：两条竖线、两条横线
  draw.line(P(264, 778), P(264, 1122), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(461, 778), P(461, 1122), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(68, 909), P(582, 909), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(68, 1041), P(582, 1041), stroke: (paint: ink, thickness: 1.0pt))
  for r in range(13) {
    lab(P, 30, rowsBot.at(r), labelsBot.at(r), fs: 10.5pt)
    for c in range(13) {
      if patBot.at(r).at(c) == "*" {
        star(P, cols.at(c), rowsBot.at(r), rr: 4.0, th: 0.85pt)
      }
    }
  }
})
