// =====================================================================
// 图 8.18 —— 酸抽提去除组蛋白后留下的染色体支架（非组蛋白）
// 原图：figures/fig_8.18.jpeg（997×689）
// 左侧为去组蛋白中期染色体的电镜示意（DNA 环 + 染色体支架），
// 右侧以括号与红色箭头标注 DNA loops / Chromosome scaffold。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 997
#let H = 689
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.23pt, lang: "zh", region: "cn")

#let redc = rgb("#e01010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  draw.content(P(15, 28), anchor: "north-west", text(size: 8.09pt, weight: "bold")[
    Acid extraction removes histones from metaphase \ chromosomes, leaving behind non-histone proteins:
  ])

  // ---------------- 电镜示意板 ----------------
  rect(95, 118, 570, 600, fill: rgb("#d8d8d8"), stroke: st(ink, 1.2pt))
  // DNA 环：大量细黑色波浪线随机分布
  for i in range(85) {
    let x0 = 105 + calc.rem(i * 53, 451)
    let y0 = 128 + calc.rem(i * 79 + 17, 460)
    let len = 40 + calc.rem(i * 31, 70)
    let amp = 8 + calc.rem(i * 13, 14)
    let pts = ()
    for j in range(5) {
      pts.push((x0 + j * len / 4, y0 + amp * calc.sin(j * 1.7 + i)))
    }
    poly(pts, stroke: st(rgb("#2a2a2a"), 1pt))
  }
  // 染色体支架（两条粗黑斜带）
  for k in range(4) {
    curve(((110, 588 - k * 6), (200, 560 - k * 4), (300, 500 - k * 3), (400, 435 - k * 2),
           (530, 348 - k * 2)), stroke: st(rgb("#101010"), 9pt))
  }
  for k in range(3) {
    curve(((110, 592 - k * 5), (210, 575 - k * 4), (330, 545 - k * 3), (450, 480 - k * 3),
           (535, 425 - k * 2)), stroke: st(rgb("#181818"), 7pt))
  }

  // ---------------- 括号与标签 ----------------
  // 上括号（DNA loops）
  poly(((575, 122), (595, 122), (595, 300), (575, 300)), stroke: st(ink, 2pt))
  poly(((595, 211), (622, 211)), stroke: st(ink, 2pt))
  txt(632, 200, [DNA环], size: 7.81pt, weight: "bold", anchor: "west")

  // 红色箭头指向支架
  ln((650, 392), (540, 358), stroke: st(redc, 3.4pt),
     mark: (end: "stealth", scale: 0.7, fill: redc))
  ln((650, 392), (540, 448), stroke: st(redc, 3.4pt),
     mark: (end: "stealth", scale: 0.7, fill: redc))
  draw.content(P(660, 375), anchor: "north-west", text(size: 8.09pt, weight: "bold")[
    Chromosome \ #text(style: "italic")[支架]
  ])

  // 下括号（DNA loops）
  poly(((575, 445), (595, 445), (595, 598), (575, 598)), stroke: st(ink, 2pt))
  poly(((595, 520), (622, 520)), stroke: st(ink, 2pt))
  draw.content(P(632, 500), anchor: "west", text(size: 7.81pt, weight: "bold", style: "italic")[
    DNA loops
  ])

  // ---------------- 底部说明 ----------------
  draw.content(P(498, 625), anchor: "north", text(size: 7.54pt, weight: "bold")[
    #text(style: "italic")[支架蛋白]: topoisomerases are a \ major component of non-histone proteins.
  ])
})
