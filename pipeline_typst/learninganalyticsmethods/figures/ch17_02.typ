// 原图：figures/ch17_02.png（795×714px）。接触时间网络示例：
// 上半部：A–G 七条时间轴，蓝色圆点为参与时刻，竖直箭头为瞬时接触；
// 下半部：六个接触区间（水平蓝条）与时间方向、相互作用起止说明（原图英文注释）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 795
#let H = 714
#let u = 13.5 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 13.5cm, height: 13.5 * 714 / 795 * 1cm, margin: 0pt, fill: white)

#let BLUE = rgb("#4a6fc4")
#let LBLUE = rgb("#8ea2e0")
#let ROW = rgb("#555555")

// 上半部：行标签与水平基线
#let rows = (("A", 22), ("B", 58), ("C", 96), ("D", 134), ("E", 172), ("F", 210), ("G", 248))
// 接触高度表（沿纵轴从 A 到 G）
#let actual_rows = (("A", 28), ("B", 64), ("C", 102), ("D", 140), ("E", 172), ("F", 210), ("G", 248))
// 节点：(x, 行中心 y)
#let n = ((113, 28), (528, 28), (672, 28),
  (113, 64), (207, 64), (317, 64), (428, 64), (672, 64),
  (207, 102), (270, 102), (490, 102), (590, 102), (748, 102),
  (428, 140), (490, 140), (590, 140),
  (317, 210), (748, 210),
  (270, 248), (672, 248))
// 接触边（竖直箭头）
#let contacts = (
  (113, 28, 113, 64, "down"), (207, 64, 207, 102, "down"), (270, 102, 270, 248, "down"),
  (317, 64, 317, 210, "up"), (428, 64, 428, 140, "down"), (490, 102, 490, 140, "down"),
  (528, 28, 528, 102, "down"), (590, 102, 590, 140, "down"), (672, 28, 672, 64, "down"),
  (672, 28, 672, 248, "down"), (748, 102, 748, 210, "up"),
)

// 下半部：区间条 (y, x0, x1, 标签)
#let bars = (
  (368, 85, 280, "A-B"), (400, 350, 500, "A-C"), (432, 218, 347, "C-G"),
  (464, 125, 220, "F-B"), (496, 307, 508, "B-D"), (528, 125, 280, "A-D"),
)

#context canvas({
  BG(P, W, H)
  // 上半部基线
  for r in actual_rows {
    let (name, y) = r
    draw.content(P(13, y), text(font: "Arial", size: 8pt, fill: rgb("#222222"))[#name], padding: 0pt)
    draw.line(P(60, y), P(760, y), stroke: 0.5pt + ROW)
  }
  // 接触箭头
  for c in contacts {
    let (x1, y1, x2, y2, d) = c
    if d == "down" {
      draw.line(P(x1, y1 + 12), P(x2, y2 - 12), stroke: 0.8pt + rgb("#4a4a4a"),
        mark: (end: "stealth", fill: rgb("#4a4a4a"), scale: 0.55))
    } else {
      draw.line(P(x1, y1 - 12), P(x2, y2 + 12), stroke: 0.8pt + rgb("#4a4a4a"),
        mark: (end: "stealth", fill: rgb("#4a4a4a"), scale: 0.55))
    }
  }
  // 节点圆点
  for pt in n {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 12 * u * 1cm, fill: BLUE, stroke: 0.6pt + rgb("#2b3f80"))
  }
  // 时间刻度 T1–T5
  for (xx, lab) in ((207, "T1"), (317, "T2"), (530, "T3"), (590, "T4"), (748, "T5")) {
    draw.content(P(xx, 282), text(font: "Arial", size: 8pt, fill: rgb("#222222"))[#lab], padding: 0pt)
  }
  // 下半部：区间条与行名
  for b in bars {
    let (y, x0, x1, lab) = b
    draw.line(P(60, y), P(560, y), stroke: 0.5pt + ROW)
    draw.content(P(38, y), text(font: "Arial", size: 8pt, fill: rgb("#222222"))[#lab], padding: 0pt)
    draw.rect(P(x0, y + 9), P(x1, y - 9), fill: LBLUE, stroke: none)
  }
  // 红色说明箭头与文字
  draw.content(P(88, 298), text(font: "Arial", size: 8pt, fill: rgb("#333333"))[Interaction starts], padding: 0pt)
  draw.content(P(88, 312), text(font: "Arial", size: 8pt, fill: rgb("#333333"))[(edge forms)], padding: 0pt)
  draw.line(P(85, 322), P(85, 352), stroke: 1pt + rgb("#d62728"), mark: (end: "stealth", fill: rgb("#d62728"), scale: 0.6))
  draw.content(P(245, 298), text(font: "Arial", size: 8pt, fill: rgb("#333333"))[Interaction ends], padding: 0pt)
  draw.content(P(245, 312), text(font: "Arial", size: 8pt, fill: rgb("#333333"))[(edge dissolves)], padding: 0pt)
  draw.line(P(280, 322), P(280, 352), stroke: 1pt + rgb("#d62728"), mark: (end: "stealth", fill: rgb("#d62728"), scale: 0.6))
  draw.line(P(125, 590), P(125, 545), stroke: 1pt + rgb("#d62728"), mark: (end: "stealth", fill: rgb("#d62728"), scale: 0.6))
  draw.line(P(410, 590), P(410, 545), stroke: 1pt + rgb("#d62728"), mark: (end: "stealth", fill: rgb("#d62728"), scale: 0.6))
  // 时间轴与刻度
  draw.line(P(58, 565), P(692, 565), stroke: 1.1pt + rgb("#d62728"), mark: (end: "stealth", fill: rgb("#d62728"), scale: 0.6))
  draw.content(P(22, 565), text(font: "Arial", size: 7.5pt, fill: rgb("#333333"))[时间], padding: 0pt)
  for (xx, lab) in ((103, "T1"), (180, "T2"), (260, "T3"), (335, "T4"), (410, "T5"), (485, "T6")) {
    draw.content(P(xx, 590), text(font: "Arial", size: 8pt, fill: rgb("#222222"))[#lab], padding: 0pt)
  }
  draw.content(P(490, 590), text(font: "Arial", size: 7.2pt, fill: rgb("#333333"))[Time is forward moving], padding: 0pt)
  draw.content(P(12, 620), text(font: "Arial", size: 8.2pt, fill: rgb("#333333"), align(left)[The two edges are temporally separated,#linebreak()although they have D shared, it is not also transitive (A is not connected to B)]), anchor: "north-west", padding: 0pt)
})
