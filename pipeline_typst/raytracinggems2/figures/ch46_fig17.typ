// ============================================================
// 图 46-17：接触阴影的光源-遮挡物-接收面几何（849×315 像素）
// 黄色圆为光源 R，灰色竖条为遮挡板，橙色虚线圆为接收面 R'；
// 光线从 Lp 经 Hp 到 Sp，α 为半影角；右下为图例。
// ============================================================
#set page(width: 849pt, height: 315pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let yellow = rgb(255, 238, 128)
#let orange = rgb(220, 130, 30)
#let green = rgb(150, 200, 40)
#let red = rgb(200, 40, 50)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 315), fill: white, stroke: none)
  // 半透明灰色投射锥（先画在最底层）
  draw.line(..(P(258, 88), P(320, 195), P(500, 235), P(472, 40)), close: true, fill: rgb(190, 190, 190).transparentize(60%), stroke: none)
  // 遮挡板
  draw.rect(P(258, 88), P(310, 195), fill: rgb(190, 190, 190), stroke: 1.2pt + black)
  // 光源圆与接收面虚线圆
  draw.circle(P(66, 168), radius: 44, fill: yellow, stroke: 1.2pt + black)
  draw.circle(P(545, 80), radius: 58, fill: none, stroke: (paint: orange, thickness: 2pt, dash: (7pt, 5pt)))
  // 光线
  draw.line(P(88, 170), P(545, 132), stroke: 1.3pt + black)
  draw.line(P(88, 170), P(318, 95), stroke: 1.3pt + black)
  draw.line(P(88, 170), P(545, 28), stroke: 1.3pt + black)
  draw.line(P(48, 200), P(292, 120), stroke: 1.3pt + black)
  draw.line(P(455, 55), P(430, 150), stroke: 1.3pt + black)
  // 关键点
  draw.circle(P(88, 170), radius: 4.5, fill: yellow, stroke: 1pt + black)
  draw.circle(P(318, 95), radius: 7, fill: red, stroke: 1pt + black)
  draw.circle(P(545, 132), radius: 6.5, fill: green, stroke: 1pt + black)
  // 标签
  draw.content(P(88, 188), anchor: "center", text(size: 14pt)[R])
  draw.content(P(548, 50), anchor: "center", text(size: 14pt)[R'])
  draw.content(P(272, 132), anchor: "center", text(size: 13pt)[$alpha$])
  draw.content(P(368, 122), anchor: "center", text(size: 13pt)[$alpha$])
  draw.content(P(392, 84), anchor: "center", text(size: 14pt)[hitT])
  // 图例
  draw.circle(P(700, 166), radius: 6, fill: yellow, stroke: 1pt + black)
  draw.content(P(712, 166), anchor: "west", text(size: 12.5pt)[光源位置 Lp])
  draw.circle(P(700, 205), radius: 6, fill: red, stroke: 1pt + black)
  draw.content(P(712, 205), anchor: "west", text(size: 12.5pt)[命中位置 Hp])
  draw.circle(P(700, 244), radius: 6, fill: green, stroke: 1pt + black)
  draw.content(P(712, 244), anchor: "west", text(size: 12.5pt)[表面位置 Sp])
  // 底部绿色分隔线
  draw.line(P(16, 299), P(832, 299), stroke: 5pt + rgb(0, 71, 49))
})
