// 图 14.10：按成就分组的相对过程图。(a) 高成就者；(b) 低成就者。
// 原图 932×530，两幅并排 processmapR 相对过程图，下缘标注分组。
#set page(width: 14.0cm, height: 14.0cm * 530 / 932, margin: 0pt, fill: white)
#set text(font: "Arial", size: 4pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_helper.typ": *

#let W = 932.0
#let H = 530.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#let panel(ox, vals, edges) = {
  let pos = (
    start: (25, 235), assignment: (84, 230), course: (168, 273), practicals: (243, 271),
    group: (380, 229), instructions: (305, 324), end: (446, 296),
  )
  let at(name) = {
    let (x, y) = pos.at(name)
    (x + ox, y)
  }
  for e in edges {
    let (a, b, bend, lab, lx, ly) = e
    pedge(u, at(a), at(b), bend: bend, label: lab, lpos: (lx + ox, ly),
      fs: 2.9pt, lw: 0.55pt, trim1: 20, trim2: 20)
  }
  pendpoint(u, ..at("start"), 10, "Start", col: rgb("#6aa84f"), fs: 5pt)
  pendpoint(u, ..at("end"), 10, "End", col: rgb("#a94442"), fs: 5pt)
  for (name, val, fillv) in vals {
    let lab = if name == "assignment" { "作业" } else if name == "course" { "课程浏览" } else if name == "practicals" { "实践" } else if name == "group" { "小组作业" } else { "说明" }
    let w = if name == "course" or name == "group" { 44 } else if name == "instructions" { 41 } else { 38 }
    let (fill, txt) = node-color(fillv, 1.0)
    pnode(u, ..at(name), w, 20, lab, value: val, fill: fill, txt: txt, fs: 2.7pt)
  }
  for (name, lab) in (("assignment", "54.06%"), ("course", "35.48%"), ("practicals", "35.48%"), ("group", "34.83%"), ("instructions", "36.85%")) {
    let w = if name == "course" or name == "group" { 44 } else { 40 }
    pself(u, ..at(name), w, lab, col: rgb("#1b6c9c"), lw: 0.55pt, fs: 2.6pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // (a) 高成就者
  let vals-h = (
    ("assignment", "4%", 0.12), ("course", "37.44%", 0.80),
    ("practicals", "12.77%", 0.32), ("group", "38.68%", 0.82),
    ("instructions", "7.06%", 0.20),
  )
  let edges-h = (
    ("start", "assignment", 0, "0.30%", 30, 218),
    ("start", "course", 26, "55.24%", 72, 298),
    ("start", "group", -92, "20.50%", 164, 142),
    ("start", "instructions", 96, "5.60%", 190, 364),
    ("assignment", "group", -82, "24.52%", 188, 214),
    ("assignment", "group", -66, "3.10%", 190, 232),
    ("assignment", "group", -52, "1.02%", 190, 248),
    ("assignment", "group", -40, "2.70%", 190, 262),
    ("assignment", "practicals", -34, "2.00%", 172, 286),
    ("assignment", "course", 20, "16.90%", 148, 306),
    ("course", "group", -28, "7.20%", 286, 286),
    ("course", "group", -14, "3.10%", 286, 302),
    ("course", "instructions", 40, "12.40%", 250, 342),
    ("course", "instructions", 50, "2.20%", 244, 358),
    ("practicals", "group", -14, "1.90%", 330, 300),
    ("practicals", "group", -2, "19.20%", 330, 314),
    ("practicals", "course", 24, "10.40%", 214, 302),
    ("practicals", "instructions", 16, "2.40%", 284, 334),
    ("practicals", "end", 42, "12.90%", 372, 344),
    ("group", "end", 0, "55.50%", 416, 264),
    ("group", "instructions", 26, "12.20%", 356, 318),
    ("instructions", "group", -20, "2.30%", 350, 294),
    ("instructions", "end", 0, "37.40%", 404, 326),
  )
  panel(0, vals-h, edges-h)

  // (b) 低成就者
  let vals-l = (
    ("assignment", "2%", 0.08), ("course", "34.75%", 0.74),
    ("practicals", "12.30%", 0.30), ("group", "41.82%", 0.88),
    ("instructions", "8.1%", 0.22),
  )
  let edges-l = (
    ("start", "assignment", 0, "0.45%", 30, 218),
    ("start", "course", 26, "52.10%", 72, 298),
    ("start", "group", -92, "23.40%", 164, 142),
    ("start", "instructions", 96, "5.80%", 190, 364),
    ("assignment", "group", -82, "29.80%", 188, 214),
    ("assignment", "group", -66, "3.50%", 190, 232),
    ("assignment", "group", -52, "0.90%", 190, 248),
    ("assignment", "group", -40, "3.20%", 190, 262),
    ("assignment", "practicals", -34, "2.20%", 172, 286),
    ("assignment", "course", 20, "18.10%", 148, 306),
    ("course", "group", -28, "5.60%", 286, 286),
    ("course", "group", -14, "3.30%", 286, 302),
    ("course", "instructions", 40, "11.80%", 250, 342),
    ("course", "instructions", 50, "2.60%", 244, 358),
    ("practicals", "group", -14, "1.80%", 330, 300),
    ("practicals", "group", -2, "17.80%", 330, 314),
    ("practicals", "course", 24, "9.90%", 214, 302),
    ("practicals", "instructions", 16, "2.50%", 284, 334),
    ("practicals", "end", 42, "13.30%", 372, 344),
    ("group", "end", 0, "52.80%", 416, 264),
    ("group", "instructions", 26, "13.80%", 356, 318),
    ("instructions", "group", -20, "2.60%", 350, 294),
    ("instructions", "end", 0, "33.20%", 404, 326),
  )
  panel(466, vals-l, edges-l)

  // 底部分组标注（与原图一致位于画布下缘）
  draw.content((233 * u, -513 * u), anchor: "center", text(size: 6.5pt)[(a) High achievers])
  draw.content((699 * u, -513 * u), anchor: "center", text(size: 6.5pt)[(b) Low achievers])
})
