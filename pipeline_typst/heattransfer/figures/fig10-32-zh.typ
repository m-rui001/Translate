// =====================================================================
// 图 10.32 —— 三角形构型的表面边（1、2）与角系数辅助边长（a、b、c、d）
// 原图：figures/fig10-32-zh.png（547×338）
// 说明：Hottel 交叉线法的三角形几何：实线边 1、2，虚线边 a、b、c、d。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 547
#let H = 338
#let wcm = 9.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 实线边 1（左上粗边） =================
  pl(((45, 108), (232, 36)), stroke: st(ink, 4.2pt))
  txt(95, 80, [1], size: 9pt)

  // ================= 实线边 2（底部粗边） =================
  pl(((62, 262), (482, 266)), stroke: st(ink, 4.2pt))
  txt(430, 295, [2], size: 9pt)

  // ================= 虚线辅助边（a、b、c、d） =================
  // d：左侧竖边
  pl(((45, 108), (58, 258)), stroke: st(ink, 1.6pt, dash: (10pt, 6pt)))
  // c：右上斜边（从顶点到底边右端）
  pl(((232, 36), (482, 266)), stroke: st(ink, 1.6pt, dash: (10pt, 6pt)))
  // b：从顶点向左下
  pl(((232, 36), (102, 168)), stroke: st(ink, 1.6pt, dash: (10pt, 6pt)))
  // a：斜向左下的长虚线（连接左端与右端）
  pl(((65, 132), (465, 250)), stroke: st(ink, 1.6pt, dash: (10pt, 6pt)))

  // 标注
  txt(270, 178, [$a$], size: 10pt)
  txt(190, 100, [$b$], size: 10pt)
  txt(338, 118, [$c$], size: 10pt)
  txt(30, 190, [$d$], size: 10pt)
})
