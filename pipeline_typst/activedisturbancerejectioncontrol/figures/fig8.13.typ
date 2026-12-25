// =====================================================================
// 图 8.13 —— 基于输出（error-based 结构）的离散 ADRC 框图
// 原图：figures/fig8.13.png（1340×634）
// 左：N=2（e → β0 → 求和 → u；β1、γ0/γ1、α1/α2、两个 z^-1）；
// 右：N=3（β0..β2、γ0..γ2、α1..α3、三个 z^-1，u_lim 跨线圆弧）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1340
#let kit = kit(1340, 634, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 634 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let beige = rgb("#e9e0c8")
#let fn = 0.85pt
#let blk(x0, y0, x1, y1, body, size: 7.2pt) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(ink, fn), radius: 1.5pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2 - 1, body, size: size)
}
#let dot(x, y) = draw.circle(P(x, y), radius: 5 * u, fill: ink, stroke: none)
#let sumblk(x0, y0, x1, y1, signs) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(ink, fn), radius: 1.5pt)
  let n = signs.len()
  for (k, s) in signs.enumerate() {
    txt(x0 + (k + 0.5) * (x1 - x0) / n, (y0 + y1) / 2 - 1, s, size: 7.4pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 634), fill: white, stroke: none)

  // ============================ 左：N = 2 ============================
  rect(70, 188, 480, 635, fill: beige, stroke: none, radius: 12pt)
  // e 输入与 β0
  txt(24, 228, [e], size: 9pt, style: "italic")
  arr((18, 238), (95, 238), scale: 0.42)
  dot(95, 238)
  blk(130, 220, 185, 255, [$β_0$])
  arr((95, 238), (130, 238), scale: 0.42)
  // β0 输出 → 顶部求和块（+ +）
  arr((185, 238), (365, 238), scale: 0.42)
  sumblk(365, 224, 400, 268, ([+], [+]))
  arr((400, 246), (485, 246), scale: 0.42)
  txt(500, 234, [u], size: 9pt, style: "italic")
  dot(445, 246)
  // 反馈主干
  draw.line(P(445, 246), P(445, 610), stroke: st(ink, fn))
  dot(445, 406)
  // β1 支路（e 主干向下）
  draw.line(P(95, 238), P(95, 406), stroke: st(ink, fn))
  arr((95, 406), (130, 406), scale: 0.42)
  blk(130, 388, 185, 424, [$β_1$])
  arr((185, 406), (220, 406), scale: 0.42)
  // 中间求和块（+ + −）
  sumblk(220, 388, 330, 424, ([+], [+], ["−"]))
  // α1、α2
  blk(360, 388, 412, 424, [$α_1$])
  blk(360, 590, 412, 628, [$α_2$])
  arr((445, 406), (412, 406), scale: 0.42)
  arr((445, 610), (412, 610), scale: 0.42)
  arr((360, 406), (330, 406), scale: 0.42)
  // 上 z^-1
  blk(240, 280, 288, 322, [$z^(-1)$], size: 7.0pt)
  arr((258, 388), (258, 322), scale: 0.42)
  // z1 输出 → 顶部求和块下端
  draw.line(P(264, 280), P(264, 262), P(365, 262), stroke: st(ink, fn))
  arr((348, 262), (365, 262), scale: 0.38)
  // 下 z^-1
  blk(240, 460, 288, 500, [$z^(-1)$], size: 7.0pt)
  // u_lim 与 γ 支路
  txt(20, 470, [$u_("lim")$], size: 8.2pt)
  arr((18, 482), (130, 482), scale: 0.42)
  dot(105, 482)
  draw.line(P(105, 482), P(105, 608), stroke: st(ink, fn))
  arr((105, 608), (130, 608), scale: 0.42)
  blk(130, 455, 185, 495, [$γ_0$])
  blk(130, 590, 185, 626, [$γ_1$])
  // γ0 输出 → 中间求和块下端
  draw.line(P(185, 475), P(200, 475), P(200, 446), P(228, 446), P(228, 424), stroke: st(ink, fn))
  arr((228, 410), (228, 424), scale: 0.38)
  // z2 输出 → 中间求和块下端
  draw.line(P(264, 460), P(264, 424), stroke: st(ink, fn))
  arr((264, 440), (264, 424), scale: 0.38)
  // 底部求和块（+ −）
  sumblk(235, 598, 270, 624, ([+], ["−"]))
  arr((185, 610), (235, 610), scale: 0.42)
  arr((360, 610), (270, 610), scale: 0.42)
  arr((252, 598), (252, 500), scale: 0.42)

  // ============================ 右：N = 3 ============================
  rect(855, 15, 1260, 625, fill: beige, stroke: none, radius: 12pt)
  // e 与 β0
  txt(790, 46, [e], size: 9pt, style: "italic")
  arr((784, 55), (900, 55), scale: 0.42)
  dot(900, 55)
  blk(930, 38, 988, 72, [$β_0$])
  arr((900, 55), (930, 55), scale: 0.42)
  arr((988, 55), (1165, 55), scale: 0.42)
  sumblk(1165, 46, 1200, 96, ([+], [+]))
  arr((1200, 68), (1300, 68), scale: 0.42)
  txt(1315, 56, [u], size: 9pt, style: "italic")
  dot(1215, 68)
  // 反馈主干
  draw.line(P(1215, 68), P(1215, 568), stroke: st(ink, fn))
  dot(1215, 218)
  dot(1215, 390)
  // β/α 块
  blk(930, 200, 988, 236, [$β_1$])
  blk(930, 372, 988, 408, [$β_2$])
  blk(1135, 200, 1190, 236, [$α_1$])
  blk(1135, 372, 1190, 408, [$α_2$])
  blk(1135, 548, 1190, 584, [$α_3$])
  draw.line(P(900, 55), P(900, 390), stroke: st(ink, fn))
  arr((900, 218), (930, 218), scale: 0.42)
  arr((900, 390), (930, 390), scale: 0.42)
  dot(900, 218)
  arr((1215, 218), (1190, 218), scale: 0.42)
  arr((1215, 390), (1190, 390), scale: 0.42)
  arr((1215, 566), (1190, 566), scale: 0.42)
  // 三个 z^-1
  blk(1040, 105, 1090, 165, [$z^(-1)$], size: 7.2pt)
  blk(1040, 285, 1090, 345, [$z^(-1)$], size: 7.2pt)
  blk(1040, 448, 1090, 508, [$z^(-1)$], size: 7.2pt)
  // 第 1 求和块（+ + −）
  arr((988, 218), (990, 218), scale: 0.34)
  sumblk(990, 206, 1110, 236, ([+], [+], ["−"]))
  arr((1135, 218), (1110, 218), scale: 0.42)
  arr((1050, 206), (1050, 165), scale: 0.42)
  // z1 输出 → 顶部求和块下端
  draw.line(P(1065, 105), P(1065, 80), P(1165, 80), stroke: st(ink, fn))
  arr((1149, 80), (1165, 80), scale: 0.38)
  // 第 2 求和块（+ + −）
  sumblk(990, 380, 1110, 410, ([+], [+], ["−"]))
  arr((1135, 390), (1110, 390), scale: 0.42)
  arr((1050, 380), (1050, 345), scale: 0.42)
  // 底部求和块（+ −）
  arr((988, 566), (990, 566), scale: 0.34)
  sumblk(990, 552, 1065, 580, ([+], ["−"]))
  arr((1135, 566), (1065, 566), scale: 0.42)
  arr((1028, 552), (1028, 508), scale: 0.42)
  // z2、z3 输出 → 第 1、2 求和块下端
  draw.line(P(1065, 285), P(1065, 236), stroke: st(ink, fn))
  arr((1065, 250), (1065, 236), scale: 0.38)
  draw.line(P(1065, 448), P(1065, 410), stroke: st(ink, fn))
  arr((1065, 424), (1065, 410), scale: 0.38)
  // γ 支路与 u_lim（u_lim 跨越 e 主干处画小圆弧）
  blk(930, 300, 988, 338, [$γ_0$])
  blk(930, 458, 988, 494, [$γ_1$])
  blk(930, 548, 988, 584, [$γ_2$])
  txt(790, 308, [$u_("lim")$], size: 8.2pt)
  draw.line(P(784, 318), P(930, 318), stroke: st(ink, fn))
  circle(900, 318, 7, fill: white, stroke: none)
  draw.catmull(P(893, 318), P(897, 311), P(903, 311), P(907, 318), stroke: st(ink, fn))
  dot(908, 318)
  draw.line(P(908, 318), P(908, 566), stroke: st(ink, fn))
  arr((908, 476), (930, 476), scale: 0.42)
  arr((908, 566), (930, 566), scale: 0.42)
  dot(908, 476)
  // γ0 输出 → 第 1 求和块下端
  draw.line(P(988, 320), P(1015, 320), P(1015, 262), P(1015, 236), stroke: st(ink, fn))
  arr((1015, 250), (1015, 236), scale: 0.38)
  // γ1 输出 → 第 2 求和块下端
  draw.line(P(988, 476), P(1015, 476), P(1015, 410), stroke: st(ink, fn))
  arr((1015, 424), (1015, 410), scale: 0.38)
})
