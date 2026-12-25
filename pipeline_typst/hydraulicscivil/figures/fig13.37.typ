// =====================================================================
// 图 13.37 —— 已知两端水深的明渠段能量图：Δe、Δz、Δx 与坡降 J
// 原图：figures/fig13.37.png（1134×586）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1134
#let H = 586
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)
#let dot-pat = (1.5pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平参考点线（顶部、底部）
  draw.line(P(122, 30), P(1005, 30), stroke: st(ink, 1.5pt, dash: dot-pat))
  draw.line(P(122, 462), P(1005, 462), stroke: st(ink, 1.5pt, dash: dot-pat))

  // 左右断面竖线
  draw.line(P(122, 34), P(122, 462), stroke: st(ink, 1.7pt))
  draw.line(P(1002, 14), P(1002, 462), stroke: st(ink, 1.7pt))

  // 渠底与填充
  draw.line(P(122, 290), P(1002, 420), stroke: st(ink, 1.8pt))
  for x in range(130, 995, step: 28) {
    let yb = 290 + (x - 122) * 130 / 880
    draw.line(P(x, yb), P(x + 16, yb + 42), stroke: st(ink, 1.2pt))
    draw.line(P(x + 10, yb + 42), P(x + 26, yb), stroke: st(ink, 1.1pt))
  }

  // EGL（红点划线）与自由液面（蓝）
  draw.line(P(122, 35), P(1002, 125), stroke: st(red, 1.6pt, dash: ddot))
  draw.line(P(122, 108), P(1002, 178), stroke: st(wblue, 2.0pt))
  // 水位符号
  draw.line(P(305, 92), P(330, 120), stroke: st(wblue, 1.4pt))
  draw.line(P(355, 92), P(330, 120), stroke: st(wblue, 1.4pt))
  draw.line(P(305, 92), P(355, 92), stroke: st(wblue, 1.4pt))
  draw.line(P(310, 128), P(350, 128), stroke: st(wblue, 1.4pt))
  draw.line(P(318, 135), P(342, 135), stroke: st(wblue, 1.4pt))

  // 坡降箭头
  arr((330, 58), (590, 86), col: red, t: 1.8pt, scale: 0.7)
  txt(560, 112, [$J_"E,m"$], size: 15pt, fill: red)
  arr((300, 138), (560, 160), col: wblue, t: 1.8pt, scale: 0.7)
  txt(560, 172, [$J_"WS"$], size: 15pt, fill: wblue)
  arr((400, 322), (600, 350), t: 1.8pt, scale: 0.7)
  txt(590, 342, [$J_B$], size: 15pt)

  // 标签
  txt(72, 74, [$v_1^2\/(2g)$], size: 15pt)
  txt(72, 190, [$y_1$], size: 15pt)
  txt(68, 385, [$Δ z$], size: 15pt)
  txt(1040, 70, [$Δ e$], size: 15pt)
  txt(1035, 160, [$v_r^2\/(2g)$], size: 15pt)
  txt(1040, 305, [$y_r$], size: 15pt)
  txt(520, 522, [$Δ x$], size: 15pt)

  // 右端竖向尺寸线
  draw.line(P(1002, 28), P(1002, 128), stroke: st(ink, 1.4pt))
  draw.line(P(992, 38), P(1012, 24), stroke: st(ink, 1.4pt))
  draw.line(P(992, 134), P(1012, 120), stroke: st(ink, 1.4pt))
  draw.line(P(1002, 172), P(1002, 200), stroke: st(ink, 1.4pt))
  draw.line(P(992, 182), P(1012, 168), stroke: st(ink, 1.4pt))
  draw.line(P(992, 206), P(1012, 192), stroke: st(ink, 1.4pt))

  // 底部长 Δx 尺寸线
  draw.line(P(120, 505), P(1005, 505), stroke: st(ink, 1.6pt))
  draw.line(P(120, 505), P(136, 492), stroke: st(ink, 1.6pt))
  draw.line(P(1005, 505), P(989, 492), stroke: st(ink, 1.6pt))
  draw.line(P(120, 505), P(132, 518), stroke: st(ink, 1.6pt))
  draw.line(P(1005, 505), P(993, 518), stroke: st(ink, 1.6pt))
})
