// =====================================================================
// 图 13.30 —— 矩形断面水跃：动量方程、静压分布与能量损失 Δe
// 原图：figures/fig13.30.png（1075×520）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1075
#let H = 520
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)
#let dash-pat = (6pt, 4pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 渠底与填充
  draw.line(P(20, 455), P(1060, 455), stroke: st(ink, 1.8pt))
  for x in range(30, 1050, step: 26) {
    draw.line(P(x, 455), P(x + 16, 495), stroke: st(ink, 1.2pt))
    draw.line(P(x + 8, 495), P(x + 24, 455), stroke: st(ink, 1.1pt))
  }

  // 上游自由液面与压力三角形
  draw.line(P(25, 340), P(260, 340), stroke: st(wblue, 1.8pt))
  draw.line(P(260, 340), P(260, 455), stroke: st(wblue, 1.8pt))
  draw.line(P(175, 455), P(260, 340), stroke: st(wblue, 1.6pt))
  for yy in (375, 405, 435) {
    arr((195, yy), (258, yy), col: wblue, t: 1.2pt, scale: 0.55)
  }
  txt(30, 420, [$integral ρ g y b_l (y) d y$], size: 15pt, fill: wblue, anchor: "west")
  // 上游动量
  arr((30, 382), (170, 382), t: 1.6pt, scale: 0.7)
  txt(80, 365, [$ρ Q v_l$], size: 15pt)
  // 水位符号
  draw.line(P(65, 322), P(85, 345), stroke: st(wblue, 1.4pt))
  draw.line(P(105, 322), P(85, 345), stroke: st(wblue, 1.4pt))
  draw.line(P(65, 322), P(105, 322), stroke: st(wblue, 1.4pt))
  draw.line(P(69, 352), P(101, 352), stroke: st(wblue, 1.4pt))
  draw.line(P(75, 358), P(95, 358), stroke: st(wblue, 1.4pt))

  // 水跃表面与滚波
  draw.catmull(P(260, 340), P(320, 305), P(400, 270), P(500, 258),
    P(600, 255), P(700, 258), stroke: st(wblue, 1.8pt))
  draw.line(P(700, 258), P(900, 258), stroke: st(wblue, 1.8pt))
  // 三组卷波
  draw.catmull(P(315, 330), P(360, 285), P(420, 280), P(440, 300),
    stroke: st(wblue, 1.4pt))
  draw.catmull(P(380, 335), P(430, 295), P(480, 290), P(490, 315),
    stroke: st(wblue, 1.4pt))
  draw.catmull(P(470, 330), P(520, 280), P(580, 275), P(600, 290),
    stroke: st(wblue, 1.4pt))
  // 下游水位符号
  draw.line(P(815, 238), P(835, 261), stroke: st(wblue, 1.4pt))
  draw.line(P(855, 238), P(835, 261), stroke: st(wblue, 1.4pt))
  draw.line(P(815, 238), P(855, 238), stroke: st(wblue, 1.4pt))
  draw.line(P(819, 268), P(851, 268), stroke: st(wblue, 1.4pt))
  draw.line(P(825, 274), P(845, 274), stroke: st(wblue, 1.4pt))

  // 下游压力三角形（指向左）
  draw.line(P(700, 258), P(700, 455), stroke: st(wblue, 1.8pt))
  draw.line(P(780, 455), P(700, 258), stroke: st(wblue, 1.6pt))
  for yy in (300, 345, 390, 430) {
    arr((775 - (455 - yy) * 0.4, yy), (702, yy), col: wblue, t: 1.2pt, scale: 0.55)
  }
  txt(800, 420, [$integral ρ g y b_r (y) d y$], size: 15pt, fill: wblue, anchor: "west")
  // 下游动量（向左）
  arr((980, 320), (870, 320), t: 1.6pt, scale: 0.7)
  txt(900, 305, [$ρ Q v_r$], size: 15pt)

  // 水深 y_l、y_r 尺寸线
  draw.line(P(290, 340), P(290, 455), stroke: st(ink, 1.5pt))
  draw.line(P(278, 352), P(302, 336), stroke: st(ink, 1.5pt))
  draw.line(P(278, 462), P(302, 446), stroke: st(ink, 1.5pt))
  txt(310, 405, [$y_l$], size: 15pt)
  draw.line(P(645, 258), P(645, 455), stroke: st(ink, 1.5pt))
  draw.line(P(633, 270), P(657, 254), stroke: st(ink, 1.5pt))
  draw.line(P(633, 462), P(657, 446), stroke: st(ink, 1.5pt))
  txt(620, 365, [$y_r$], size: 15pt)

  // 底床摩阻 F_F = 0
  arr((570, 435), (440, 435), t: 1.5pt, scale: 0.7)
  txt(480, 418, [$F_F = 0$], size: 15pt)

  // 能量线与 Δe
  draw.line(P(10, 20), P(285, 20), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(285, 20), P(700, 165), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(700, 165), P(900, 165), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(315, 20), P(315, 390), stroke: st(ink, 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(700, 20), P(700, 400), stroke: st(ink, 1.4pt, dash: (7pt, 5pt)))
  txt(490, 75, [$Δ e$], size: 17pt, fill: red)
})
