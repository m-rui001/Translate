// =====================================================================
// 图 8.22 —— 一维管道模型：Piston Face（SURFACE 1）与谐振器管体（DUCT 2）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_22.png（675×232 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 675
#let Hp = 232
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 管体（大矩形，粗黑边）
  draw.rect(P(205, 20), P(650, 180), stroke: 6pt + ink, fill: white)
  // 左端活塞面（灰色矩形）
  draw.rect(P(174, 20), P(212, 180), stroke: 1.6pt + ink, fill: luma(140))
  // 活塞面下方细横条
  draw.line(P(174, 188), P(215, 188), stroke: 1.6pt + ink)

  // 文本
  draw.content(P(15, 18), text(size: 11pt)[BEGIN 0（起点）], anchor: "west")
  draw.content(P(70, 52), text(size: 12pt, style: "italic")[U], anchor: "center")
  draw.content(P(430, 100), text(size: 13pt)[DUCT 2（管道）], anchor: "center")
  // SURFACE 1（竖排，顺时针旋转 90°）
  draw.content(P(232, 100), text(size: 12pt, rotate(90deg)[SURFACE 1（表面）]), anchor: "center")

  // 左侧 U 双向箭头
  draw.line(P(4, 76), P(168, 76), stroke: 1.4pt + ink)
  draw.line(P(4, 76), P(20, 68), stroke: 1.4pt + ink)
  draw.line(P(4, 76), P(20, 84), stroke: 1.4pt + ink)
  draw.line(P(168, 76), P(152, 68), stroke: 1.4pt + ink)
  draw.line(P(168, 76), P(152, 84), stroke: 1.4pt + ink)

  // 底部尺寸 L = 5.00 m
  draw.line(P(205, 186), P(205, 226), stroke: 0.9pt + ink)
  draw.line(P(650, 186), P(650, 226), stroke: 0.9pt + ink)
  draw.line(P(205, 206), P(390, 206), stroke: 0.9pt + ink)
  draw.line(P(470, 206), P(650, 206), stroke: 0.9pt + ink)
  draw.line(P(205, 206), P(220, 198), stroke: 0.9pt + ink)
  draw.line(P(205, 206), P(220, 214), stroke: 0.9pt + ink)
  draw.line(P(650, 206), P(635, 198), stroke: 0.9pt + ink)
  draw.line(P(650, 206), P(635, 214), stroke: 0.9pt + ink)
  draw.content(P(430, 204), text(size: 13pt)[$L = 5.00 thin "m"$], anchor: "center")
})
