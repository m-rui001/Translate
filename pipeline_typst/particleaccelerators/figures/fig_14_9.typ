// =====================================================================
// 图 14.10  螺线管草图及用于定义它的几何量
// 原图：fig_14_9.png（213×119 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 119, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 119, fill: white, stroke: none)
  // 两排螺线管线圈截面（圆）
  for row in range(0, 2) {
    for i in range(0, 4) {
      circle(52 + i * 32, 28 + row * 56, 9, fill: white, stroke: st(ink, 0.8pt))
    }
  }
  // 轴线（虚线）
  ln((14, 56), (196, 56), stroke: st(ink, 0.6pt, dash: "dashed"))
  // 尺寸标注
  arr((20, 100), (190, 100), col: ink, t: 0.5pt, both: true)
  txt(100, 110, [L], size: 6.5pt)
  arr((20, 16), (20, 44), col: ink, t: 0.5pt, both: true)
  txt(12, 30, [h], size: 6pt)
  txt(12, 8, [ε], size: 6pt)
  txt(8, 56, [0], size: 6pt)
  txt(196, 52, [X], size: 6.5pt)
  // 线圈间距
  arr((52, 86), (84, 86), col: ink, t: 0.4pt, both: true)
  txt(68, 82, [p], size: 5pt)
  txt(100, 16, [bobines], size: 5pt)
})
