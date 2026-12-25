// 图 6.3：后代出生体重与母体队列出生体重的散点图（点旁数字为队列编号 71–78）及回归直线
#set page(width: 9.11cm, height: 6.85cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 452
#let H = 340
#let u = 9.11 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(67, 41), P(67, 266), stroke: 1.3pt + ink)
  draw.line(P(59, 266), P(424, 266), stroke: 1.3pt + ink)

  // 横轴刻度与次刻度（5,6,7,8 及半格）
  for (x, lab) in ((97, "5"), (205, "6"), (314, "7"), (424, "8")) {
    draw.line(P(x, 266), P(x, 254), stroke: 1.2pt + ink)
    draw.content(P(x, 292), anchor: "center", text(size: 10pt, fill: ink, weight: "bold")[#lab])
  }
  for x in (151, 260, 369) { draw.line(P(x, 266), P(x, 260), stroke: 1.0pt + ink) }
  // 纵轴刻度与次刻度
  for (y, lab) in ((42, "8"), (111, "7"), (181, "6"), (251, "5")) {
    draw.line(P(67, y), P(55, y), stroke: 1.2pt + ink)
    draw.content(P(48, y), anchor: "east", text(size: 10pt, fill: ink, weight: "bold")[#lab])
  }
  for y in (76, 146, 216) { draw.line(P(67, y), P(60, y), stroke: 1.0pt + ink) }

  // ---- 回归直线 ----
  draw.line(P(122, 238), P(374, 72), stroke: 1.0pt + ink)

  // ---- 8 个数据点及队列编号标注（点旁小号数字）----
  let pts = (
    (140, 251, "78", 150, 247),
    (216, 147, "76", 226, 143),
    (231, 107, "73", 241, 103),
    (248, 189, "75", 258, 185),
    (273, 146, "72", 283, 152),
    (287, 132, "74", 298, 134),
    (324, 105, "71", 335, 104),
    (367, 78, "77", 377, 80),
  )
  for (px, py, lab, lx, ly) in pts {
    draw.circle(P(px, py), radius: 4.2 * u, fill: ink, stroke: none)
    draw.content(P(lx, ly), anchor: "west", text(size: 7.5pt, fill: ink, weight: "bold")[#lab])
  }

  // ---- 轴标题 ----
  draw.content(P(240, 315), anchor: "center", text(size: 8.2pt, fill: ink, weight: "bold")[$overline(x)$ 母代群体出生体重])
  draw.content(P(24, 154), anchor: "center", text(size: 8.2pt, fill: ink, weight: "bold", rotate(-90deg, reflow: true)[$overline(x)$ 子代出生体重]))
})
