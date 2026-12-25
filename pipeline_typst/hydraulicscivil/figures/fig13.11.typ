// =====================================================================
// 图 13.11 —— 阶梯溢洪道：上游水位、堰顶水头与下游水深关系
// 原图：figures/fig13.11.png（1002×513）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1002
#let H = 513
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)

// 斜线地基填充
#let hatch(x0, x1, ytop, ybot, dx: 24) = {
  for x in range(x0 - 10, x1, step: dx) {
    draw.line(P(x, ytop), P(x + 16, ybot), stroke: st(ink, 1.0pt))
  }
  for x in range(x0, x1, step: dx) {
    draw.line(P(x, ybot), P(x + 14, ytop), stroke: st(ink, 0.9pt))
  }
  draw.line(P(x0, ytop), P(x1, ytop), stroke: st(ink, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 总水头线（红色点划线）
  draw.line(P(0, 20), P(985, 20), stroke: st(red, 1.5pt, dash: ddot))

  // 上游河床
  hatch(20, 480, 370, 405)
  // 下游河床
  hatch(795, 995, 445, 480)

  // 堰体与阶梯
  draw.line(P(462, 150), P(462, 390), stroke: st(ink, 1.6pt))
  draw.catmull(P(462, 152), P(478, 150), P(495, 165), P(505, 190),
    stroke: st(ink, 1.6pt))
  // 阶梯轮廓：阶梯状下降
  let steps = 12
  let x = 505
  let y = 190
  for i in range(steps) {
    let nx = x + 28
    let ny = y + 21
    draw.line(P(x, y), P(nx, y), P(nx, ny), stroke: st(ink, 1.3pt))
    // 阶梯内部竖线
    draw.line(P(x + 14, y), P(x + 14, y + 10), stroke: st(ink, 1.0pt))
    draw.line(P(x + 14, y + 10), P(nx, y + 10), stroke: st(ink, 1.0pt))
    x = nx
    y = ny
  }
  draw.line(P(x, y), P(840, 445), stroke: st(ink, 1.5pt))

  // 自由液面（蓝色，自上游越堰跌落至下游）
  draw.catmull(
    P(20, 68), P(250, 68), P(380, 68), P(440, 78), P(475, 108),
    P(520, 150), P(600, 225), P(700, 325), P(790, 392), P(830, 400),
    stroke: st(wblue, 1.8pt),
  )
  draw.line(P(830, 400), P(995, 400), stroke: st(wblue, 1.8pt))

  // 水位符号
  draw.line(P(40, 55), P(60, 78), stroke: st(wblue, 1.4pt))
  draw.line(P(80, 55), P(60, 78), stroke: st(wblue, 1.4pt))
  draw.line(P(40, 55), P(80, 55), stroke: st(wblue, 1.4pt))
  draw.line(P(43, 84), P(77, 84), stroke: st(wblue, 1.4pt))
  draw.line(P(50, 90), P(70, 90), stroke: st(wblue, 1.4pt))

  // 尺寸线
  // 上游速度水头 v_U²/(2g)
  draw.line(P(230, 25), P(230, 365), stroke: st(ink, 1.6pt))
  draw.line(P(218, 42), P(242, 28), stroke: st(ink, 1.6pt))
  draw.line(P(218, 360), P(242, 346), stroke: st(ink, 1.6pt))
  txt(220, 45, [$v_U^2\/(2g)$], size: 15pt)
  txt(185, 215, [$y_U$], size: 15pt)
  // w 尺寸线
  draw.line(P(330, 25), P(330, 365), stroke: st(ink, 1.5pt))
  draw.line(P(318, 42), P(342, 28), stroke: st(ink, 1.5pt))
  draw.line(P(318, 360), P(342, 346), stroke: st(ink, 1.5pt))
  txt(300, 245, [$w$], size: 15pt)
  // 堰顶水头 h_WH
  draw.line(P(322, 25), P(322, 155), stroke: st(ink, 1.4pt))
  draw.line(P(310, 42), P(334, 28), stroke: st(ink, 1.4pt))
  draw.line(P(310, 150), P(334, 136), stroke: st(ink, 1.4pt))
  txt(285, 100, [$h_"WH"$], size: 15pt)
  // 3–4 h_WH 虚线
  draw.line(P(330, 195), P(465, 195), stroke: st(ink, 1.4pt, dash: (4pt, 3pt)))
  txt(390, 208, [$3–4 h_"WH"$], size: 15pt)

  // z 方向与速度剖面 u_t(z)
  arr((455, 160), (455, 115), t: 1.3pt, scale: 0.55)
  txt(448, 100, [$z$], size: 15pt)
  arr((505, 112), (545, 142), t: 1.4pt, scale: 0.6)
  txt(565, 145, [$u_t (z)$], size: 15pt)

  // 跌落 Δz 与下游水深 y_D
  draw.line(P(600, 375), P(600, 445), stroke: st(ink, 1.4pt))
  draw.line(P(590, 385), P(610, 377), stroke: st(ink, 1.4pt))
  draw.line(P(590, 443), P(610, 435), stroke: st(ink, 1.4pt))
  txt(560, 410, [$Δ z$], size: 15pt)
  draw.line(P(950, 392), P(950, 445), stroke: st(ink, 1.4pt))
  draw.line(P(940, 402), P(960, 394), stroke: st(ink, 1.4pt))
  draw.line(P(940, 443), P(960, 435), stroke: st(ink, 1.4pt))
  txt(930, 425, [$y_D$], size: 15pt)
})
