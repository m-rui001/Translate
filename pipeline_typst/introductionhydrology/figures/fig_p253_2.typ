// =====================================================================
// 图 p253_2 —— 直角三角形：直角边 a、b，斜边 c，底角 α
// 原图：figures/fig_p253_2.png（239 × 140 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let H = 140 / 239 * W
#let u = W / 239
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(239, 140), fill: white, stroke: none)

  let A = (28, 10)   // 上顶点
  let B = (28, 122)  // 直角顶点
  let C = (224, 122) // 右下顶点

  // 三边
  draw.line(P(..A), P(..B), stroke: 0.9pt)
  draw.line(P(..B), P(..C), stroke: 0.9pt)
  draw.line(P(..A), P(..C), stroke: 0.9pt)

  // 直角符号
  draw.line(P(28, 110), P(40, 110), stroke: 0.7pt)
  draw.line(P(40, 110), P(40, 122), stroke: 0.7pt)

  // 底角 α 的圆弧（圆心 C，从 CA 方向到 CB 方向）
  draw.arc(P(..C), start: 165deg, stop: 180deg, radius: 38 * u, stroke: 0.7pt)

  // 文字标签
  draw.content(P(12, 66), text(size: 9pt, style: "italic")[a], anchor: "center")
  draw.content(P(126, 136), text(size: 9pt, style: "italic")[b], anchor: "center")
  draw.content(P(128, 55), text(size: 9pt, style: "italic")[c], anchor: "center")
  draw.content(P(186, 110), text(size: 9pt)[α], anchor: "center")
})
