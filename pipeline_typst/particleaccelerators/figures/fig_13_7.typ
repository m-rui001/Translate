// =====================================================================
// 图 13.8  偶极边缘的楔角 ε：楔角产生四极效应，
//           B_y Δl = B_y · x · tan ε ∝ x
// 原图：fig_13_7.png（213×87 px，单色线图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 87, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 87, fill: white, stroke: none)
  // 两块极面的圆弧边界（上、下）
  curve(((20, 20), (60, 12), (100, 9), (140, 11), (180, 18)), stroke: st(ink, 0.9pt))
  curve(((20, 66), (60, 74), (100, 77), (140, 75), (180, 68)), stroke: st(ink, 0.9pt))
  // 两条楔角斜边（虚线）及旋转箭头
  ln((20, 20), (44, 68), stroke: st(ink, 0.7pt, dash: "dashed"))
  ln((180, 18), (160, 70), stroke: st(ink, 0.7pt, dash: "dashed"))
  // 竖直参考线
  ln((20, 12), (20, 72), stroke: st(gray, 0.5pt, dash: "dotted"))
  ln((180, 10), (180, 72), stroke: st(gray, 0.5pt, dash: "dotted"))
  // 楔角标注 ε 与弧线
  curve(((32, 50), (38, 57), (42, 60)), stroke: st(ink, 0.6pt))
  curve(((160, 48), (155, 55), (150, 59)), stroke: st(ink, 0.6pt))
  txt(36, 41, [ε], size: 6.5pt)
  txt(154, 41, [ε], size: 6.5pt)
  // X 轴（沿中面）
  arr((48, 44), (190, 44), col: ink, t: 0.7pt)
  txt(195, 44, [X], size: 7pt)
  txt(100, 82, [B_y Δl ∝ X], size: 6pt)
})
