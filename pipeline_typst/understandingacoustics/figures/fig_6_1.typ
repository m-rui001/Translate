// =====================================================================
// 图 6.1 —— 二维控制体（体积元）上的应力/压力示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_1.png（544×399 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 544
#let Hp = 399
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(25)

// 带箭头的线段（箭翼手绘，避免 marker 方向问题）
#let arrow(p0, p1, w: 6, stroke: 0.9pt + ink) = {
  draw.line(P(..p0), P(..p1), stroke: stroke)
  // 由像素坐标直接计算方向
  let (x0, y0) = p0
  let (x1, y1) = p1
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let hx = x0 + 0
  // 箭翼在像素空间按 w 像素构造
  draw.line(P(x1, y1), P(x1 - ux * w - uy * w * 0.6, y1 - uy * w + ux * w * 0.6), stroke: stroke)
  draw.line(P(x1, y1), P(x1 - ux * w + uy * w * 0.6, y1 - uy * w - ux * w * 0.6), stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 控制体矩形框
  draw.rect(P(108, 44), P(435, 320), stroke: 1.0pt + ink, fill: white)
  // 内部虚线：dx、dy 位置
  draw.line(P(215, 44), P(215, 168), stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 3pt)))
  draw.line(P(215, 198), P(215, 320), stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 3pt)))
  draw.line(P(108, 170), P(275, 170), stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 3pt)))
  draw.line(P(108, 196), P(275, 196), stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 3pt)))

  // 四边向外箭头与符号
  arrow((190, 14), (190, 40))
  arrow((355, 14), (355, 40))
  arrow((190, 326), (190, 350))
  arrow((355, 326), (355, 350))
  arrow((74, 160), (104, 160))
  arrow((74, 210), (104, 210))
  arrow((440, 160), (470, 160))
  arrow((440, 210), (470, 210))

  // 箭头文字 𝔖 dx / 𝔖 dy（用衬线斜体 S 近似花体）
  let S = text(style: "italic", size: 11pt)[S]
  draw.content(P(190, 10), text(size: 10pt)[#S dt], anchor: "south")
  draw.content(P(355, 10), text(size: 10pt)[#S dt], anchor: "south")
  draw.content(P(190, 354), text(size: 10pt)[#S dt], anchor: "north")
  draw.content(P(355, 354), text(size: 10pt)[#S dt], anchor: "north")
  draw.content(P(72, 184), text(size: 10pt)[#S dy], anchor: "east")
  draw.content(P(474, 184), text(size: 10pt)[#S dy], anchor: "west")

  // 内部尺寸标注
  draw.line(P(215, 320), P(242, 320), stroke: 0.7pt + ink)
  draw.line(P(242, 320), P(242, 290), stroke: 0.7pt + ink)
  draw.line(P(242, 290), P(215, 290), stroke: 0.7pt + ink)
  draw.content(P(250, 303), text(size: 11pt)[#text(style: "italic")[dx]], anchor: "west")
  draw.line(P(108, 170), P(96, 170), stroke: 0.7pt + ink)
  draw.line(P(96, 170), P(96, 140), stroke: 0.7pt + ink)
  draw.line(P(96, 140), P(108, 140), stroke: 0.7pt + ink)
  draw.content(P(94, 132), text(size: 11pt)[#text(style: "italic")[dy]], anchor: "east")
})
