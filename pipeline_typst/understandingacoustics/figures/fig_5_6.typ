// =====================================================================
// 图 5.6 —— 杆（梁）的四类典型边界条件及其数学表达
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_6.png（837×316 px）
// 四个子图：(a) 简支（铰支+滚动） (b) 固支 (c) 自由-自由 (d) 滑动支座
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 837
#let Hp = 316
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")

// 斜线剖面（地面/墙体），返回带剖面线的矩形
#let hatch(x0, y0, x1, y1, step: 13) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.6pt)
  let h = y1 - y0
  let xb = x0 - h + step
  while xb < x1 {
    let xa = calc.max(xb, x0)
    let xc = calc.min(xb + h, x1)
    draw.line(P(xa, y1 - (xa - xb)), P(xc, y1 - (xc - xb)), stroke: 0.5pt)
    xb += step
  }
}

// 顶部页眉（章节标题 + 横线）
#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)
  draw.content(P(832, 14), text(size: 10pt, weight: "bold")[5  杆的振型], anchor: "east")
  draw.line(P(0, 34), P(837, 34), stroke: 0.7pt)

  // ---------- (a) 一端铰支、一端滚动（简支） ----------
  hatch(28, 150, 195, 192)
  // 铰支三角形
  draw.line(P(48, 150), P(100, 150), stroke: 0.7pt)
  draw.line(P(48, 150), P(90, 116), stroke: 0.7pt)
  draw.line(P(100, 150), P(90, 116), stroke: 0.7pt)
  draw.circle(P(90, 121), radius: 4.5 * u, stroke: 0.7pt, fill: white)
  // 梁（细长矩形，用两条平行弧线表示厚度）
  draw.line(P(90, 114), P(140, 88), P(185, 79), P(232, 76), stroke: 0.9pt)
  draw.line(P(90, 123), P(140, 97), P(185, 88), P(232, 85), stroke: 0.9pt)
  draw.line(P(232, 76), P(232, 85), stroke: 0.9pt)
  draw.content(P(58, 216), text(size: 9pt)[(a)])
  draw.content(P(150, 282), text(size: 8.5pt)[$y = 0, quad frac(partial^2 y, partial x^2) = 0$], anchor: "center")

  // ---------- (b) 固支端 ----------
  hatch(240, 30, 292, 178)
  draw.line(P(292, 104), P(350, 104), P(380, 113), P(408, 120), stroke: 0.9pt)
  draw.line(P(292, 113), P(350, 113), P(380, 122), P(408, 129), stroke: 0.9pt)
  draw.line(P(408, 120), P(408, 129), stroke: 0.9pt)
  draw.content(P(250, 216), text(size: 9pt)[(b)])
  draw.content(P(380, 282), text(size: 8.5pt)[$y = 0, quad frac(partial y, partial x) = 0$], anchor: "center")

  // ---------- (c) 自由-自由（整体刚体转动示意） ----------
  draw.line(
    P(462, 58), P(600, 86), P(592, 113), P(454, 83),
    stroke: 0.9pt, close: true, fill: white,
  )
  draw.content(P(430, 216), text(size: 9pt)[(c)])
  draw.content(P(568, 282), text(size: 7.4pt)[$frac(partial^2 y, partial x^2) = 0, quad frac(partial^3 y, partial x^3) = 0$], anchor: "center")

  // ---------- (d) 滑动支座（竖向位移约束、转角自由） ----------
  hatch(655, 30, 705, 178)
  // 滚轮
  draw.circle(P(712, 108), radius: 4.5 * u, stroke: 0.7pt, fill: white)
  draw.circle(P(712, 130), radius: 4.5 * u, stroke: 0.7pt, fill: white)
  // 滑块
  draw.rect(P(722, 90), P(744, 144), stroke: 0.7pt, fill: white)
  // 波浪形梁（两条平行弯曲曲线 + 端部封口）
  draw.line(P(744, 112), P(766, 112), P(778, 126), P(790, 142), P(804, 150), P(820, 159), P(830, 166), P(837, 170), stroke: 0.9pt)
  draw.line(P(744, 122), P(766, 122), P(778, 136), P(790, 152), P(804, 160), P(820, 169), P(830, 176), P(837, 180), stroke: 0.9pt)
  draw.line(P(744, 112), P(744, 122), stroke: 0.9pt)
  draw.line(P(837, 170), P(837, 180), stroke: 0.9pt)
  draw.content(P(670, 216), text(size: 9pt)[(d)])
  draw.content(P(735, 282), text(size: 8.5pt)[$frac(partial y, partial x) = 0, quad frac(partial^3 y, partial x^3) = 0$], anchor: "center")
})
