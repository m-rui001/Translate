// =====================================================================
// 图 8.23 —— 参数/目标表格对话框（Guesses、Targets、Bull's-eyes、Results）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_23.png（1120×236 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 236
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

#let ink = luma(20)
#let red = rgb("#c02020")
#let blue = rgb("#1a2a9a")
#let yellow = rgb("#ffff5a")
#let panel = rgb("#ecebe6")

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)
  draw.rect(P(2, 2), P(1118, 234), stroke: 1.2pt + rgb("#5b82c4"), fill: panel)

  // 黄色高亮分区
  draw.rect(P(12, 98), P(1096, 124), fill: yellow, stroke: none)
  draw.rect(P(430, 4), P(450, 160), fill: yellow, stroke: none)
  draw.rect(P(770, 4), P(790, 160), fill: yellow, stroke: none)

  // 分区标题
  draw.content(P(210, 22), text(size: 8pt)[猜想：], anchor: "center")
  draw.content(P(600, 22), text(size: 8pt)[目标：], anchor: "center")
  draw.content(P(610, 52), text(size: 8pt)[靶心], anchor: "center")
  draw.content(P(915, 52), text(size: 8pt)[结果], anchor: "center")

  // 列标题
  draw.content(P(30, 78), text(size: 7.8pt)[描述], anchor: "west")
  draw.content(P(200, 78), text(size: 7.8pt)[地址  值], anchor: "west")
  draw.content(P(350, 78), text(size: 7.8pt)[单位], anchor: "west")
  draw.content(P(456, 78), text(size: 7.8pt)[描述], anchor: "west")
  draw.content(P(650, 78), text(size: 7.8pt)[地址  值], anchor: "west")
  draw.content(P(808, 78), text(size: 7.8pt)[地址  值], anchor: "west")
  draw.content(P(1000, 78), text(size: 7.8pt)[单位], anchor: "west")

  // Guesses 数据
  draw.content(P(30, 114), text(size: 7.8pt)[BEGIN:|p|], anchor: "west")
  draw.content(P(196, 114), text(size: 7.8pt)[Od], anchor: "west")
  draw.content(P(252, 114), text(size: 7.8pt, fill: red)[1000.0], anchor: "west")
  draw.content(P(350, 114), text(size: 7.8pt)[Pa], anchor: "west")
  draw.content(P(30, 140), text(size: 7.8pt)[BEGIN:Ph(p)], anchor: "west")
  draw.content(P(196, 140), text(size: 7.8pt)[Oe], anchor: "west")
  draw.content(P(252, 140), text(size: 7.8pt, fill: red)[90.000], anchor: "west")
  draw.content(P(350, 140), text(size: 7.8pt)[deg], anchor: "west")

  // Targets 数据
  draw.content(P(456, 114), text(size: 7.8pt)[HARDE:R(1/z)], anchor: "west")
  draw.content(P(646, 114), text(size: 7.8pt)[4a], anchor: "west")
  draw.content(P(700, 114), text(size: 7.8pt, fill: blue)[0.0000], anchor: "west")
  draw.content(P(456, 140), text(size: 7.8pt)[HARDE:I(1/z)], anchor: "west")
  draw.content(P(646, 140), text(size: 7.8pt)[4b], anchor: "west")
  draw.content(P(700, 140), text(size: 7.8pt, fill: blue)[0.0000], anchor: "west")

  // Bull's-eyes 与 Results 数据
  draw.content(P(808, 114), text(size: 7.8pt)[4G], anchor: "west")
  draw.content(P(868, 114), text(size: 7.8pt, fill: red)[0.0000], anchor: "west")
  draw.content(P(808, 140), text(size: 7.8pt)[4H], anchor: "west")
  draw.content(P(868, 140), text(size: 7.8pt, fill: red)[0.0000], anchor: "west")

  // 水平滚动条
  draw.rect(P(10, 164), P(1098, 186), stroke: 0.6pt + luma(130), fill: luma(228))
  draw.rect(P(16, 168), P(600, 182), stroke: 0.5pt + luma(150), fill: rgb("#c7d8f5"))
  draw.rect(P(16, 166), P(40, 184), stroke: 0.6pt + luma(120), fill: luma(238))
  draw.line(P(34, 170), P(24, 175), P(34, 180), stroke: 1.0pt + luma(90))
  draw.rect(P(1068, 166), P(1092, 184), stroke: 0.6pt + luma(120), fill: luma(238))
  draw.line(P(1074, 170), P(1084, 175), P(1074, 180), stroke: 1.0pt + luma(90))

  // 底部按钮
  let buttons = (
    (6, 132, "关闭"),
    (140, 268, "编辑"),
    (276, 414, "移除"),
    (422, 572, "添加猜想"),
    (580, 706, "添加目标"),
    (714, 848, "全部清除"),
  )
  for (bx0, bx1, s) in buttons {
    draw.rect(P(bx0, 200), P(bx1, 228), stroke: 0.7pt + luma(130), fill: luma(244))
    draw.content(P((bx0 + bx1) / 2, 214), text(size: 8pt)[#s], anchor: "center")
  }
  // 右侧竖向滚动条
  draw.rect(P(1100, 6), P(1116, 160), stroke: 0.5pt + luma(150), fill: luma(228))
  draw.rect(P(1102, 8), P(1114, 30), stroke: 0.5pt + luma(120), fill: luma(240))
  draw.line(P(1104, 22), P(1108, 14), P(1112, 22), stroke: 1.0pt + luma(80))
  draw.rect(P(1102, 130), P(1114, 156), stroke: 0.5pt + luma(120), fill: luma(240))
  draw.line(P(1104, 140), P(1108, 148), P(1112, 140), stroke: 1.0pt + luma(80))
})
