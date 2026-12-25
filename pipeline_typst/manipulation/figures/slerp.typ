// =====================================================================
// slerp —— 复平面单位圆上的 SLERP 解释（z = x + yi）
// 原图：pipeline_typst/manipulation/figures/slerp.png（405×398 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 405
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 398 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(405, 398), fill: white, stroke: none)

  // 坐标轴（带双向箭头）
  draw.line(P(0, 204), P(405, 204), stroke: 2.2pt)
  draw.line(P(405, 204), P(387, 196), stroke: 2.2pt)
  draw.line(P(405, 204), P(387, 212), stroke: 2.2pt)
  draw.line(P(0, 204), P(18, 196), stroke: 2.2pt)
  draw.line(P(0, 204), P(18, 212), stroke: 2.2pt)
  draw.line(P(195, 0), P(195, 398), stroke: 2.2pt)
  draw.line(P(195, 0), P(187, 18), stroke: 2.2pt)
  draw.line(P(195, 0), P(203, 18), stroke: 2.2pt)
  draw.line(P(195, 398), P(187, 380), stroke: 2.2pt)
  draw.line(P(195, 398), P(203, 380), stroke: 2.2pt)

  // 单位圆（红色）
  draw.circle(P(195, 204), radius: 138 * u * 1cm, stroke: (paint: rgb("#e00000"), thickness: 2.4pt))

  // z = x + yi 半径
  let (zx, zy) = (293, 106)
  draw.line(P(195, 204), P(zx, zy), stroke: (paint: rgb("#999999"), thickness: 2pt))
  // 投影虚线
  draw.line(P(195, zy), P(zx, zy), stroke: (paint: rgb("#999999"), thickness: 1.8pt, dash: "dotted"))
  draw.line(P(zx, zy), P(zx, 204), stroke: (paint: rgb("#999999"), thickness: 1.8pt, dash: "dotted"))

  // 角度 θ 小弧（半径 30）
  let arcpts = range(13).map(i => {
    let a = -36.9deg * i / 12
    P(195 + 32 * calc.cos(a), 204 + 32 * calc.sin(a))
  })
  draw.line(..arcpts, stroke: 1.4pt)

  // 文字标注
  draw.content(P(172, 13), text(size: 14pt)[Im], anchor: "center")
  draw.content(P(373, 213), text(size: 14pt)[Re], anchor: "center")
  draw.content(P(172, 126), text(size: 14pt)[y], anchor: "center")
  draw.content(P(272, 219), text(size: 14pt)[x], anchor: "center")
  draw.content(P(224, 188), text(size: 14pt)[θ], anchor: "center")
  draw.content(P(330, 95), text(size: 14pt)[z = x + yi], anchor: "center")
})
