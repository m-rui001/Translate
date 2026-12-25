// =====================================================================
// 图 8.43 —— 浮标（Buoy）与随波起伏的水听器（Bobbing hydrophone）示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_43.png（544×718 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 544
#let Hp = 718
#let Wc = 10
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")

#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: rgb("#f4f4f1"), stroke: none)
  // 纸面轻微噪点
  for i in range(0, 120) {
    let px = calc.rem(i * 97, 530) + 6
    let py = calc.rem(i * 173, 700) + 8
    draw.circle(P(px, py), radius: 0.9 * u, fill: luma(205), stroke: none)
  }

  // 海面波浪线
  let pts = (
    (2, 142), (40, 148), (80, 132), (120, 136), (160, 152), (200, 158), (240, 146),
    (280, 130), (330, 118), (380, 116), (430, 128), (480, 146), (520, 160), (542, 168),
  )
  for i in range(0, pts.len() - 1) {
    draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: 1.4pt + ink)
  }

  // 浮标（黑色矩形）+ 顶部天线与十字标记
  draw.rect(P(214, 62), P(248, 162), fill: ink, stroke: none)
  draw.line(P(231, 22), P(231, 62), stroke: 1.6pt + ink)
  draw.line(P(215, 20), P(247, 20), stroke: 1.4pt + ink)
  draw.line(P(231, 8), P(231, 34), stroke: 1.4pt + ink)
  draw.content(P(288, 74), text(size: 15pt, style: "italic")[浮标], anchor: "west")

  // 长缆绳
  draw.line(P(231, 162), P(231, 612), stroke: 1.2pt + ink)

  // 水听器（下方黑色矩形）
  draw.rect(P(214, 610), P(246, 672), fill: ink, stroke: none)

  // 文字
  draw.content(P(280, 594), text(size: 15pt, style: "italic")[起伏], anchor: "west")
  draw.content(P(280, 646), text(size: 15pt, style: "italic")[水听器], anchor: "west")
})
