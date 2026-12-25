// =====================================================================
// 图 8.8 —— CM / RCM 排序示意：图 G(A) 与三种稀疏模式
// 原图只保留了图 G(A)；这里按原文图注补全 A、CM 置换、RCM 置换的
// 7×7 稀疏模式，并统一缩放，避免原图过大。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 800
#let H = 440
#let u = 12.0 / W
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")

#let pos = (
  "1": (55, 160), "2": (55, 48), "3": (185, 390), "4": (175, 160),
  "5": (175, 270), "6": (175, 48), "7": (55, 270),
)
#let edges = (("2", "1"), ("2", "4"), ("1", "4"), ("1", "7"), ("1", "5"), ("4", "5"), ("7", "3"))
#let rad = 20

// 邻接矩阵（行、列顺序均为顶点 1..7）
#let matA = (
  "**.**.*",
  "**.*...",
  "..*...*",
  "**.**..",
  "*..**..",
  ".....*.",
  "*.*...*",
)
// 按 CM 顺序 [3,7,1,2,5,4,6] 排列后的稀疏模式
#let matCM = (
  "**.....",
  "***....",
  ".*****.",
  "..**.*.",
  "..*.**.",
  "..****.",
  "......*",
)
// 按 RCM 顺序（CM 反序）排列后的稀疏模式
#let matRCM = (
  "*......",
  ".****..",
  ".**.*..",
  ".*.**..",
  ".*****.",
  "....***",
  ".....**",
)
#let labelsA = ("1", "2", "3", "4", "5", "6", "7")
#let labelsCM = ("3", "7", "1", "2", "5", "4", "6")
#let labelsRCM = ("6", "4", "5", "2", "1", "7", "3")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 图 G(A) ----------
  for (a, b) in edges {
    let (x1, y1) = pos.at(a)
    let (x2, y2) = pos.at(b)
    let dx = x2 - x1
    let dy = y2 - y1
    let d = calc.sqrt(dx * dx + dy * dy)
    draw.line(
      P(x1 + dx / d * (rad + 2), y1 + dy / d * (rad + 2)),
      P(x2 - dx / d * (rad + 2), y2 - dy / d * (rad + 2)),
      stroke: 1.1pt + ink,
    )
  }
  for (k, p) in pos {
    draw.circle(P(..p), radius: rad * u, fill: white, stroke: 1.1pt + ink)
    draw.content(P(..p), anchor: "center", text(size: 10pt, fill: ink, font: "Times New Roman")[#k])
  }

  // ---------- 稀疏模式 ----------
  let cell = 18
  let dot-r = 3.1 * u
  let draw-mat(pat, labels, x0, y0, title) = {
    draw.content(P(x0 + 3.5 * cell, y0 - 22), anchor: "center", text(size: 8pt, weight: "bold", fill: ink)[#title])
    for r in range(7) {
      for c in range(7) {
        if pat.at(r).at(c) == "*" {
          draw.circle(P(x0 + c * cell + cell / 2, y0 + r * cell + cell / 2), radius: dot-r, fill: ink, stroke: none)
        }
      }
    }
    // 方括号
    draw.line(P(x0 - 2, y0), P(x0 - 7, y0), P(x0 - 7, y0 + 7 * cell), P(x0 - 2, y0 + 7 * cell), stroke: 0.8pt + ink)
    draw.line(P(x0 + 7 * cell + 2, y0), P(x0 + 7 * cell + 7, y0), P(x0 + 7 * cell + 7, y0 + 7 * cell), P(x0 + 7 * cell + 2, y0 + 7 * cell), stroke: 0.8pt + ink)
  }
  draw-mat(matA, labelsA, 310, 155, [A])
  draw-mat(matCM, labelsCM, 490, 155, [CM 置换])
  draw-mat(matRCM, labelsRCM, 670, 155, [RCM 置换])
})
