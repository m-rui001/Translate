// =====================================================================
// 图 11.14 —— 气体掠过液膜：法向坐标 x 与分压 p2 的线性分布
// 原图：figures/fig11-14.png（337×683）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 337
#let H = 683
#let wcm = 5.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

#let brown = rgb("#7b1a1a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：气体流动界面 =================
  draw.line(P(10, 60), P(330, 60), stroke: st(ink, 2.4pt))
  // 界面上的小锯齿
  pl(((120, 62), (135, 26), (150, 62)), stroke: st(ink, 2.0pt))
  txt(160, 45, [gas flow —], size: 8.6pt)

  // ================= 坐标轴 =================
  arr((50, 610), (50, 85), t: 2.2pt, scale: 0.7)
  txt(38, 105, [$x$], size: 9.5pt)
  arr((50, 610), (310, 610), t: 2.2pt, scale: 0.7)
  txt(300, 580, [$p_2$], size: 9.5pt)
  txt(30, 640, [0], size: 8.6pt)
  txt(180, 655, [$p_("sat",2)$], size: 9pt)

  // ================= 线性分布线 =================
  draw.line(P(70, 110), P(240, 610), stroke: st(brown, 3.2pt))
})
