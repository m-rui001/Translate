// =====================================================================
// 图 7.2 —— 开口控制体的热力学第一定律：dQ（传入热）、dU（内能）、dW（对外做功）
// 原图：pipeline_typst/understandingacoustics/figures/fig_7_2.png（543×108 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 543
#let Hp = 108
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 控制体（厚边框矩形）
  draw.rect(P(98, 8), P(337, 96), stroke: 2.2pt + ink, fill: white)
  // 右侧灰色活塞
  draw.rect(P(338, 6), P(378, 99), stroke: 1.4pt + ink, fill: luma(160))

  // 左侧输入箭头 dQ
  draw.line(P(42, 54), P(86, 54), stroke: 1.4pt + ink)
  draw.line(P(86, 54), P(74, 46), stroke: 1.4pt + ink)
  draw.line(P(86, 54), P(74, 62), stroke: 1.4pt + ink)
  draw.content(P(10, 54), text(size: 14pt)[$d Q$], anchor: "west")

  // 内部内能 dU
  draw.content(P(188, 52), text(size: 14pt)[$d U$], anchor: "center")

  // 右侧输出箭头 dW
  draw.line(P(380, 54), P(468, 54), stroke: 1.4pt + ink)
  draw.line(P(468, 54), P(456, 46), stroke: 1.4pt + ink)
  draw.line(P(468, 54), P(456, 62), stroke: 1.4pt + ink)
  draw.content(P(492, 54), text(size: 14pt)[$d W$], anchor: "west")
})
