// =====================================================================
// 图 12.77  存在边缘场时的积分步长扫描：为精确 30° 自旋旋转和直线轨迹
//            所需的 E_Y、B_Z 相对理论值变化（Enge 系数相等，λ_E=λ_B）
// 原图：fig_12_71.png（326×232 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 232, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 232, fill: white, stroke: none)
  let x0 = 38
  let x1 = 304
  let y0 = 14
  let y1 = 202
  let X(s) = x0 + calc.log(s, base: 10) / 2 * (x1 - x0)
  let Y(v) = y1 - (v + 1.5) / 4.5 * (y1 - y0)
  let ey = ((1, 2.2), (1.5, 1.55), (2, 1.15), (3, 0.68), (4, 0.44), (6, 0.22), (8, 0.1), (10, 0.04),
            (15, -0.12), (20, -0.24), (30, -0.42), (50, -0.66), (70, -0.84), (100, -1.0))
  let bz = ((1, 0.05), (1.5, 0.12), (2, 0.18), (3, 0.25), (4, 0.3), (6, 0.34), (8, 0.35), (10, 0.35),
            (15, 0.32), (20, 0.28), (30, 0.2), (50, 0.1), (70, 0.04), (100, 0.0))
  curve(ey.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#c02020"), 0.9pt))
  for p in ey { circle(X(p.at(0)), Y(p.at(1)), 2, fill: rgb("#c02020"), stroke: none) }
  curve(bz.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.9pt))
  for p in bz { rect(X(p.at(0)) - 2, Y(p.at(1)) - 2, X(p.at(0)) + 2, Y(p.at(1)) + 2, fill: rgb("#1f4fa8"), stroke: none) }
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(ink, 0.5pt, dash: "dashed"))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((1, [1]), (2, [2]), (5, [5]), (10, [10]), (20, [20]), (50, [50]), (100, [100])) {
    ln((X(s), y1), (X(s), y1 - 4), stroke: 0.5pt)
    txt(X(s), y1 + 9, l, size: 5pt)
  }
  for (v, l) in ((-1, [-1]), (0, [0]), (1, [1]), (2, [2]), (3, [3])) {
    ln((x0, Y(v)), (x0 + 4, Y(v)), stroke: 0.5pt)
    txt(x0 - 3, Y(v), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 227, [步长 (cm)], size: 6pt)
  txt(8, 106, [ΔE_Y/E_Y, ΔB_Z/B_Z (%)], size: 5pt, angle: -90deg)
  txt(x0 + 60, y0 + 16, [E_Y], size: 5.5pt, fill: rgb("#c02020"), anchor: "left")
  txt(x0 + 60, y0 + 32, [B_Z], size: 5.5pt, fill: rgb("#1f4fa8"), anchor: "left")
})
