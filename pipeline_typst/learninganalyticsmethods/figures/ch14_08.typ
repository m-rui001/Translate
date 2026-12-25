// 图 14.08：相对过程图。(a) 相对频次；(b) 相对案例频次。
// 原图 928×370，两幅并排 processmapR 相对过程图，节点与边标注为百分比。
#set page(width: 14.0cm, height: 14.0cm * 370 / 928, margin: 0pt, fill: white)
#set text(font: "Arial", size: 4pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_helper.typ": *

#let W = 928.0
#let H = 370.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

// 单幅相对过程图（ox 为横向偏移；pos 为相对面板坐标）
#let panel(ox, vals, edges, bend-scale: 1.0) = {
  let pos = (
    start: (25, 145), assignment: (84, 140), course: (168, 183), practicals: (243, 181),
    group: (380, 139), instructions: (305, 234), end: (446, 206),
  )
  let at(name) = {
    let (x, y) = pos.at(name)
    (x + ox, y)
  }
  for e in edges {
    let (a, b, bend, lab, lx, ly) = e
    pedge(u, at(a), at(b), bend: bend * bend-scale, label: lab, lpos: (lx + ox, ly),
      fs: 2.9pt, lw: 0.55pt, trim1: 20, trim2: 20)
  }
  pendpoint(u, ..at("start"), 10, "Start", col: rgb("#6aa84f"), fs: 5pt)
  pendpoint(u, ..at("end"), 10, "End", col: rgb("#a94442"), fs: 5pt)
  for (name, val, fillstr) in vals {
    let lab = if name == "assignment" { "作业" } else if name == "course" { "课程浏览" } else if name == "practicals" { "实践" } else if name == "group" { "小组作业" } else { "说明" }
    let w = if name == "course" { 44 } else if name == "group" { 44 } else if name == "instructions" { 41 } else { 38 }
    let (fill, txt) = node-color(fillstr, 1.0)
    pnode(u, ..at(name), w, 20, lab, value: val, fill: fill, txt: txt, fs: 2.9pt)
  }
  for (name, lab) in (("assignment", "54.06%"), ("course", "35.48%"), ("practicals", "35.48%"), ("group", "34.83%"), ("instructions", "36.85%")) {
    let w = if name == "course" or name == "group" { 44 } else { 40 }
    pself(u, ..at(name), w, lab, col: rgb("#1b6c9c"), lw: 0.55pt, fs: 2.8pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // (a) 相对频次
  let vals-a = (
    ("assignment", "5%", 0.12), ("course", "36.85%", 0.78),
    ("practicals", "12.23%", 0.32), ("group", "34.66%", 0.74),
    ("instructions", "7.8%", 0.22),
  )
  let edges-a = (
    ("start", "assignment", 0, "0.39%", 30, 128),
    ("start", "course", 26, "53.52%", 72, 208),
    ("start", "group", -92, "22.93%", 164, 52),
    ("start", "instructions", 96, "5.74%", 190, 274),
    ("assignment", "group", -82, "27.14%", 188, 124),
    ("assignment", "group", -66, "3.33%", 190, 142),
    ("assignment", "group", -52, "0.98%", 190, 158),
    ("assignment", "group", -40, "2.97%", 190, 172),
    ("assignment", "practicals", -34, "2.03%", 172, 196),
    ("assignment", "practicals", -18, "1.83%", 202, 206),
    ("assignment", "course", 20, "17.37%", 148, 216),
    ("assignment", "course", 36, "1.59%", 148, 232),
    ("course", "group", -28, "6.38%", 286, 196),
    ("course", "group", -14, "3.23%", 286, 212),
    ("course", "instructions", 40, "12.08%", 250, 252),
    ("course", "instructions", 50, "2.48%", 244, 268),
    ("course", "instructions", 8, "1.75%", 226, 244),
    ("practicals", "group", -14, "1.87%", 330, 210),
    ("practicals", "group", -2, "18.50%", 330, 224),
    ("practicals", "course", 24, "10.22%", 214, 212),
    ("practicals", "course", 38, "1.74%", 212, 228),
    ("practicals", "instructions", 16, "2.48%", 284, 244),
    ("practicals", "instructions", 28, "2.00%", 282, 260),
    ("practicals", "end", 42, "13.07%", 372, 254),
    ("group", "end", 0, "54.06%", 416, 174),
    ("group", "instructions", 26, "13.07%", 356, 228),
    ("instructions", "group", -20, "2.48%", 350, 204),
    ("instructions", "end", 0, "36.85%", 404, 236),
  )
  panel(0, vals-a, edges-a)

  // (b) 相对案例频次
  let vals-b = (
    ("assignment", "3%", 0.10), ("course", "41.85%", 0.86),
    ("practicals", "11.83%", 0.30), ("group", "38.35%", 0.80),
    ("instructions", "7.7%", 0.20),
  )
  let edges-b = (
    ("start", "assignment", 0, "0.35%", 30, 128),
    ("start", "course", 26, "55.56%", 72, 208),
    ("start", "group", -92, "21.13%", 164, 52),
    ("start", "instructions", 96, "5.50%", 190, 274),
    ("assignment", "group", -82, "27.40%", 188, 124),
    ("assignment", "group", -66, "3.10%", 190, 142),
    ("assignment", "group", -52, "1.02%", 190, 158),
    ("assignment", "group", -40, "2.80%", 190, 172),
    ("assignment", "practicals", -34, "2.10%", 172, 196),
    ("assignment", "course", 20, "17.90%", 148, 216),
    ("course", "group", -28, "6.80%", 286, 196),
    ("course", "group", -14, "3.40%", 286, 212),
    ("course", "instructions", 40, "11.90%", 250, 252),
    ("course", "instructions", 50, "2.30%", 244, 268),
    ("practicals", "group", -14, "1.70%", 330, 210),
    ("practicals", "group", -2, "18.20%", 330, 224),
    ("practicals", "course", 24, "10.00%", 214, 212),
    ("practicals", "instructions", 16, "2.30%", 284, 244),
    ("practicals", "end", 42, "12.80%", 372, 254),
    ("group", "end", 0, "57.10%", 416, 174),
    ("group", "instructions", 26, "12.60%", 356, 228),
    ("instructions", "group", -20, "2.30%", 350, 204),
    ("instructions", "end", 0, "38.40%", 404, 236),
  )
  panel(464, vals-b, edges-b)

  // 分图标题
  draw.content((230 * u, -(H - 8) * u), anchor: "center", text(size: 6.5pt, fill: rgb("#1c1c1c"))[(a) Relative])
  draw.content((700 * u, -(H - 8) * u), anchor: "center", text(size: 6.5pt, fill: rgb("#1c1c1c"))[(b) Relative cases])
})
