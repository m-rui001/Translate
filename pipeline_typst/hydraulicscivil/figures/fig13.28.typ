// =====================================================================
// 图 13.28 —— 超临界流在粗糙—光滑—粗糙变化处抬升但仍低于临界水深
// 原图：figures/fig13.28.png（1053×930，仅底部图 13.28，裁去 y<610）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1053
#let Y0 = 610
#let H = 320
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let Q(x, y) = P(x, y - Y0)

#let wlevel(cx, cy) = {
  draw.line(Q(cx - 12, cy - 15), Q(cx, cy + 3), stroke: st(wblue, 1.3pt))
  draw.line(Q(cx + 12, cy - 15), Q(cx, cy + 3), stroke: st(wblue, 1.3pt))
  draw.line(Q(cx - 16, cy - 17), Q(cx + 16, cy - 17), stroke: st(wblue, 1.3pt))
  draw.line(Q(cx - 10, cy + 10), Q(cx + 10, cy + 10), stroke: st(wblue, 1.3pt))
  draw.line(Q(cx - 6, cy + 16), Q(cx + 6, cy + 16), stroke: st(wblue, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 分界虚线
  draw.line(Q(310, 625), Q(310, 790), stroke: st(ink, 1.5pt, dash: (8pt, 5pt)))
  draw.line(Q(680, 645), Q(680, 800), stroke: st(ink, 1.5pt, dash: (8pt, 5pt)))

  // 临界水深 y_C 与正常水深 y_N
  draw.line(Q(20, 627), Q(800, 710), stroke: st(ink, 1.5pt, dash: (8pt, 5pt)))
  txt(20, 628 - Y0, [$y_C$], size: 15pt)
  txt(20, 662 - Y0, [$y_N$], size: 15pt)

  // 抬升后的水面线（蓝）
  draw.catmull(
    Q(15, 662), Q(120, 662), Q(220, 680), Q(280, 695), Q(330, 730),
    Q(430, 755), Q(540, 765), Q(620, 755), Q(700, 752), Q(755, 735),
    Q(800, 738),
    stroke: st(wblue, 2.2pt),
  )
  wlevel(110, 662)
  wlevel(370, 772)
  wlevel(750, 738)

  // 河床
  draw.line(Q(260, 785), Q(800, 860), stroke: st(ink, 1.8pt))
  for x in range(270, 795, step: 22) {
    let yb = 785 + (x - 260) * 75 / 540
    draw.line(Q(x, yb), Q(x + 9, yb + 25), stroke: st(ink, 1.2pt))
    draw.line(Q(x + 11, yb + 2), Q(x + 31, yb - 4), stroke: st(ink, 1.2pt))
  }
  txt(420, 835 - Y0, [粗糙], size: 14pt)
  txt(530, 862 - Y0, [光滑], size: 14pt)
  txt(690, 890 - Y0, [粗糙], size: 14pt)
})
