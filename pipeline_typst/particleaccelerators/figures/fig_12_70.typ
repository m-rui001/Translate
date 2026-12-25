// =====================================================================
// 图 12.76  50 cm 维恩滤波器段上的同轴场形状 E_Y 与 B_Z（λ_E=λ_B=5 cm）
// 原图：fig_12_70.png（213×148 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 148, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 148, fill: white, stroke: none)
  let x0 = 26
  let x1 = 208
  let y0 = 12
  let y1 = 126
  let X(s) = x0 + s / 60 * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)
  // E_Y 与 B_Z 剖面：平顶 + Enge 边缘下降
  let prof(c) = ((0, 0), (3, 0.02), (5, 0.15), (7, 0.55), (9, 0.9), (11, 1.0), (49, 1.0),
                  (51, 0.9), (53, 0.55), (55, 0.15), (57, 0.02), (60, 0))
  curve(prof(0).map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#1f4fa8"), 1.0pt))
  curve(prof(0).map(p => (X(p.at(0)), Y(p.at(1) * 0.82))), stroke: st(rgb("#2a8a3a"), 0.9pt))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40]), (50, [50])) {
    ln((X(s), y1), (X(s), y1 - 4), stroke: 0.5pt)
    txt(X(s), y1 + 9, l, size: 5pt)
  }
  for (v, l) in ((0.0, [0.0]), (0.5, [0.5]), (1.0, [1.0])) {
    ln((x0, Y(v)), (x0 + 4, Y(v)), stroke: 0.5pt)
    txt(x0 - 3, Y(v), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 142, [s (cm)], size: 5.8pt)
  txt(8, 68, [E_Y, B_Z (rel.)], size: 5pt, angle: -90deg)
  txt(x0 + 40, y0 + 14, [E_Y], size: 5.5pt, fill: rgb("#1f4fa8"), anchor: "left")
  txt(x0 + 40, y0 + 28, [B_Z], size: 5.5pt, fill: rgb("#2a8a3a"), anchor: "left")
  txt(x1 - 4, y0 + 12, [λ = 5 cm], size: 5pt, anchor: "right")
})
