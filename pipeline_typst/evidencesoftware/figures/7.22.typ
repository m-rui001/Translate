// =====================================================================
// 图 7.22 —— 被试对先前是否见过含特定思想单位句子的信心水平（1–5 分）
// 原图：figures/7.22.png（736×2472 px，原图上半部留白、左上有残留刻度线）
// 绘制实际内容：横轴 创意单元（1–4），纵轴 置信水平（-2..4）；
// 红色“+”/线 = 实验 1，青色“+”/线 = 实验 2。保留原图上方残留的刻度线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 736
#set page(width: W*1cm, height: 2472 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let R = rgb("#FF0000")
#let C = rgb("#00FFFF")

// 数据（像素坐标）
#let d1 = ((136,2344),(323,2032),(510,1839),(697,1756))
#let d2 = ((136,2206),(323,1976),(510,1875),(697,1739))

#context canvas({
  draw.rect(P(0, 0), P(736, 2472), fill: white, stroke: none)
  // 原图上方的残留刻度线（左侧一列短横线）
  for i in range(15) {
    let y = 40 + i * 42.7
    draw.line(P(16, y), P(45, y), stroke: 1pt + K)
  }
  // 主坐标轴
  draw.line(P(113, 1697), P(113, 2375), stroke: 1.1pt + K)
  draw.line(P(113, 2375), P(718, 2375), stroke: 1.1pt + K)
  for (i, t) in ("1", "2", "3", "4").enumerate() {
    let x = 136 + i * 187
    draw.line(P(x, 2375), P(x, 2384), stroke: 1pt + K)
    draw.content(P(x, 2410), [#t], anchor: "center")
  }
  for (i, t) in ("4", "3", "2", "1", "0", "-1", "-2").enumerate() {
    let y = 1737.5 + i * 91.8
    draw.line(P(105, y), P(113, y), stroke: 1pt + K)
    draw.content(P(99, y), [#t], anchor: "east")
  }
  draw.content(P(420, 2445), [创意单元], anchor: "center")
  draw.content(P(48, 2130), text(rotate(-90deg, reflow: true)[置信水平]), anchor: "center")
  // 折线与十字
  for (pts, col) in ((d1, R), (d2, C)) {
    for i in range(1, pts.len()) {
      draw.line(P(pts.at(i - 1).at(0), pts.at(i - 1).at(1)),
                P(pts.at(i).at(0), pts.at(i).at(1)), stroke: 1.3pt + col)
    }
    for (x, y) in pts {
      draw.line(P(x - 9, y), P(x + 9, y), stroke: 1.2pt + col)
      draw.line(P(x, y - 9), P(x, y + 9), stroke: 1.2pt + col)
    }
  }
  // 图例（右下）
  draw.rect(P(474, 2294), P(492, 2309), fill: R, stroke: 0.9pt + K)
  draw.content(P(505, 2302), [实验 1], anchor: "west")
  draw.rect(P(474, 2331), P(492, 2346), fill: C, stroke: 0.9pt + K)
  draw.content(P(505, 2339), [实验 2], anchor: "west")
})
