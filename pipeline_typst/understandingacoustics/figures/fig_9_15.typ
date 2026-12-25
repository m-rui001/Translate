// =====================================================================
// 图 9.15 —— 流体薄层上、下界面的导热热流率（傅里叶定律在 z±dz 处）
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_15.png（674×487 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 674
#let Hp = 487
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 上、中、下三层界面（中为虚线）
  draw.line(P(112, 76), P(610, 76), stroke: 2.4pt + ink)
  draw.line(P(112, 214), P(610, 214), stroke: (paint: ink, thickness: 1.6pt, dash: (8pt, 5pt)))
  draw.line(P(112, 330), P(610, 330), stroke: 2.4pt + ink)

  // 左侧 z 轴（向上箭头）
  draw.line(P(64, 340), P(64, 60), stroke: 1.2pt + ink)
  draw.line(P(64, 60), P(54, 84), stroke: 1.2pt + ink)
  draw.line(P(64, 60), P(74, 84), stroke: 1.2pt + ink)
  draw.content(P(42, 200), text(size: 14pt, style: "italic")[z], anchor: "center")

  // 上下热流箭头（向下，穿过中间虚线）
  draw.line(P(290, 88), P(290, 196), stroke: 1.6pt + ink)
  draw.line(P(290, 196), P(280, 174), stroke: 1.6pt + ink)
  draw.line(P(290, 196), P(300, 174), stroke: 1.6pt + ink)
  draw.line(P(290, 226), P(290, 316), stroke: 1.6pt + ink)
  draw.line(P(290, 316), P(280, 294), stroke: 1.6pt + ink)
  draw.line(P(290, 316), P(300, 294), stroke: 1.6pt + ink)

  // 右侧公式
  draw.content(P(370, 88), text(size: 12pt)[$dot(Q) = -kappa (partial T \/ partial z)_(z + d z)$], anchor: "west")
  draw.content(P(370, 300), text(size: 12pt)[$dot(Q) = -kappa (partial T \/ partial z)_(z - d z)$], anchor: "west")
})
