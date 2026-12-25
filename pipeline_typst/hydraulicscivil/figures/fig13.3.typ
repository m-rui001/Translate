// =====================================================================
// 图 13.3 —— 明渠均匀流：自由液面、底坡与速度水头基准
// 原图：figures/fig13.3.png（408×419）
// 红色点划线为总水头线（测压管水头 + 速度水头），蓝色为自由液面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 408
#let H = 419
#let k = kit(W, H, wcm: 9.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 总水头线（红色点划线，水平）
  draw.line(P(8, 32), P(400, 32), stroke: st(red, 1.6pt, dash: ddot))
  // 自由液面（蓝色）
  draw.line(P(20, 79), P(385, 79), stroke: st(wblue, 1.8pt))
  // 水位符号
  draw.line(P(290, 68), P(310, 88), stroke: st(wblue, 1.4pt))
  draw.line(P(330, 68), P(310, 88), stroke: st(wblue, 1.4pt))
  draw.line(P(290, 68), P(330, 68), stroke: st(wblue, 1.4pt))
  draw.line(P(293, 96), P(327, 96), stroke: st(wblue, 1.4pt))
  draw.line(P(300, 102), P(320, 102), stroke: st(wblue, 1.4pt))

  // 竖向水头线（含两端斜刻度）
  draw.line(P(160, 22), P(160, 345), stroke: st(ink, 2.6pt))
  draw.line(P(148, 40), P(172, 24), stroke: st(ink, 2.6pt))
  draw.line(P(148, 88), P(172, 72), stroke: st(ink, 2.4pt))
  draw.line(P(148, 355), P(172, 339), stroke: st(ink, 2.6pt))
  txt(140, 215, [$y$], size: 18pt)
  txt(100, 55, [$v^2\/(2g)$], size: 17pt)

  // 渠底与斜线填充
  draw.line(P(18, 345), P(402, 345), stroke: st(ink, 1.6pt))
  let ground = ((25, 350), (30, 362), (25, 374), (38, 386), (33, 400), (44, 412),
    (58, 400), (53, 386), (66, 374), (61, 362), (72, 350))
  for i in range(0, 13) {
    let dx = i * 29
    let base = 350
    draw.line(P(28 + dx, 350), P(30 + dx, 375), P(24 + dx, 395), P(34 + dx, 415),
      stroke: st(ink, 1.3pt))
    draw.line(P(45 + dx, 350), P(48 + dx, 380), P(42 + dx, 400), P(52 + dx, 415),
      stroke: st(ink, 1.3pt))
  }
  draw.line(P(18, 345), P(402, 345), stroke: st(ink, 1.6pt))
})
