// =====================================================================
// 图 10.17 —— 任意多边形封闭腔中表面 i 的辐射能量平衡
// 原图：figures/fig10-17-zh.png（1131×725）
// 说明：腔壁面 1,2,…,j,…,n 组成封闭腔；面 i 接收其他面的投射辐射
//       H_i = Σ_j B_j F_i-j，自身有效辐射 B_i = (1−ε_i)H_i + ε_i σ T_i^4。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1131
#let H = 725
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 12.02cm, height: 7.77cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 封闭腔多边形壁面 =================
  let poly = ((170, 155), (400, 112), (492, 40), (800, 150), (1060, 500), (985, 690),
    (132, 690), (45, 470))
  pl(poly, stroke: st(ink, 3.4pt), close: true)
  // 表面 i（底部虚线，与实线壁面重合）
  pl(((245, 680), (820, 680)), stroke: st(ink, 2.2pt, dash: (18pt, 8pt)))

  // 表面编号
  txt(75, 600, [1], size: 9pt)
  txt(95, 290, [2], size: 9pt)
  txt(710, 95, [$j$], size: 9pt)
  txt(1090, 630, [$n$], size: 9pt)
  txt(580, 715, [$i$], size: 9pt)

  // ================= 公式与引线 =================
  txt(400, 320, [$H_i = sum_j B_j F_(i-j)$], size: 9pt)
  curve(((320, 320), (260, 360), (240, 430), (260, 540), (310, 620), (350, 660)),
    stroke: st(ink, 1.2pt))
  arr((338, 648), (355, 668), t: 1.2pt, scale: 0.6)
  txt(640, 600, [$B_i = (1 - epsilon_i) H_i + epsilon_i sigma T_i^4$], size: 9pt)
  curve(((550, 610), (580, 660), (650, 650)), stroke: st(ink, 1.2pt))
  arr((635, 650), (650, 648), t: 1.2pt, scale: 0.6)
})
