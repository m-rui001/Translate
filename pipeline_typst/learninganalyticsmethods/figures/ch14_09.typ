// 图 14.09：时间性能过程图（performance map）
// 原图 936×636，红色系过程图；节点为活动频次与占比，边标注平均转移耗时（mins）。
#set page(width: 14.0cm, height: 14.0cm * 636 / 936, margin: 0pt, fill: white)
#set text(font: "Arial", size: 4pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_helper.typ": *

#let W = 936.0
#let H = 636.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#let red = rgb("#b03a3a")
#let red-fill = rgb("#f3dede")
#let red-txt = rgb("#7a2020")

// 带浅色圆角底板的红色边标签
#let red-label(lx, ly, s, fs: 3.6pt) = {
  draw.content((lx * u, -ly * u), anchor: "center",
    box(fill: rgb("#f7e8e8"), inset: (x: 2.2pt, y: 0.9pt), radius: 2pt,
      text(size: fs, fill: rgb("#6b1f1f"), s)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 与原图一致的偏移布局：内容位于画面右下方，左上留白
  let pos = (
    start: (398, 393), assignment: (470, 390), course: (537, 457),
    practicals: (640, 436), group: (843, 393), instructions: (738, 522), end: (907, 497),
  )
  let at(name) = pos.at(name)
  // 边：(from, to, bend, label, lx, ly)
  let edges = (
    ("start", "assignment", 0, "0.67 mins", 430, 374),
    ("start", "course", 38, "1.55 mins", 446, 512),
    ("start", "group", -128, "1.58 mins", 610, 250),
    ("start", "group", 150, "0.70 mins", 600, 560),
    ("start", "instructions", 80, "0.73 mins", 600, 500),
    ("assignment", "group", -110, "1.13 mins", 600, 344),
    ("assignment", "group", -90, "0.94 mins", 598, 364),
    ("assignment", "group", -70, "0.81 mins", 596, 382),
    ("assignment", "practicals", -42, "0.97 mins", 560, 420),
    ("assignment", "practicals", -20, "0.76 mins", 608, 436),
    ("assignment", "course", 24, "1.05 mins", 498, 438),
    ("assignment", "course", 50, "0.73 mins", 494, 460),
    ("course", "group", -36, "1.47 mins", 716, 430),
    ("course", "group", -16, "1.20 mins", 718, 448),
    ("course", "instructions", 44, "0.90 mins", 650, 502),
    ("course", "instructions", 58, "0.69 mins", 642, 520),
    ("practicals", "group", -10, "0.58 mins", 760, 438),
    ("practicals", "course", 28, "0.80 mins", 600, 470),
    ("practicals", "instructions", 22, "1.12 mins", 700, 486),
    ("practicals", "end", 44, "1.34 mins", 846, 520),
    ("group", "end", 0, "0.58 mins", 878, 440),
    ("group", "instructions", 30, "0.57 mins", 812, 486),
    ("instructions", "group", -22, "0.92 mins", 812, 446),
    ("instructions", "end", 0, "0.57 mins", 846, 512),
  )
  for e in edges {
    let (a, b, bend, lab, lx, ly) = e
    pedge(u, at(a), at(b), bend: bend, col: red, lw: 0.75pt, fs: 3.6pt, trim1: 26, trim2: 26)
    red-label(lx, ly, lab)
  }
  // 起点 / 终点（红色）
  pendpoint(u, ..at("start"), 14, "Start", col: rgb("#4c9a3a"), fs: 6pt)
  pendpoint(u, ..at("end"), 14, "End", col: red, fs: 6pt)
  // 活动节点（浅红底 + 红色边框，三行：名称 / 频次 / 占比）
  let info = (
    ("assignment", "作业", "7389", "(6.6%)", 60),
    ("course", "课程浏览", "25293", "(30.98%)", 66),
    ("practicals", "实践", "10020", "(12.23%)", 62),
    ("group", "小组作业", "32748", "(39.98%)", 70),
    ("instructions", "说明", "6474", "(7.9%)", 66),
  )
  for (key, name, cnt, pct, w) in info {
    let (x, y) = at(key)
    draw.rect(((x - w / 2) * u, -(y - 19) * u), ((x + w / 2) * u, -(y + 19) * u),
      radius: 2.4pt, fill: red-fill, stroke: 0.7pt + red)
    draw.content((x * u, -(y - 9.5) * u), anchor: "center", text(size: 3.8pt, fill: red-txt, weight: "bold", name))
    draw.content((x * u, -y * u), anchor: "center", text(size: 3.8pt, fill: red-txt, weight: "bold", cnt))
    draw.content((x * u, -(y + 9.5) * u), anchor: "center", text(size: 3.6pt, fill: red-txt, pct))
  }
  // 自环（红色弧线 + 浅色标签）
  for (key, lab, w) in (("assignment", "0.58 mins", 60), ("practicals", "0.76 mins", 60), ("group", "1.34 mins", 70), ("instructions", "0.92 mins", 66)) {
    let (x, y) = at(key)
    draw.bezier(
      ((x - w * 0.18) * u, -(y - 19) * u),
      ((x + w * 0.18) * u, -(y - 19) * u),
      ((x - w * 0.22) * u, -(y - 37) * u),
      ((x + w * 0.22) * u, -(y - 37) * u),
      stroke: (paint: red, thickness: 0.75pt), mark: (end: "stealth", fill: red, scale: 0.55),
    )
    red-label(x, y - 45, lab)
  }
})
