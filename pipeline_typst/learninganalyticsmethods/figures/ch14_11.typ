// 图 14.11：带播放时间轴的过程动画界面（processanimateR）
// 原图 899×588：过程图 + 底部日期时间轴 + 右侧缩放/重置控件。
#set page(width: 14.0cm, height: 14.0cm * 588 / 899, margin: 0pt, fill: white)
#set text(font: "Arial", size: 5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_helper.typ": *

#let W = 899.0
#let H = 588.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

// 过程图节点坐标（按原图像素量取；内容整体偏左中，右侧为控件与 End）
#let pos = (
  start: (152, 213),
  assignment: (219, 211),
  course: (339, 281),
  practicals: (437, 259),
  group: (642, 212),
  instructions: (551, 338),
  end: (797, 310),
)
#let at(name) = pos.at(name)
#let lab-of(name) = if name == "assignment" { "作业" } else if name == "course" { "课程浏览" } else if name == "practicals" { "实践" } else if name == "group" { "小组作业" } else { "说明" }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 频次过程图（与图 14.6 上幅同拓扑；值为整体计数） =====
  let vals = (
    ("assignment", 7389), ("course", 25293), ("practicals", 10020),
    ("group", 32748), ("instructions", 6474),
  )
  let edges = (
    ("start", "assignment", 0, "793", 182, 195),
    ("start", "course", 38, "9059", 218, 300),
    ("start", "group", -132, "2129", 366, 62),
    ("start", "group", 168, "542", 366, 462),
    ("start", "instructions", 70, "125", 392, 420),
    ("assignment", "group", -108, "1253", 328, 152),
    ("assignment", "group", -88, "313", 324, 174),
    ("assignment", "group", -68, "219", 320, 194),
    ("assignment", "group", -124, "927", 296, 132),
    ("assignment", "practicals", -42, "148", 292, 214),
    ("assignment", "practicals", -24, "153", 328, 232),
    ("assignment", "course", 22, "1280", 246, 256),
    ("assignment", "course", 48, "1608", 244, 278),
    ("course", "group", -38, "6089", 486, 228),
    ("course", "group", -20, "6885", 488, 247),
    ("course", "instructions", 42, "2566", 472, 356),
    ("course", "instructions", 58, "2246", 462, 380),
    ("course", "instructions", 8, "158", 430, 346),
    ("practicals", "group", -16, "361", 548, 244),
    ("practicals", "group", -2, "324", 546, 260),
    ("practicals", "course", 28, "1960", 392, 284),
    ("practicals", "course", 48, "1651", 388, 306),
    ("practicals", "instructions", 18, "175", 506, 314),
    ("practicals", "instructions", 32, "203", 504, 334),
    ("practicals", "end", 46, "782", 640, 312),
    ("practicals", "end", 62, "654", 636, 334),
    ("group", "end", 0, "2912", 722, 250),
    ("group", "instructions", 32, "3306", 588, 412),
    ("instructions", "group", -24, "1286", 598, 286),
    ("instructions", "course", 22, "1266", 466, 358),
    ("instructions", "end", 0, "693", 678, 336),
  )
  for e in edges {
    let (a, b, bend, lab, lx, ly) = e
    pedge(u, at(a), at(b), bend: bend, label: lab, lpos: (lx, ly), fs: 3.6pt, lw: 0.75pt, trim1: 27, trim2: 27)
  }
  // 起点 / 终点
  pendpoint(u, ..at("start"), 14, "Start", col: rgb("#6aa84f"), fs: 6pt)
  pendpoint(u, ..at("end"), 14, "End", col: rgb("#a94442"), fs: 6pt)
  // 活动节点
  for (name, val) in vals {
    let (fill, txt) = node-color(val, 32748)
    let w = if name == "group" { 74 } else if name == "course" { 70 } else if name == "instructions" { 68 } else if name == "assignment" { 64 } else { 66 }
    pnode(u, ..at(name), w, 32, lab-of(name), value: str(val), fill: fill, txt: txt, fs: 4.1pt)
  }
  // 自环
  for (name, lab) in (("assignment", 4344), ("practicals", 6631), ("group", 22429), ("instructions", 2392)) {
    let w = if name == "group" { 74 } else if name == "instructions" { 68 } else { 64 }
    pself(u, ..at(name), w, str(lab), col: rgb("#1b6c9c"), lw: 0.75pt, fs: 3.6pt)
  }
  // 高性能节点上的“活动数量”小圆点示意（原图在若干边/节点周围显示动画气泡）
  for (x, y) in ((244, 292), (339, 296), (437, 240), (480, 330)) {
    draw.circle((x * u, -y * u), radius: 6 * u, fill: rgb("#e8f2f8"), stroke: 0.5pt + rgb("#9fc4da"))
  }

  // ===== 右侧控件：+ / RESET / − =====
  for (yy, txt) in ((402, "+"), (441, "RESET"), (480, "−")) {
    let w = if txt == "RESET" { 58 } else { 44 }
    draw.rect(((758 - w / 2) * u, -(yy - 11) * u), ((758 + w / 2) * u, -(yy + 11) * u), fill: white, stroke: 0.7pt + rgb("#bdbdbd"), radius: 2pt)
    draw.content((758 * u, -yy * u), anchor: "center", text(size: 5.4pt, fill: rgb("#555555"), txt))
  }

  // ===== 底部时间轴 =====
  // 暂停按钮与时间戳
  draw.rect((38 * u, -506 * u), (48 * u, -522 * u), fill: rgb("#555555"), stroke: none)
  draw.rect((51 * u, -506 * u), (61 * u, -522 * u), fill: rgb("#555555"), stroke: none)
  draw.content((66 * u, -514 * u), anchor: "west", text(size: 4.8pt, fill: rgb("#444444"))[9/10/2019 2:57:05 AM])
  // 横轴
  draw.line((105 * u, -522 * u), (872 * u, -522 * u), stroke: 1.3pt + rgb("#3a3a3a"))
  for i in range(6) {
    let x = 168 + i * 128
    draw.line((x * u, -517 * u), (x * u, -527 * u), stroke: 0.9pt + rgb("#3a3a3a"))
    let lab = ("Sep 22", "Sep 29", "Oct 06", "Oct 13", "Oct 20", "Oct 27").at(i)
    draw.content((x * u, -538 * u), anchor: "center", text(size: 4.8pt, fill: rgb("#3a3a3a"), lab))
  }
  // 当前时间滑块（蓝绿色小圆，靠近左端）
  draw.circle((132 * u, -522 * u), radius: 6 * u, fill: rgb("#4a9fbf"), stroke: 0.8pt + white)
})
