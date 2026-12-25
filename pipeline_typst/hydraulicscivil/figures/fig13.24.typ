// =====================================================================
// 图 13.24 —— 粗糙—光滑—粗糙河床上连续变化的水面线
// 原图：figures/fig13.24.png（1134×590）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1134
#let H = 590
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")

#let riverbed() = {
  draw.line(P(65, 240), P(860, 305), stroke: st(ink, 1.8pt))
  for x in range(75, 855, step: 22) {
    let yb = 240 + (x - 65) * 65 / 795
    draw.line(P(x, yb), P(x + 9, yb + 29), stroke: st(ink, 1.2pt))
    draw.line(P(x + 11, yb + 2), P(x + 33, yb - 4), stroke: st(ink, 1.2pt))
  }
}

#let wlevel(cx, cy) = {
  draw.line(P(cx - 13, cy - 17), P(cx, cy + 4), stroke: st(wblue, 1.3pt))
  draw.line(P(cx + 13, cy - 17), P(cx, cy + 4), stroke: st(wblue, 1.3pt))
  draw.line(P(cx - 17, cy - 19), P(cx + 17, cy - 19), stroke: st(wblue, 1.3pt))
  draw.line(P(cx - 11, cy + 11), P(cx + 11, cy + 11), stroke: st(wblue, 1.3pt))
  draw.line(P(cx - 7, cy + 17), P(cx + 7, cy + 17), stroke: st(wblue, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 分界虚线
  draw.line(P(275, 78), P(275, 260), stroke: st(ink, 1.5pt, dash: (8pt, 6pt)))
  draw.line(P(650, 88), P(650, 275), stroke: st(ink, 1.5pt, dash: (8pt, 6pt)))

  // 连续水面线（蓝色）
  draw.catmull(
    P(5, 52), P(120, 52), P(180, 78), P(240, 110), P(350, 115),
    P(460, 125), P(560, 112), P(640, 105), P(700, 115), P(780, 125), P(855, 130),
    stroke: st(wblue, 2.0pt),
  )
  // 临界水深虚线
  draw.line(P(25, 50), P(860, 148), stroke: st(ink, 1.4pt, dash: (8pt, 5pt)))

  wlevel(105, 52)
  wlevel(405, 118)
  wlevel(745, 124)

  riverbed()
  txt(170, 315, [粗糙], size: 15pt)
  txt(475, 325, [光滑], size: 15pt)
  txt(810, 355, [粗糙], size: 15pt)

  txt(35, 45, [$y_N$], size: 14pt)
  txt(28, 105, [$y_C$], size: 14pt)
})
