// ============================================================
// ch02 图：US Y-STR 数据库网页表单截图
// 原图 USY-STR.png（950×500）：标题 US Y-STR、蓝色标题栏与三个标签页，
// 白色内容区 “Common Markers” 下 4 列 × 6 行 Y-STR 基因座输入框；
// 已填 DYS19=14、DYS389I=11，其余显示 *。
// 网页截图，以矢量控件精确重绘。
// ============================================================
#set page(width: 950pt, height: 500pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let link = rgb(24, 78, 128)
#let panel = rgb(222, 232, 239)
#let tabgray = rgb(184, 196, 204)
#let band = rgb(232, 232, 232)

// 一个下拉微调框 + 右侧文本框
#let marker(x, y, name, val, label-size: 12pt, band-w: 170) = {
  // 浅灰标签底带
  draw.rect(P(x - 8, y - 12), P(x - 8 + band-w, y + 6), fill: band, stroke: none)
  draw.content(P(x, y), anchor: "west", text(size: label-size, fill: rgb(40, 40, 40))[#name])
  // 下拉微调框
  let by = y + 9
  draw.rect(P(x, by), P(x + 68, by + 16), fill: rgb(238, 238, 238), stroke: 0.9pt + rgb(150, 150, 150))
  draw.rect(P(x + 1, by + 1), P(x + 67, by + 7), fill: rgb(248, 248, 248), stroke: none)
  draw.content(P(x + 30, by + 8), anchor: "center", text(size: 11pt, fill: rgb(20, 20, 20))[#val])
  // 上下小箭头
  draw.line(P(x + 58, by + 5), P(x + 62, by + 1), P(x + 66, by + 5), close: true, fill: rgb(90, 90, 90), stroke: none)
  draw.line(P(x + 58, by + 11), P(x + 62, by + 15), P(x + 66, by + 11), close: true, fill: rgb(90, 90, 90), stroke: none)
  // 右侧文本框（空）
  draw.rect(P(x + 70, by), P(x + 118, by + 16), fill: white, stroke: 0.9pt + rgb(150, 150, 150))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(950, 500), fill: white, stroke: none)

  // ===== 左上大标题 US Y-STR（描边空心字） =====
  draw.content(P(44, 25), anchor: "west",
    text(size: 46pt, fill: white, stroke: 1.4pt + rgb(90, 90, 90), weight: "bold",
      font: ("Arial", "Noto Sans SC"))[US Y-STR])

  // ===== 外围浅蓝灰面板 =====
  draw.rect(P(26, 58), P(878, 500), fill: panel, stroke: 1pt + rgb(160, 176, 188))
  // 面板标题与版本信息
  draw.content(P(38, 80), anchor: "west", text(size: 20pt, fill: link, weight: "bold")[US Y-STR Database])
  draw.content(P(38, 112), anchor: "west", text(size: 11.5pt, fill: link)[Release: 3.1 | Last Updated: 02/02/2013])

  // ===== 标签栏 =====
  draw.rect(P(36, 138), P(870, 166), fill: tabgray, stroke: 1pt + rgb(150, 164, 174))
  // 当前标签页（白底、蓝色粗体）
  draw.rect(P(36, 138), P(170, 166), fill: white, stroke: 1pt + rgb(150, 164, 174))
  draw.content(P(50, 152), anchor: "west", text(size: 11pt, fill: link, weight: "bold")[Select Alleles])
  draw.content(P(190, 152), anchor: "west", text(size: 11pt, fill: rgb(40, 40, 40))[Input 单倍型(s) From Your File])
  draw.content(P(530, 152), anchor: "west", text(size: 11pt, fill: rgb(40, 40, 40))[Mixture Analysis Tools])

  // ===== 白色内容区 =====
  draw.rect(P(36, 166), P(870, 494), fill: white, stroke: 1pt + rgb(160, 176, 188))
  draw.content(P(46, 182), anchor: "west", text(size: 17pt, fill: rgb(20, 20, 20), weight: "bold")[Common Markers])

  // 4 列 × 6 行基因座
  let xs = (56, 250, 490, 650)
  let rows = (
    (("DYS19", "14"), ("DYS385", "*"), ("DYS389I", "11"), ("DYS389II", "*")),
    (("DYS390", "*"), ("DYS391", "*"), ("DYS392", "*"), ("DYS393", "*")),
    (("DYS437", "*"), ("DYS438", "*"), ("DYS439", "*"), ("DYS448", "*")),
    (("DYS456", "*"), ("DYS458", "*"), ("DYS635 (YGATAC4)", "*"), ("YGATAH4", "*")),
    (("DYS481", "*"), ("DYS533", "*"), ("DYS549", "*"), ("DYS570", "*")),
    (("DYS576", "*"), ("DYS643", "*")),
  )
  for (ri, row) in rows.enumerate() {
    let y = 222 + ri * 44.5
    for (ci, m) in row.enumerate() {
      marker(xs.at(ci), y, m.at(0), m.at(1),
        label-size: if m.at(0) == "DYS635 (YGATAC4)" { 11pt } else { 12pt },
        band-w: if m.at(0) == "DYS635 (YGATAC4)" { 196 } else { 170 })
    }
  }
})
