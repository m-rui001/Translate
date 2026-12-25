// =====================================================================
// 图 9.38 —— 印章形状 × 装饰纹样分类矩阵
// 原图：figures/fig_9.38.jpg（491×757）
// 5 列：装饰纹样 / 印章形状（BIG SEAL、OXHIDE SEAL、CROSS SEAL、
// SMALL SEAL）；8 行纹样类别；单元格内为对应印章摹本与编号
// （seal 1–26、seal 8、seal 20 等）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 491
#let H = 757
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#dcdcdc")
#let thin = (paint: ink, thickness: 0.5pt)
#let lw = (paint: ink, thickness: 0.9pt)

// 印章轮廓（按形状）
#let seal(shape, x, y, s: 1) = {
  if shape == "大" {
    draw.line(P(x - 28 * s, y - 26 * s), P(x - 8 * s, y - 34 * s), P(x + 20 * s, y - 30 * s), P(x + 32 * s, y - 6 * s), P(x + 24 * s, y + 22 * s), P(x - 6 * s, y + 30 * s), P(x - 28 * s, y + 18 * s), close: true, stroke: lw, fill: rgb("#ededed"))
  } else if shape == "ox" {
    draw.line(P(x - 26 * s, y - 24 * s), P(x, y - 32 * s), P(x + 28 * s, y - 20 * s), P(x + 20 * s, y + 12 * s), P(x + 4 * s, y + 34 * s), P(x - 10 * s, y + 24 * s), P(x - 28 * s, y + 2 * s), close: true, stroke: lw, fill: rgb("#ededed"))
  } else if shape == "十字" {
    draw.line(P(x, y - 34 * s), P(x + 10 * s, y - 14 * s), P(x + 32 * s, y - 8 * s), P(x + 14 * s, y + 6 * s), P(x + 18 * s, y + 30 * s), P(x, y + 16 * s), P(x - 18 * s, y + 30 * s), P(x - 14 * s, y + 6 * s), P(x - 32 * s, y - 8 * s), P(x - 10 * s, y - 14 * s), close: true, stroke: lw, fill: rgb("#ededed"))
  } else {
    draw.rect(P(x - 18 * s, y - 20 * s), P(x + 18 * s, y + 20 * s), fill: rgb("#ededed"), stroke: lw)
    draw.line(P(x - 12 * s, y - 14 * s), P(x + 12 * s, y - 14 * s), P(x + 12 * s, y + 14 * s), P(x - 12 * s, y + 14 * s), close: true, stroke: thin)
  }
}
// 纹样填充（按类别）
#let pattern(kind, x, y, s: 1) = {
  if kind == "动物" {
    // 兽头
    draw.circle(P(x - 8 * s, y), radius: 7 * s * u, stroke: thin)
    draw.circle(P(x + 8 * s, y), radius: 7 * s * u, stroke: thin)
    draw.line(P(x - 4 * s, y + 6 * s), P(x, y + 14 * s), P(x + 4 * s, y + 6 * s), stroke: thin)
  } else if kind == "geo" {
    for i in range(3) { draw.line(P(x - 18 * s + i * 12 * s, y - 20 * s), P(x - 18 * s + i * 12 * s + 6 * s, y - 10 * s), stroke: thin); draw.line(P(x - 18 * s + i * 12 * s, y + 20 * s), P(x - 18 * s + i * 12 * s + 6 * s, y + 10 * s), stroke: thin) }
    draw.line(P(x - 20 * s, y - 4 * s), P(x + 20 * s, y - 2 * s), stroke: thin); draw.line(P(x - 20 * s, y + 6 * s), P(x + 20 * s, y + 4 * s), stroke: thin)
  } else if kind == "弧形" {
    for i in range(3) { for j in range(3) { draw.circle(P(x - 14 * s + i * 14 * s, y - 14 * s + j * 14 * s), radius: 6 * s * u, stroke: thin) } }
  } else if kind == "十字" {
    draw.line(P(x, y - 22 * s), P(x, y + 22 * s), stroke: thin); draw.line(P(x - 22 * s, y), P(x + 22 * s, y), stroke: thin)
    draw.line(P(x - 12 * s, y - 12 * s), P(x + 12 * s, y + 12 * s), stroke: thin); draw.line(P(x - 12 * s, y + 12 * s), P(x + 12 * s, y - 12 * s), stroke: thin)
  } else if kind == "圆" {
    for i in range(3) { for j in range(3) { draw.circle(P(x - 14 * s + i * 14 * s, y - 14 * s + j * 14 * s), radius: 5 * s * u, stroke: thin) } }
    draw.line(P(x - 20 * s, y - 22 * s), P(x + 20 * s, y - 22 * s), stroke: thin)
  } else if kind == "直" {
    for i in range(5) { draw.line(P(x - 20 * s + i * 10 * s, y - 22 * s), P(x - 14 * s + i * 10 * s, y + 22 * s), stroke: thin) }
  } else {
    for j in range(5) { draw.line(P(x - 22 * s, y - 20 * s + j * 10 * s), P(x - 6 * s, y - 16 * s + j * 10 * s), P(x + 8 * s, y - 20 * s + j * 10 * s), P(x + 22 * s, y - 16 * s + j * 10 * s), stroke: thin) }
  }
}
#let sealcap(x, y, s) = draw.content(P(x, y), text(size: 5.0pt)[#s], anchor: "center")
// 单元格：印形 + 纹样 + 编号
#let cell(x, y, shape, kind, s: 1, label: "印章") = {
  seal(shape, x, y + 6, s: s); pattern(kind, x, y + 6, s: s)
  sealcap(x, y - 28 * s, label)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 表格网格
  let colx = (110, 200, 300, 398, 491)
  let rowy = (84, 176, 270, 368, 466, 566, 648, 757)
  for x in colx { draw.line(P(x, 4), P(x, 753), stroke: (paint: ink, thickness: 0.7pt)) }
  for y in rowy { draw.line(P(4, y), P(487, y), stroke: (paint: ink, thickness: 0.7pt)) }
  draw.rect(P(4, 4), P(487, 753), stroke: (paint: ink, thickness: 0.8pt))
  // 左上斜线表头
  draw.line(P(4, 4), P(110, 84), stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(56, 38), rotate(-25deg, reflow: true, text(size: 5.8pt)[印章 SHAPE]), anchor: "center")
  draw.content(P(34, 68), rotate(-25deg, reflow: true, text(size: 5.8pt)[装饰]), anchor: "center")
  draw.content(P(64, 76), rotate(-25deg, reflow: true, text(size: 5.8pt)[纹样]), anchor: "center")
  // 表头
  for (x, s) in ((155, "大 印章"), (250, "OXHIDE 印章"), (349, "十字 印章"), (444, "小 印章")) {
    draw.content(P(x, 42), text(size: 6.4pt, weight: "bold")[#s], anchor: "center")
  }

  // 行标签
  let rows = ("动物纹样", "几何纹样\nWITH 波状线", "REPEATED 弧形\nPATTERN", "中\nCOMPOSITION\nWITH 4 十字", "中\nCOMPOSITION\nWITH 5 圆\nAND 直 / 波状\nLINES", "圆与\nWAVY 线", "直 与\nWAVY 线", "波状线")
  let centers = (130, 223, 319, 417, 516, 607, 702, 750)
  for (i, r) in rows.enumerate() {
    let lines = r.split("\n")
    let n = lines.len()
    let cy = if i == 0 { 130 } else if i == 1 { 223 } else if i == 2 { 319 } else if i == 3 { 417 } else if i == 4 { 516 } else if i == 5 { 607 } else if i == 6 { 702 } else { 715 }
    for (k, ln) in lines.enumerate() {
      draw.content(P(56, cy + (k - (n - 1) / 2) * 9), text(size: 5.6pt, weight: "bold")[#ln], anchor: "center")
    }
  }

  // ================= 单元格内容 =================
  // row 1 animal
  cell(444, 130, "小", "动物", s: 0.8, label: "印章 20"); cell(468, 132, "小", "动物", s: 0.55, label: "印章 8")

  // row 2 geometric wavy
  cell(155, 223, "大", "geo", s: 0.8, label: "印章 27"); cell(250, 223, "ox", "geo", s: 1.0, label: "印章 6"); cell(349, 223, "十字", "geo", s: 1.0, label: "印章 3"); cell(444, 223, "小", "geo", s: 0.85, label: "印章 1")

  // row 3 repeated curved
  cell(155, 319, "大", "弧形", s: 1.0, label: "印章 12"); cell(250, 319, "ox", "弧形", s: 0.9, label: "印章 7"); cell(349, 319, "十字", "弧形", s: 0.95, label: "印章 4")

  // row 4 central 4 crosses
  cell(250, 417, "ox", "十字", s: 0.95, label: "印章 23")

  // row 5 central 5 circles
  cell(250, 516, "ox", "圆", s: 0.85, label: "印章 24"); cell(295, 516, "大", "圆", s: 0.7, label: "印章 20")

  // row 6 circles and wavy
  cell(250, 607, "ox", "圆", s: 0.7, label: "印章 22"); cell(295, 607, "十字", "圆", s: 0.7, label: "印章 5"); cell(444, 607, "小", "圆", s: 0.7, label: "印章 2")
  cell(250, 578, "ox", "圆", s: 0.55, label: "印章 16"); cell(295, 635, "大", "圆", s: 0.6, label: "印章 11")

  // row 7 straight and wavy
  cell(250, 702, "ox", "直", s: 0.7, label: "印章 13"); cell(295, 702, "大", "直", s: 0.75, label: "印章 25")

  // row 8 wavy
  cell(250, 720, "ox", "波状", s: 0.9, label: "印章 10"); cell(295, 720, "大", "波状", s: 0.85, label: "印章 21"); cell(444, 720, "小", "波状", s: 0.8, label: "印章 17")
  cell(215, 744, "ox", "波状", s: 0.45, label: "印章 15"); cell(245, 744, "ox", "波状", s: 0.45, label: "印章 26"); cell(275, 744, "ox", "波状", s: 0.45, label: "印章 19"); cell(305, 744, "ox", "波状", s: 0.45, label: "印章 18")
})