// =====================================================================
// 图 8.2 —— 三段水槽的水面线与 EGL、HGL 示意
// 原图：figures/fig8.2.png（595×201）
// 红色点划线 EGL、绿色虚线 HGL 与蓝色自由液面重合；标注 HGL、EGL。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 595
#let H = 201
#let k = kit(W, H, wcm: 12.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#d62728")
#let green = rgb("#1a9c3a")

#let wtri(x, y) = {
  draw.line(P(x - 15, y - 4), P(x + 15, y - 4), P(x, y + 16), close: true,
    stroke: st(blue, 2.0pt))
  draw.line(P(x - 10, y + 24), P(x + 10, y + 24), stroke: st(blue, 2.0pt))
  draw.line(P(x - 10, y + 22), P(x - 20, y + 22), stroke: st(blue, 2.0pt))
  draw.line(P(x + 10, y + 22), P(x + 20, y + 22), stroke: st(blue, 2.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左水槽
  draw.line(P(0, 170), P(112, 170), stroke: st(ink, 2.4pt))
  draw.line(P(110, 55), P(110, 170), stroke: st(ink, 2.4pt))
  draw.line(P(-2, 55), P(-2, 170), stroke: st(ink, 2.4pt))
  // 中水槽
  draw.line(P(218, 170), P(370, 170), stroke: st(ink, 2.4pt))
  draw.line(P(220, 55), P(220, 170), stroke: st(ink, 2.4pt))
  draw.line(P(368, 55), P(368, 170), stroke: st(ink, 2.4pt))
  // 右水槽
  draw.line(P(480, 170), P(590, 170), stroke: st(ink, 2.4pt))
  draw.line(P(482, 55), P(482, 170), stroke: st(ink, 2.4pt))
  draw.line(P(588, 55), P(588, 170), stroke: st(ink, 2.4pt))

  // 液面（蓝）、HGL（绿虚线）、EGL（红点划线）
  draw.line(P(0, 42), P(595, 42), stroke: st(blue, 2.6pt))
  draw.line(P(0, 42), P(595, 42), stroke: st(green, 2.4pt, dash: (7pt, 5pt)))
  draw.line(P(0, 42), P(595, 42), stroke: st(red, 2.4pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
  // 水面符号
  wtri(48, 32)
  wtri(298, 32)
  wtri(562, 32)
  // 水槽壁附近的短斜线（截断标记）
  for (x0, y0) in ((110, 180), (220, 180), (368, 180), (482, 180), (588, 180)) {
    draw.line(P(x0 - 10, y0 + 8), P(x0 + 10, y0 - 8), stroke: st(ink, 2.4pt))
  }
  draw.line(P(0, 188), P(595, 188), stroke: st(ink, 1.0pt))

  // 文字标注
  txt(150, 95, [HGL], size: 22pt, fill: green)
  draw.line(P(118, 100), P(190, 100), stroke: st(green, 2.4pt, dash: (6pt, 4pt)))
  txt(405, 68, [EGL], size: 22pt, fill: red)
  draw.line(P(372, 72), P(455, 72), stroke: st(red, 2.4pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
})
