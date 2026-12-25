// =====================================================================
// 图 12.75  积分步长扫描：为获得精确 30° 自旋旋转与直线轨迹所需的
//            E_Y、B_Z 场相对理论值的变化；横轴为步长
// 原图：fig_12_69.png（326×237 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 237, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 237, fill: white, stroke: none)
  let x0 = 38
  let x1 = 304
  let y0 = 14
  let y1 = 206
  let X(s) = x0 + (calc.log(s, base: 10)) / 2 * (x1 - x0)
  let Y(v) = y1 - (v + 2) / 7 * (y1 - y0)

  let ey = ((1, 3.2), (1.5, 2.2), (2, 1.6), (3, 0.95), (4, 0.6), (6, 0.28), (8, 0.12), (10, 0.05),
            (15, -0.3), (20, -0.55), (30, -0.85), (50, -1.2), (70, -1.45), (100, -1.65))
  let bz = ((1, 0.1), (1.5, 0.2), (2, 0.28), (3, 0.36), (4, 0.4), (6, 0.42), (8, 0.42), (10, 0.4),
            (15, 0.34), (20, 0.28), (30, 0.2), (50, 0.12), (70, 0.08), (100, 0.05))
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
  for (v, l) in ((-2, [-2]), (-1, [-1]), (0, [0]), (1, [1]), (2, [2]), (3, [3]), (4, [4])) {
    ln((x0, Y(v)), (x0 + 4, Y(v)), stroke: 0.5pt)
    txt(x0 - 3, Y(v), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 232, [步长 (cm)], size: 6pt)
  txt(8, 108, [ΔE_Y/E_Y, ΔB_Z/B_Z (%)], size: 5pt, angle: -90deg)
  txt(x0 + 60, y0 + 16, [E_Y], size: 5.5pt, fill: rgb("#c02020"), anchor: "left")
  txt(x0 + 60, y0 + 32, [B_Z], size: 5.5pt, fill: rgb("#1f4fa8"), anchor: "left")
})
