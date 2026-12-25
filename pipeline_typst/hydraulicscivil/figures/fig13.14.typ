// =====================================================================
// 图 13.14 —— 宽顶堰（临界水深）上游水头 h_WH 与下游水深 h_D
// 原图：figures/fig13.14.png（435×341）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 435
#let H = 341
#let k = kit(W, H, wcm: 9.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 蓝色自由液面：上游高、经堰顶波状降低
  draw.catmull(
    P(10, 52), P(80, 52), P(105, 58), P(125, 70), P(150, 82), P(175, 76),
    P(200, 66), P(225, 72), P(255, 82), P(285, 76), P(315, 72), P(345, 82),
    P(370, 90), P(400, 92), P(425, 92),
    stroke: st(wblue, 2.0pt),
  )
  // 水位符号
  draw.line(P(50, 38), P(68, 56), stroke: st(wblue, 1.4pt))
  draw.line(P(86, 38), P(68, 56), stroke: st(wblue, 1.4pt))
  draw.line(P(50, 38), P(86, 38), stroke: st(wblue, 1.4pt))
  draw.line(P(53, 62), P(83, 62), stroke: st(wblue, 1.4pt))
  draw.line(P(60, 68), P(76, 68), stroke: st(wblue, 1.4pt))

  // 黑色点线（临界水深基准）
  draw.line(P(5, 128), P(430, 128), stroke: st(ink, 1.6pt, dash: (2pt, 4pt)))

  // 灰色堰体（圆顶—斜坡）
  let body = (
    (100, 302), (100, 190), (104, 155), (112, 135), (126, 126), (145, 128),
    (170, 142), (210, 168), (260, 205), (310, 245), (355, 282), (372, 302),
  )
  draw.catmull(..body.map(p => P(p.at(0), p.at(1))), fill: rgb("#d8d8d8"),
    stroke: st(ink, 1.6pt), close: true)
  draw.line(P(100, 302), P(372, 302), stroke: st(ink, 1.8pt))

  // 上游水头 h_WH
  draw.line(P(38, 52), P(38, 128), stroke: st(ink, 1.5pt))
  draw.line(P(28, 62), P(48, 44), stroke: st(ink, 1.5pt))
  draw.line(P(28, 136), P(48, 118), stroke: st(ink, 1.5pt))
  txt(65, 88, [$h_"WH"$], size: 15pt)

  // 下游水深 h_D
  draw.line(P(385, 92), P(385, 128), stroke: st(ink, 1.5pt))
  draw.line(P(375, 100), P(395, 86), stroke: st(ink, 1.5pt))
  draw.line(P(375, 136), P(395, 122), stroke: st(ink, 1.5pt))
  txt(405, 110, [$h_D$], size: 15pt)
})
