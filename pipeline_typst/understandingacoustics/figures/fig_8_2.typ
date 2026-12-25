// =====================================================================
// 图 8.2 —— 气体微元的质量流入/流出示意（dy、dz 尺寸标注）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_2.png（799×243 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 799
#let Hp = 243
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 立方体（前表面 + 顶面/右侧面斜投影）
  draw.line(P(208, 84), P(488, 84), P(488, 242), P(208, 242), close: true, stroke: 1.0pt + ink)
  draw.line(P(208, 84), P(272, 40), P(552, 40), P(488, 84), stroke: 1.0pt + ink)
  draw.line(P(552, 40), P(552, 198), P(488, 242), stroke: 1.0pt + ink)
  // 被遮挡的隐藏棱（虚线）
  draw.line(P(272, 40), P(272, 198), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 4pt)))
  draw.line(P(272, 198), P(488, 198), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 4pt)))
  draw.line(P(208, 242), P(272, 198), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 4pt)))

  // 左侧大箭头：Mass Flows In
  draw.line(
    P(4, 116), P(186, 116), P(186, 84), P(236, 133), P(186, 182), P(186, 150),
    P(4, 150), close: true, stroke: 1.1pt + ink, fill: white,
  )
  draw.content(P(112, 132), text(size: 12pt)[质量流入], anchor: "center")

  // 右侧大箭头：Mass Flows Out
  draw.line(
    P(610, 84), P(760, 84), P(760, 40), P(828, 110), P(760, 180), P(760, 136),
    P(610, 136), close: true, stroke: 1.1pt + ink, fill: white,
  )
  draw.content(P(676, 108), text(size: 12pt)[质量流出], anchor: "center")

  // dy 标注（左上斜向）
  draw.line(P(176, 78), P(240, 24), stroke: 0.9pt + ink)
  draw.line(P(176, 78), P(184, 64), stroke: 0.9pt + ink)
  draw.line(P(176, 78), P(194, 82), stroke: 0.9pt + ink)
  draw.line(P(240, 24), P(232, 38), stroke: 0.9pt + ink)
  draw.line(P(240, 24), P(222, 20), stroke: 0.9pt + ink)
  draw.content(P(160, 30), text(size: 11pt, style: "italic")[dy], anchor: "center")

  // dz 标注（立方体内部竖直双箭头）
  draw.line(P(432, 88), P(432, 238), stroke: 0.9pt + ink)
  draw.line(P(432, 88), P(426, 100), stroke: 0.9pt + ink)
  draw.line(P(432, 88), P(438, 100), stroke: 0.9pt + ink)
  draw.line(P(432, 238), P(426, 226), stroke: 0.9pt + ink)
  draw.line(P(432, 238), P(438, 226), stroke: 0.9pt + ink)
  draw.content(P(404, 160), text(size: 12pt, style: "italic")[dz], anchor: "center")
})
