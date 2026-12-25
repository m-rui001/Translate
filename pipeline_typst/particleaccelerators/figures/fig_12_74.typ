// =====================================================================
// 图 12.78  E_Y、B_Z 相对硬边模型值的变化随 λ_B/λ_E 比值的变化
//            （用于恢复 30° 自旋旋转与直线轨迹）
// 原图：fig_12_74.png（326×226 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 226, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 226, fill: white, stroke: none)
  let x0 = 40
  let x1 = 304
  let y0 = 14
  let y1 = 192
  let X(r) = x0 + r / 2.5 * (x1 - x0)
  let Y(v) = y1 - (v + 2) / 5 * (y1 - y0)
  // 三条曲线：E_Y 修正、B_Z 修正，及约束违反
  let ey = ((0.2, 1.9), (0.4, 1.55), (0.6, 1.25), (0.8, 1.0), (1.0, 0.78), (1.2, 0.6), (1.5, 0.36), (1.8, 0.16), (2.2, -0.05), (2.5, -0.2))
  let bz = ((0.2, -1.1), (0.4, -0.85), (0.6, -0.62), (0.8, -0.42), (1.0, -0.25), (1.2, -0.12), (1.5, 0.03), (1.8, 0.14), (2.2, 0.28), (2.5, 0.38))
  let tr = ((0.2, 0.2), (0.4, 0.16), (0.6, 0.12), (0.8, 0.08), (1.0, 0.05), (1.2, 0.03), (1.5, 0.01), (2.0, 0.0), (2.5, 0.0))
  curve(ey.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#c02020"), 0.9pt))
  for p in ey { circle(X(p.at(0)), Y(p.at(1)), 2, fill: rgb("#c02020"), stroke: none) }
  curve(bz.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.9pt))
  for p in bz { rect(X(p.at(0)) - 2, Y(p.at(1)) - 2, X(p.at(0)) + 2, Y(p.at(1)) + 2, fill: rgb("#1f4fa8"), stroke: none) }
  curve(tr.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#2a8a3a"), 0.8pt, dash: "dashed"))
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(ink, 0.5pt, dash: "dashed"))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (r, l) in ((0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0]), (2.5, [2.5])) {
    ln((X(r), y1), (X(r), y1 - 4), stroke: 0.5pt)
    txt(X(r), y1 + 9, l, size: 5pt)
  }
  for (v, l) in ((-2, [-2]), (-1, [-1]), (0, [0]), (1, [1]), (2, [2])) {
    ln((x0, Y(v)), (x0 + 4, Y(v)), stroke: 0.5pt)
    txt(x0 - 3, Y(v), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 221, [λ_B / λ_E], size: 6pt)
  txt(8, 103, [Δ E_Y/B_Z (%)], size: 5pt, angle: -90deg)
  txt(x0 + 60, y0 + 16, [E_Y], size: 5.5pt, fill: rgb("#c02020"), anchor: "left")
  txt(x0 + 60, y0 + 32, [B_Z], size: 5.5pt, fill: rgb("#1f4fa8"), anchor: "left")
})
