// =====================================================================
// 图 A2.1 —— 含对象模型（NR 型）的标准 ADRC 结构框图
// 原图：figures/figA2.1.png（967×213）
// C_PF^NR 与 C_FB 构成 ADRC，经对象 Plant 输出 y 并反馈至参考比较点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 967
#let kit = kit(967, 213, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 213 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cpanel = rgb("#eae2c8")
#let blk(x0, y0, x1, y1, body, size: 13pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(ink, 1.1pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: ink, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 213), fill: white, stroke: none)
  draw.rect(P(8, 8), P(540, 206), fill: cpanel, stroke: none, radius: 14 * u)

  blk(33, 33, 205, 138, [$C_("PF")^("NR")(s)$])
  draw.content(P(72, 172), text(size: 15pt, weight: "bold", fill: ink)[ADRC])
  arr((205, 88), (259, 88))
  draw.circle(P(272, 88), radius: 11 * u, fill: white, stroke: st(ink, 1.1pt))
  txt(255, 58, [$e$], size: 13pt)
  txt(290, 110, [$-$], size: 12pt)
  arr((283, 88), (335, 88))
  blk(335, 33, 505, 138, [$C_("FB")(s)$])
  arr((505, 88), (610, 88))
  txt(555, 68, [$u$], size: 13pt)
  blk(610, 33, 775, 138, [对象], size: 12pt)
  arr((775, 88), (800, 88))
  draw.circle(P(800, 88), radius: 3.4 * u, fill: ink, stroke: none)
  txt(805, 60, [$y$], size: 13pt)
  arr((800, 88), (930, 88))
  // 反馈回路
  pl(((800, 88), (800, 172), (272, 172)))
  arr((272, 172), (272, 99))
})
