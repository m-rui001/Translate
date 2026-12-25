// =====================================================================
// 图 13.15 —— 溢洪道能量图：EGL（红点划线）、HGL（绿虚线）与 Δh、Δz
// 原图：figures/fig13.15.png（1002×523）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1002
#let H = 523
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#20a020")
#let ddot = (8pt, 3pt, 1pt, 3pt)
#let dash-pat = (7pt, 4pt)
#let dot-pat = (1pt, 3pt)

#let hatch(x0, x1, ytop, ybot) = {
  for x in range(x0 - 10, x1, step: 24) {
    draw.line(P(x, ytop), P(x + 16, ybot), stroke: st(ink, 1.0pt))
    draw.line(P(x + 8, ybot), P(x + 24, ytop), stroke: st(ink, 0.9pt))
  }
  draw.line(P(x0, ytop), P(x1, ytop), stroke: st(ink, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上游河床与下游河床
  hatch(20, 385, 372, 405)
  hatch(690, 995, 448, 480)

  // 堰体与泄槽
  draw.line(P(368, 190), P(368, 390), stroke: st(ink, 1.6pt))
  draw.catmull(P(368, 190), P(382, 150), P(405, 120), P(430, 105),
    stroke: st(ink, 1.6pt))
  // 泄槽两条边界线
  draw.line(P(430, 105), P(770, 360), stroke: st(ink, 1.6pt))
  draw.catmull(P(368, 190), P(390, 175), P(410, 155), P(430, 145),
    stroke: st(ink, 1.6pt))
  draw.line(P(430, 145), P(770, 390), stroke: st(ink, 1.6pt))
  draw.line(P(770, 360), P(795, 385), stroke: st(ink, 1.6pt))
  draw.line(P(770, 390), P(795, 410), stroke: st(ink, 1.6pt))

  // 自由液面（蓝色）
  draw.catmull(
    P(20, 122), P(250, 122), P(380, 115), P(420, 100), P(470, 135),
    P(600, 240), P(720, 335), P(795, 398),
    stroke: st(wblue, 1.8pt),
  )
  draw.line(P(795, 398), P(995, 400), stroke: st(wblue, 1.8pt))
  // 水位符号
  draw.line(P(200, 110), P(220, 128), stroke: st(wblue, 1.3pt))
  draw.line(P(240, 110), P(220, 128), stroke: st(wblue, 1.3pt))
  draw.line(P(200, 110), P(240, 110), stroke: st(wblue, 1.3pt))
  draw.line(P(204, 134), P(236, 134), stroke: st(wblue, 1.3pt))
  draw.line(P(210, 140), P(230, 140), stroke: st(wblue, 1.3pt))

  // EGL 与 HGL
  draw.line(P(0, 78), P(990, 78), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(360, 400), P(990, 400), stroke: st(green, 1.5pt, dash: dash-pat))
  // 图例
  draw.line(P(600, 55), P(680, 55), stroke: st(red, 1.5pt, dash: ddot))
  txt(705, 55, [EGL], size: 16pt, fill: red)
  draw.line(P(755, 55), P(835, 55), stroke: st(green, 1.5pt, dash: dash-pat))
  txt(860, 55, [HGL], size: 16pt, fill: green)

  // 点线（堰顶水位）
  draw.line(P(410, 122), P(805, 122), stroke: st(ink, 1.3pt, dash: dot-pat))

  // y_U 尺寸线
  draw.line(P(100, 122), P(100, 372), stroke: st(ink, 1.5pt))
  draw.line(P(90, 132), P(110, 114), stroke: st(ink, 1.5pt))
  draw.line(P(90, 380), P(110, 362), stroke: st(ink, 1.5pt))
  txt(80, 235, [$y_U$], size: 15pt)

  // Δh 尺寸线
  draw.line(P(820, 122), P(820, 400), stroke: st(ink, 1.4pt))
  draw.line(P(808, 134), P(832, 116), stroke: st(ink, 1.4pt))
  draw.line(P(808, 408), P(832, 390), stroke: st(ink, 1.4pt))
  txt(840, 260, [$Δ h$], size: 15pt)

  // 斜槽厚度 d
  draw.line(P(590, 150), P(650, 200), stroke: st(ink, 1.4pt))
  draw.line(P(590, 150), P(602, 150), stroke: st(ink, 1.4pt))
  draw.line(P(650, 200), P(640, 210), stroke: st(ink, 1.4pt))
  txt(660, 200, [$d$], size: 15pt)

  // 跌落 Δz 与下游水深 y_D
  draw.line(P(525, 375), P(525, 450), stroke: st(ink, 1.4pt))
  draw.line(P(513, 385), P(537, 369), stroke: st(ink, 1.4pt))
  draw.line(P(513, 458), P(537, 442), stroke: st(ink, 1.4pt))
  txt(545, 420, [$Δ z$], size: 15pt)
  draw.line(P(900, 405), P(900, 448), stroke: st(ink, 1.4pt))
  draw.line(P(890, 415), P(910, 399), stroke: st(ink, 1.4pt))
  draw.line(P(890, 456), P(910, 440), stroke: st(ink, 1.4pt))
  txt(905, 430, [$y_D$], size: 15pt)
})
