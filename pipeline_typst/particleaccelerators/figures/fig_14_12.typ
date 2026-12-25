// =====================================================================
// 图 14.13  带场索引的偶极磁体几何参数（DIPOLE 定义）
// 原图：fig_14_12.png（214×204 px，三维工程草图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(214, 204, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.8pt, lang: "en")

#context canvas({
  rect(0, 0, 214, 204, fill: white, stroke: none)
  // 轴测坐标系
  ln((34, 172), (196, 172), stroke: st(ink, 0.6pt))
  ln((34, 172), (34, 22), stroke: st(ink, 0.6pt))
  ln((34, 172), (12, 150), stroke: st(ink, 0.6pt))
  txt(196, 178, [X], size: 6pt)
  txt(38, 20, [Z], size: 6pt)
  txt(8, 148, [Y], size: 6pt)
  // 弯曲磁铁块（用多边形近似）
  pl(((70, 165), (150, 150), (172, 110), (120, 96), (64, 118)), fill: rgb("#dcdcdc"), stroke: 0.8pt, close: true)
  // 极面与气隙
  pl(((78, 148), (142, 136), (158, 112), (108, 102), (72, 118)), fill: rgb("#f4f4f4"), stroke: 0.6pt, close: true)
  // 轨迹参考线（虚线）
  curve(((20, 150), (60, 140), (104, 124), (144, 110), (190, 118)), stroke: st(ink, 0.6pt, dash: "dashed"))
  // 参数标注
  txt(70, 92, [R], size: 6pt)
  txt(120, 80, [θ], size: 6pt)
  txt(158, 130, [d], size: 5.5pt)
  txt(84, 176, [ℓ], size: 5.5pt)
  txt(24, 60, [Y], size: 5pt, fill: gray)
  txt(170, 100, [EFB], size: 5pt)
  arr((102, 150), (138, 120), col: gray, t: 0.4pt)
  txt(112, 154, [r], size: 5.5pt)
  // 网格/场索引记号
  txt(100, 198, [Champ :  B_y(x) ∝ 1/R₀ⁿ], size: 4.8pt)
})
