// =====================================================================
// 图 7.3 —— 双原子分子模型：两质点由间距 d 的化学键相连
// 原图：pipeline_typst/understandingacoustics/figures/fig_7_3.png（544×211 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 544
#let Hp = 211
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 两个质点（灰色圆）
  draw.circle(P(68, 150), radius: 62 * u, stroke: 1.0pt + ink, fill: luma(150))
  draw.circle(P(492, 150), radius: 62 * u, stroke: 1.0pt + ink, fill: luma(150))
  // 化学键
  draw.line(P(128, 152), P(432, 152), stroke: 2.6pt + ink)

  // 间距标注 d
  draw.line(P(68, 8), P(68, 44), stroke: 0.9pt + ink)
  draw.line(P(492, 8), P(492, 44), stroke: 0.9pt + ink)
  draw.line(P(68, 24), P(250, 24), stroke: 0.9pt + ink)
  draw.line(P(322, 24), P(492, 24), stroke: 0.9pt + ink)
  // 左箭头（向左）
  draw.line(P(68, 24), P(84, 15), stroke: 0.9pt + ink)
  draw.line(P(68, 24), P(84, 33), stroke: 0.9pt + ink)
  // 右箭头（向右）
  draw.line(P(492, 24), P(476, 15), stroke: 0.9pt + ink)
  draw.line(P(492, 24), P(476, 33), stroke: 0.9pt + ink)
  draw.content(P(286, 22), text(size: 15pt, style: "italic")[d], anchor: "center")
})
