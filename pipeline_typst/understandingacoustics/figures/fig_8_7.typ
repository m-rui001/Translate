// =====================================================================
// 图 8.7 —— 立方体微元两侧的声压 p(x) 与 p(x+dx)（dy、dz、dx 标注）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_7.png（717×307 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 717
#let Hp = 307
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(35)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 立方体
  draw.line(P(232, 78), P(548, 78), P(548, 258), P(232, 258), close: true, stroke: 1.0pt + ink)
  draw.line(P(232, 78), P(292, 14), P(608, 14), P(548, 78), stroke: 1.0pt + ink)
  draw.line(P(608, 14), P(608, 194), P(548, 258), stroke: 1.0pt + ink)
  // 隐藏棱（虚线）
  draw.line(P(292, 14), P(292, 194), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 4pt)))
  draw.line(P(292, 194), P(548, 194), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 4pt)))
  draw.line(P(232, 258), P(292, 194), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 4pt)))

  // 左侧箭头 p(x)
  draw.line(
    P(4, 92), P(150, 92), P(150, 56), P(240, 132), P(150, 208), P(150, 172), P(4, 172),
    close: true, stroke: 1.1pt + ink, fill: white,
  )
  draw.content(P(118, 132), text(size: 13pt)[$p (x)$], anchor: "center")

  // 右侧箭头 p(x+dx)
  draw.line(
    P(713, 92), P(620, 92), P(620, 56), P(530, 132), P(620, 208), P(620, 172), P(713, 172),
    close: true, stroke: 1.1pt + ink, fill: white,
  )
  draw.content(P(638, 132), text(size: 13pt)[$p (x + d x)$], anchor: "center")

  // dy 标注（左上斜向）
  draw.line(P(140, 60), P(210, 4), stroke: 0.9pt + ink)
  draw.line(P(140, 60), P(150, 48), stroke: 0.9pt + ink)
  draw.line(P(140, 60), P(156, 66), stroke: 0.9pt + ink)
  draw.line(P(210, 4), P(200, 16), stroke: 0.9pt + ink)
  draw.line(P(210, 4), P(194, -2), stroke: 0.9pt + ink)
  draw.content(P(150, 22), text(size: 12pt, style: "italic")[dy], anchor: "center")

  // dz 标注（内部竖直双箭头）
  draw.line(P(430, 86), P(430, 250), stroke: 0.9pt + ink)
  draw.line(P(430, 86), P(423, 100), stroke: 0.9pt + ink)
  draw.line(P(430, 86), P(437, 100), stroke: 0.9pt + ink)
  draw.line(P(430, 250), P(423, 236), stroke: 0.9pt + ink)
  draw.line(P(430, 250), P(437, 236), stroke: 0.9pt + ink)
  draw.content(P(446, 166), text(size: 12pt, style: "italic")[dz], anchor: "west")

  // 底部 dx 与两端坐标
  draw.content(P(248, 282), text(size: 12pt)[$x$], anchor: "center")
  draw.content(P(392, 282), text(size: 12pt)[$d x$], anchor: "center")
  draw.content(P(556, 282), text(size: 12pt)[$x + d x$], anchor: "center")
})
