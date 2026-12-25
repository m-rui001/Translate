// =====================================================================
// 图 15.4  分层贝叶斯模型板图（Plate notation）：J / I / T 三层，
// 对数正态节点 logN 与正态节点 N、函数 f、变量 t 与观测 y
// 原图：fig_15_4.png（934×716 px）。圆圈为变量/参数，黑方块为分布，
// 圆角矩形为 plate（右下角标 J、I、T），菱形为确定性函数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let u = W / 934
#let H = 716
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(934, 716), fill: white, stroke: none)
  let circ(cx, cy, r, t, fill: white, fs: 13pt) = {
    draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: 1.1pt + black)
    draw.content(P(cx, cy), text(size: fs, style: "italic", t), anchor: "center")
  }
  let sq(cx, cy, t) = {
    draw.rect(P(cx - 8, cy - 8), P(cx + 8, cy + 8), fill: black, stroke: black)
    draw.content(P(cx + 14, cy), text(size: 12pt, style: "italic", t), anchor: "west")
  }
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.45))
  // Plate 外框
  draw.rect(P(98, 92), P(926, 706), fill: none, stroke: 1.2pt + black, radius: 7pt)
  draw.content(P(906, 690), text(size: 15pt, style: "italic")[$J$], anchor: "center")
  draw.rect(P(166, 238), P(858, 656), fill: none, stroke: 1.2pt + black, radius: 7pt)
  draw.content(P(838, 640), text(size: 15pt, style: "italic")[$I$], anchor: "center")
  draw.rect(P(472, 352), P(782, 590), fill: none, stroke: 1.2pt + black, radius: 7pt)
  draw.content(P(764, 576), text(size: 15pt, style: "italic")[$T$], anchor: "center")
  // 顶部（J 外层）被裁切的树的一部分
  for (x, y) in ((60, 4), (152, 4), (340, 4), (430, 4), (650, 4), (742, 4)) {
    draw.circle(P(x, y), radius: 24 * u, fill: white, stroke: 1pt + black)
  }
  sq(146, 38, [$log N$])
  sq(442, 38, [$N$])
  sq(740, 38, [$N$])
  // 三个 J 层参数对
  circ(134, 132, 34, [$mu_(Lambda j)$])
  circ(272, 132, 38, [$tau^2_(Lambda j)$])
  sq(212, 186, [$log N$])
  circ(430, 132, 34, [$mu_(k j)$])
  circ(552, 132, 38, [$tau^2_(k j)$])
  sq(488, 186, [$N$])
  circ(730, 132, 34, [$mu_(T j)$])
  circ(864, 132, 38, [$tau^2_(T j)$])
  sq(812, 186, [$N$])
  // J → 参数对
  for (x, tx) in ((134, 134), (272, 272)) {
    draw.line(P(146, 46), P(x, 94), stroke: 1pt + black)
  }
  arr(146, 46, 146, 96)
  for (x, sqx) in ((134, 212), (272, 212)) {
    draw.line(P(sqx, 186), P(x, 166), stroke: 1pt + black)
  }
  arr(146, 46, 428, 94)
  for (x) in (430, 552) { draw.line(P(442, 46), P(x, 94), stroke: 1pt + black) }
  for (x) in (430, 552) { draw.line(P(488, 186), P(x, 166), stroke: 1pt + black) }
  arr(442, 46, 728, 94)
  for (x) in (730, 864) { draw.line(P(740, 46), P(x, 94), stroke: 1pt + black) }
  for (x) in (730, 864) { draw.line(P(812, 186), P(x, 166), stroke: 1pt + black) }
  // I 层节点
  circ(206, 278, 34, [$mu_(Lambda i)$])
  circ(500, 278, 34, [$mu_(k i)$])
  circ(806, 278, 34, [$mu_(T i)$])
  arr(212, 194, 206, 242)
  arr(488, 194, 500, 242)
  arr(812, 194, 806, 242)
  // T 层
  // f 菱形
  draw.line(P(494, 412), P(526, 386), P(558, 412), P(526, 438), close: true, fill: white, stroke: 1.1pt + black)
  draw.content(P(526, 412), text(size: 14pt, style: "italic")[$f$], anchor: "center")
  // t 菱形
  draw.line(P(724, 412), P(754, 386), P(784, 412), P(754, 438), close: true, fill: white, stroke: 1.1pt + black)
  draw.content(P(754, 412), text(size: 14pt, style: "italic")[$t$], anchor: "center")
  // 汇入 f 的箭头
  arr(226, 304, 500, 396)
  arr(500, 314, 508, 384)
  arr(786, 304, 552, 398)
  arr(722, 412, 562, 412)
  // logN 与 y
  sq(508, 468, [$log N$])
  draw.line(P(526, 438), P(526, 460), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.45))
  circ(508, 540, 28, [$y$], fill: rgb("#c8c8c8"))
  draw.line(P(508, 476), P(508, 512), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.45))
  // σ²
  circ(32, 512, 32, [$sigma^2$])
  draw.line(P(64, 512), P(498, 512), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.45))
})
