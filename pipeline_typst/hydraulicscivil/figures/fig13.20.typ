// =====================================================================
// 图 13.20 —— 渐变流控制体（厚度 ds）的动量方程与静压分布
// 原图：figures/fig13.20.png（1047×515）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1047
#let H = 515
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let dash-pat = (4pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 自由液面（蓝色）：上游高、沿程略降
  draw.line(P(45, 105), P(205, 35), stroke: st(wblue, 1.8pt))
  draw.line(P(205, 35), P(700, 110), stroke: st(wblue, 1.8pt))
  draw.line(P(700, 110), P(940, 165), stroke: st(wblue, 1.8pt))
  // 水位符号
  draw.line(P(235, 22), P(255, 42), stroke: st(wblue, 1.3pt))
  draw.line(P(275, 22), P(255, 42), stroke: st(wblue, 1.3pt))
  draw.line(P(235, 22), P(275, 22), stroke: st(wblue, 1.3pt))
  draw.line(P(239, 48), P(271, 48), stroke: st(wblue, 1.3pt))
  draw.line(P(245, 54), P(265, 54), stroke: st(wblue, 1.3pt))

  // 斜渠底与填充
  draw.line(P(205, 265), P(810, 365), stroke: st(ink, 1.8pt))
  for x in range(210, 800, step: 30) {
    let yb = 265 + (x - 205) * 100 / 605
    draw.line(P(x, yb), P(x + 12, yb + 38), stroke: st(ink, 1.1pt))
    draw.line(P(x + 20, yb + 4), P(x + 44, yb - 2), stroke: st(ink, 1.1pt))
  }

  // 左、右过流断面（竖直虚线）
  draw.line(P(205, 35), P(205, 265), stroke: st(ink, 1.6pt, dash: dash-pat))
  draw.line(P(800, 145), P(800, 360), stroke: st(ink, 1.6pt, dash: dash-pat))

  // 上游静压分布（蓝色三角 + 水平箭头）
  draw.line(P(50, 180), P(205, 265), stroke: st(wblue, 1.6pt))
  draw.line(P(205, 35), P(205, 265), stroke: st(wblue, 1.6pt))
  for i in range(4) {
    let yy = 90 + i * 40
    arr((70 + i * 28, yy), (202, yy + 12), col: wblue, t: 1.2pt, scale: 0.55)
  }
  txt(55, 205, [$integral ρ g y b_l (y) d y$], size: 13pt, fill: wblue)

  // 下游静压分布（蓝色三角 + 水平箭头）
  draw.line(P(945, 190), P(800, 360), stroke: st(wblue, 1.6pt))
  draw.line(P(800, 145), P(800, 360), stroke: st(wblue, 1.6pt))
  for i in range(4) {
    let yy = 190 + i * 40
    arr((930 - i * 16, yy), (802, yy - 8), col: wblue, t: 1.2pt, scale: 0.55)
  }
  txt(770, 385, [$integral ρ g y_r b_r (y) d y$], size: 13pt, fill: wblue)

  // 断面动量通量
  arr((30, 112), (105, 128), t: 1.4pt, scale: 0.65)
  txt(35, 100, [$ρ Q v_l$], size: 14pt)
  arr((1000, 255), (920, 265), t: 1.4pt, scale: 0.65)
  txt(935, 240, [$ρ Q v_r$], size: 14pt)

  // 断面水深 y_l、y_r
  draw.line(P(218, 35), P(218, 265), stroke: st(ink, 1.4pt))
  draw.line(P(206, 47), P(230, 35), stroke: st(ink, 1.4pt))
  draw.line(P(206, 265), P(230, 253), stroke: st(ink, 1.4pt))
  txt(240, 150, [$y_l$], size: 14pt)
  draw.line(P(812, 145), P(812, 360), stroke: st(ink, 1.4pt))
  draw.line(P(800, 157), P(824, 145), stroke: st(ink, 1.4pt))
  draw.line(P(800, 360), P(824, 348), stroke: st(ink, 1.4pt))
  txt(785, 255, [$y_r$], size: 14pt)

  // 重力分量 F_G sin α 与 F_G
  arr((465, 125), (465, 172), t: 1.4pt, scale: 0.55)
  txt(450, 105, [$F_G sin α$], size: 14pt)
  arr((465, 150), (465, 270), t: 1.6pt, scale: 0.65)
  txt(440, 210, [$F_G$], size: 14pt)
  // 摩擦力 F_F（逆流向）
  arr((540, 285), (470, 272), t: 1.5pt, scale: 0.65)
  txt(550, 272, [$F_F$], size: 14pt)

  // 底坡角与 ds 长度
  draw.line(P(400, 385), P(630, 385), stroke: st(ink, 1.4pt))
  draw.line(P(400, 355), P(630, 380), stroke: st(ink, 1.4pt))
  txt(445, 372, [$α$], size: 14pt)
  draw.line(P(200, 365), P(800, 465), stroke: st(ink, 1.5pt))
  draw.line(P(200, 365), P(210, 380), stroke: st(ink, 1.5pt))
  draw.line(P(800, 465), P(810, 480), stroke: st(ink, 1.5pt))
  txt(495, 445, [$d s$], size: 15pt)

  // 底坡 S
  arr((890, 352), (1015, 382), t: 1.8pt, scale: 0.7)
  txt(1020, 385, [$S$], size: 17pt)
})
