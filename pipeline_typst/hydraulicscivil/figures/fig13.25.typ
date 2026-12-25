// =====================================================================
// 图 13.25 —— 粗糙—光滑—粗糙河床与临界水深线（无水面线）
// 原图：figures/fig13.25.png（811×376）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 811
#let H = 376
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 分界与临界水深虚线
  draw.line(P(205, 78), P(205, 235), stroke: st(ink, 1.5pt, dash: (8pt, 6pt)))
  draw.line(P(580, 78), P(580, 250), stroke: st(ink, 1.5pt, dash: (8pt, 6pt)))
  draw.line(P(20, 62), P(800, 150), stroke: st(ink, 1.4pt, dash: (8pt, 5pt)))

  // 河床
  draw.line(P(60, 210), P(800, 280), stroke: st(ink, 1.8pt))
  for x in range(70, 795, step: 20) {
    let yb = 210 + (x - 60) * 70 / 740
    draw.line(P(x, yb), P(x + 8, yb + 26), stroke: st(ink, 1.2pt))
    draw.line(P(x + 10, yb + 2), P(x + 30, yb - 4), stroke: st(ink, 1.2pt))
  }
  txt(140, 285, [粗糙], size: 15pt)
  txt(380, 300, [光滑], size: 15pt)
  txt(650, 330, [粗糙], size: 15pt)

  txt(18, 48, [$y_N$], size: 14pt)
  txt(18, 95, [$y_C$], size: 14pt)
})
