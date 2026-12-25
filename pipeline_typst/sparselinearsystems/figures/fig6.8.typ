// 图 6.8 稀疏 Cholesky 因子与消去树（手工 CeTZ 重绘）
// 左上：A 的模式；左下：L 的模式（f 为填充）；右侧两棵消去树。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 718
#let H = 677
#let width = 16.5cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let patTop = (
  "*..*...",
  "**f*...",
  "..*..*.",
  "**.*f.*",
  ".**f***",
  "..*..*.",
  "*..**f*",
)
#let patBot = (
  "**.**.*",
  "*******",
  ".**f***",
  "**f**f*",
  "*******",
  ".**f***",
  "*******",
)

#let mat-cols = (58.2, 92.2, 127.1, 163.1, 199.0, 234.9, 269.8)

#let drawmat(pat, rowys, lblrowy, br0, br1) = {
  paren(P, 34, 49, br0, br1, st: 1.35pt + ink)
  paren(P, 292, 277, br0, br1, st: 1.35pt + ink)
  for c in range(7) {
    lab(P, mat-cols.at(c), lblrowy, str(c + 1), fs: 11pt)
  }
  for r in range(7) {
    let y = rowys.at(r)
    lab(P, 20, y, str(r + 1), fs: 11pt)
    for c in range(7) {
      let ch = pat.at(r).at(c)
      if ch == "*" { star(P, mat-cols.at(c), y, rr: 4.0, th: 0.85pt) } else if ch == "f" {
        flet(P, mat-cols.at(c), y, fs: 14pt)
      }
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左上矩阵
  drawmat(patTop, (119.0, 144.8, 172.0, 197.9, 223.9, 251.0, 276.9), 84.8, 98, 292)
  // 左下矩阵
  drawmat(patBot, (489.0, 516.0, 541.9, 567.8, 594.0, 620.9, 647.0), 454.7, 466, 660)

  // ---- 右上消去树 ----
  let R = 17
  let T1 = (
    "7": (631, 22, "7"),
    "5": (573, 86, "5"),
    "6": (691, 86, "6"),
    "4": (573, 188, "4"),
    "3": (691, 188, "3"),
    "1": (494, 282, "1"),
    "2": (652, 282, "2"),
  )
  let e1 = (("7", "5"), ("7", "6"), ("5", "4"), ("6", "3"), ("4", "1"), ("4", "2"))
  for (a, b) in e1 {
    let na = T1.at(a)
    let nb = T1.at(b)
    let dx = nb.at(0) - na.at(0)
    let dy = nb.at(1) - na.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    draw.line(
      P(na.at(0) + dx / d * (R + 1), na.at(1) + dy / d * (R + 1)),
      P(nb.at(0) - dx / d * (R + 1), nb.at(1) - dy / d * (R + 1)),
      stroke: (paint: ink, thickness: 1.0pt),
    )
  }
  for (x, y, t) in T1.values() { node(P, u, x, y, R, t, fs: 13.5pt) }

  // ---- 右下链状消去树 ----
  let T2 = (
    "7": (604, 322, "7"),
    "6": (604, 377, "6"),
    "5": (603, 432, "5"),
    "4": (604, 487, "4"),
    "3": (603, 542, "3"),
    "2": (603, 597, "2"),
    "1": (604, 652, "1"),
  )
  let e2 = (("7", "6"), ("6", "5"), ("5", "4"), ("4", "3"), ("3", "2"), ("2", "1"))
  for (a, b) in e2 {
    let na = T2.at(a)
    let nb = T2.at(b)
    draw.line(
      P(na.at(0), na.at(1) + R + 1),
      P(nb.at(0), nb.at(1) - R - 1),
      stroke: (paint: ink, thickness: 1.0pt),
    )
  }
  for (x, y, t) in T2.values() { node(P, u, x, y, R, t, fs: 13.5pt) }
})
