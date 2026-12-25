// =====================================================================
// 图 9.12 —— 圆管内的定常层流（Poiseuille）抛物线速度剖面（半径 a，管径 2a）
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_12.png（717×336 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 717
#let Hp = 336
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 上下管壁（粗线）
  draw.line(P(160, 12), P(700, 12), stroke: 4.2pt + ink)
  draw.line(P(160, 326), P(700, 326), stroke: 4.2pt + ink)
  // 中心点划线
  draw.line(P(0, 169), P(717, 169), stroke: (paint: ink, thickness: 0.8pt, dash: (9pt, 4pt, 1.5pt, 4pt)))

  // 管径 2a 尺寸（左侧）
  draw.line(P(112, 12), P(112, 326), stroke: 0.9pt + ink)
  draw.line(P(96, 12), P(128, 12), stroke: 0.9pt + ink)
  draw.line(P(96, 326), P(128, 326), stroke: 0.9pt + ink)
  draw.line(P(112, 12), P(102, 34), stroke: 0.9pt + ink)
  draw.line(P(112, 12), P(122, 34), stroke: 0.9pt + ink)
  draw.line(P(112, 326), P(102, 304), stroke: 0.9pt + ink)
  draw.line(P(112, 326), P(122, 304), stroke: 0.9pt + ink)
  draw.content(P(74, 160), text(size: 17pt)[$2 a$], anchor: "center")

  // 抛物线速度剖面（向右的箭头，起点 x=300，中心最大 300）
  let xbase = 300
  let n = 25
  let R = 154
  for i in range(0, n) {
    let t = -1 + 2 * i / (n - 1)      // -1..1
    let y = 169 + t * R
    let len = 300 * (1 - t * t) + 8
    draw.line(P(xbase, y), P(xbase + len, y), stroke: 1.5pt + ink)
    draw.line(P(xbase + len, y), P(xbase + len - 12, y - 4.5), stroke: 1.5pt + ink)
    draw.line(P(xbase + len, y), P(xbase + len - 12, y + 4.5), stroke: 1.5pt + ink)
  }
})
