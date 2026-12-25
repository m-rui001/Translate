// =====================================================================
// 图 13.19 —— 缓坡明渠均匀流：水深 y 与正常水深 y_n、重力加速度分解
// 原图：figures/fig13.19.png（543×422）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 543
#let H = 422
#let k = kit(W, H, wcm: 10.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 斜自由液面（蓝）
  draw.line(P(40, 40), P(440, 98), stroke: st(wblue, 1.8pt))
  // 水位符号
  draw.line(P(112, 22), P(138, 44), stroke: st(wblue, 1.4pt))
  draw.line(P(144, 22), P(138, 44), stroke: st(wblue, 1.4pt))
  draw.line(P(108, 42), P(150, 42), stroke: st(wblue, 1.4pt))
  draw.line(P(118, 48), P(140, 48), stroke: st(wblue, 1.2pt))
  draw.line(P(124, 54), P(134, 54), stroke: st(wblue, 1.2pt))

  // 斜渠底与斜线填充
  draw.line(P(48, 258), P(402, 315), stroke: st(ink, 1.8pt))
  for x in range(55, 400, step: 28) {
    let yb = 258 + (x - 48) * 57 / 354
    draw.line(P(x, yb), P(x + 12, yb + 42), stroke: st(ink, 1.2pt))
    draw.line(P(x + 10, yb + 18), P(x + 32, yb + 10), stroke: st(ink, 1.2pt))
  }

  // 水深 y 与正常水深 y_n 尺寸线
  draw.line(P(55, 40), P(55, 256), stroke: st(ink, 1.6pt))
  draw.line(P(44, 52), P(66, 40), stroke: st(ink, 1.6pt))
  draw.line(P(44, 256), P(66, 244), stroke: st(ink, 1.6pt))
  txt(28, 132, [$y$], size: 16pt)
  draw.line(P(78, 34), P(48, 258), stroke: st(ink, 1.5pt))
  draw.line(P(68, 50), P(88, 34), stroke: st(ink, 1.5pt))
  draw.line(P(40, 252), P(60, 266), stroke: st(ink, 1.5pt))
  txt(95, 140, [$y_n$], size: 16pt)

  // 重力 g 与分量 a_n、a_S
  arr((278, 160), (278, 270), t: 1.6pt, scale: 0.7)
  txt(258, 232, [$g$], size: 17pt)
  arr((280, 195), (294, 245), t: 1.4pt, scale: 0.6)
  txt(315, 225, [$a_n$], size: 16pt)
  arr((280, 180), (300, 132), t: 1.4pt, scale: 0.6)
  txt(295, 115, [$a_S$], size: 16pt)

  // 底坡 S 与坡角 α
  arr((440, 318), (500, 328), t: 1.8pt, scale: 0.7)
  txt(515, 330, [$S$], size: 17pt)
  draw.line(P(118, 392), P(300, 392), stroke: st(ink, 1.5pt))
  draw.line(P(118, 360), P(300, 378), stroke: st(ink, 1.5pt))
  txt(148, 378, [$α$], size: 16pt)
})
