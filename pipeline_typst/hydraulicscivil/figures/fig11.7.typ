// =====================================================================
// 图 11.7 —— 管流算例（图 11.6）的能量图：EGL 与 HGL 及 ①–⑦ 要点
// 原图：figures/fig11.7.png（953×546，图内容位于上半部）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 953
#let H = 546
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#20a020")
#let dot-pat = (1pt, 3pt)
#let dash-pat = (6pt, 4pt)

#let circ(cx, cy, n) = {
  draw.circle(P(cx, cy), radius: 14 * u, stroke: st(ink, 1.2pt), fill: white)
  txt(cx, cy, str(n), size: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 容器与管道
  draw.line(P(0, 75), P(150, 75), stroke: st(ink, 1.4pt))
  draw.line(P(228, 75), P(228, 245), stroke: st(ink, 1.4pt))
  draw.line(P(0, 245), P(228, 245), stroke: st(ink, 1.4pt))
  draw.line(P(228, 245), P(755, 245), stroke: st(ink, 1.4pt))
  draw.line(P(228, 280), P(755, 280), stroke: st(ink, 1.4pt))
  draw.line(P(755, 237), P(755, 272), stroke: st(ink, 1.4pt))
  draw.line(P(228, 245), P(228, 280), stroke: st(ink, 1.4pt))

  // 自由液面（蓝）与水位符号
  draw.line(P(0, 75), P(150, 75), stroke: st(wblue, 1.5pt))
  draw.line(P(15, 55), P(32, 75), stroke: st(wblue, 1.3pt))
  draw.line(P(15, 95), P(32, 75), stroke: st(wblue, 1.3pt))
  draw.line(P(49, 55), P(32, 75), stroke: st(wblue, 1.3pt))
  draw.line(P(49, 95), P(32, 75), stroke: st(wblue, 1.3pt))
  draw.line(P(12, 95), P(52, 95), stroke: st(wblue, 1.3pt))
  draw.line(P(18, 102), P(46, 102), stroke: st(wblue, 1.3pt))

  // 水深 h 标注
  draw.line(P(145, 75), P(145, 245), stroke: st(ink, 1.1pt))
  draw.line(P(145, 75), P(135, 87), stroke: st(ink, 1.1pt))
  draw.line(P(145, 75), P(155, 87), stroke: st(ink, 1.1pt))
  draw.line(P(145, 245), P(135, 233), stroke: st(ink, 1.1pt))
  draw.line(P(145, 245), P(155, 233), stroke: st(ink, 1.1pt))
  txt(122, 155, [$h$], size: 12pt)

  // 管长 L 标注
  draw.line(P(228, 312), P(755, 312), stroke: st(ink, 1.1pt))
  draw.line(P(228, 312), P(240, 302), stroke: st(ink, 1.1pt))
  draw.line(P(228, 312), P(240, 322), stroke: st(ink, 1.1pt))
  draw.line(P(755, 312), P(743, 302), stroke: st(ink, 1.1pt))
  draw.line(P(755, 312), P(743, 322), stroke: st(ink, 1.1pt))
  txt(478, 300, [$L$], size: 12pt)

  // 入口处竖向点线
  draw.line(P(228, 75), P(228, 300), stroke: st(ink, 1.0pt, dash: dot-pat))
  // 管末端竖向参考线
  draw.line(P(755, 118), P(755, 280), stroke: st(ink, 1.0pt, dash: dot-pat))

  // 能量线 EGL（红色点划线）与 HGL（绿色虚线）
  draw.line(P(150, 75), P(755, 205), stroke: st(red, 1.5pt, dash: (7pt, 3pt, 1pt, 3pt)))
  draw.line(P(150, 75), P(228, 75), stroke: st(red, 1.5pt, dash: (7pt, 3pt, 1pt, 3pt)))
  draw.line(P(228, 75), P(228, 118), stroke: st(red, 1.5pt))
  draw.line(P(228, 75), P(228, 245), stroke: st(green, 1.5pt, dash: (7pt, 3pt)))
  draw.line(P(150, 75), P(228, 75), stroke: st(green, 1.5pt, dash: (7pt, 3pt)))
  draw.line(P(228, 245), P(755, 245), stroke: st(green, 1.5pt, dash: (7pt, 3pt)))
  // 水平参考点线（Δe 上限）
  draw.line(P(228, 118), P(755, 118), stroke: st(ink, 1.0pt, dash: dot-pat))
  // 右端 Δe 竖向尺寸线
  draw.line(P(755, 118), P(755, 205), stroke: st(ink, 1.1pt))
  draw.line(P(755, 118), P(765, 128), stroke: st(ink, 1.1pt))
  draw.line(P(755, 205), P(765, 195), stroke: st(ink, 1.1pt))

  // 标注
  txt(205, 42, [EGL], size: 14pt, fill: red)
  txt(205, 75, [HGL], size: 14pt, fill: green)
  txt(780, 150, [Δe], size: 12pt)
  txt(770, 205, [$v^2\/(2g)$], size: 12pt, fill: red)
  txt(780, 255, [$p = 0$], size: 12pt, fill: green)

  // 圆圈序号
  circ(45, 55, 1)
  circ(830, 150, 7)
  circ(880, 205, 3)
  circ(830, 255, 2)
  circ(475, 135, 4)
  circ(385, 195, 5)
  circ(200, 140, 6)
})
