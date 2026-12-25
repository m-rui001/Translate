// =====================================================================
// 图 8.11 —— Helmholtz 共振器：球形腔体 + 短颈，颈长 Δx_neck
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_11.png（322×365 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 322
#let Hp = 365
#let Wc = 9
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 球形腔体（圆）
  draw.circle(P(112, 262), radius: 88 * u, stroke: 2.0pt + ink, fill: white)
  // 短颈（矩形管，向上延伸）
  draw.line(P(84, 174), P(84, 12), stroke: 2.0pt + ink)
  draw.line(P(140, 174), P(140, 12), stroke: 2.0pt + ink)
  // 擦除颈部与球相交处的圆弧（用白线遮盖）
  draw.line(P(84, 176), P(140, 176), stroke: 4pt + white)
  draw.line(P(85, 178), P(85, 175), stroke: 2pt + ink)
  draw.line(P(139, 178), P(139, 175), stroke: 2pt + ink)

  // 腔体体积 V 标注
  draw.content(P(142, 266), text(size: 13pt, style: "italic")[V], anchor: "west")

  // 颈长 Δx_neck 双箭头（右侧）
  draw.line(P(160, 12), P(214, 12), stroke: 0.8pt + ink)
  draw.line(P(160, 174), P(214, 174), stroke: 0.8pt + ink)
  draw.line(P(198, 12), P(198, 174), stroke: 1.0pt + ink)
  draw.line(P(198, 12), P(190, 26), stroke: 1.0pt + ink)
  draw.line(P(198, 12), P(206, 26), stroke: 1.0pt + ink)
  draw.line(P(198, 174), P(190, 160), stroke: 1.0pt + ink)
  draw.line(P(198, 174), P(206, 160), stroke: 1.0pt + ink)
  draw.content(P(212, 90), text(size: 12pt)[$Delta x_"neck"$], anchor: "west")
})
