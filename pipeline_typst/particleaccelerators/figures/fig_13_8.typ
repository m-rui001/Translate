// =====================================================================
// 图 13.9  弯曲 EFB 边界：左端为楔形 + 抛物线曲率（B_yΔl = A x + C x²），
//           右端为楔形 + 立方曲率（B_yΔl = D x + E x³）
// 原图：fig_13_8.png（213×95 px，单色线图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 95, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 95, fill: white, stroke: none)
  // 上下极面
  curve(((20, 22), (60, 14), (105, 12), (150, 14), (192, 20)), stroke: st(ink, 0.9pt))
  curve(((20, 72), (60, 80), (105, 82), (150, 80), (192, 74)), stroke: st(ink, 0.9pt))
  // 左端：抛物线曲率边界（二次项）
  curve(((30, 18), (38, 34), (40, 48), (38, 62), (32, 76)), stroke: st(ink, 0.9pt))
  // 右端：立方曲率边界
  curve(((184, 18), (178, 32), (180, 46), (176, 60), (182, 76)), stroke: st(ink, 0.9pt))
  // 中面参考线（虚线）
  ln((8, 47), (206, 47), stroke: st(gray, 0.5pt, dash: "dashed"))
  arr((52, 47), (146, 47), col: ink, t: 0.7pt)
  txt(152, 47, [X], size: 7pt)
  // 公式标注
  txt(44, 90, [A x + C x²], size: 5.5pt)
  txt(164, 90, [D x + E x³], size: 5.5pt)
  txt(12, 10, [entrée], size: 5pt)
  txt(176, 10, [sortie], size: 5pt)
})
