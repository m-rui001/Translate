// =====================================================================
// 图 12.51  沿衰变通道连续 s 的 π 介子动量密度
//            蒙特卡洛标记 vs 理论曲线（式 12.32）
// 原图：fig_12_50.png（256×155 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 155, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#let cross(cx, cy, r, col) = {
  ln((cx - r, cy), (cx + r, cy), stroke: st(col, 0.8pt))
  ln((cx, cy - r), (cx, cy + r), stroke: st(col, 0.8pt))
}

#context canvas({
  rect(0, 0, 256, 155, fill: white, stroke: none)
  let x0 = 30
  let x1 = 248
  let y0 = 14
  let y1 = 132
  let X(p) = x0 + (p + 1) / 2 * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)

  // 四个 s 截面的理论曲线（从陡到平的红色/黑线）
  let sets = (
    (0.0, rgb("#1f4fa8"), ((0, 0.0), (0.15, 0.9), (0.25, 1.0), (0.35, 0.75), (0.5, 0.35), (0.7, 0.12), (1.0, 0.03))),
    (0.25, rgb("#c02020"), ((0, 0.05), (0.1, 0.45), (0.18, 0.55), (0.28, 0.40), (0.45, 0.20), (0.7, 0.07), (1.0, 0.02))),
    (0.5, rgb("#2a8a3a"), ((0, 0.08), (0.05, 0.25), (0.1, 0.32), (0.2, 0.24), (0.4, 0.12), (0.7, 0.05), (1.0, 0.02))),
    (0.75, ink, ((0, 0.10), (0.02, 0.18), (0.06, 0.22), (0.2, 0.15), (0.5, 0.06), (1.0, 0.02))),
  )
  for (ss, col, pts) in sets {
    curve(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(col, 0.8pt))
    for p in pts {
      if p.at(0) > 0 { cross(X(p.at(0)), Y(p.at(1)), 2.2, col) }
    }
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (p, l) in ((-1.0, [-1.0]), (-0.5, [-0.5]), (0.0, [0.0]), (0.5, [0.5]), (1.0, [1.0])) {
    ln((X(p), y1), (X(p), y1 - 4), stroke: 0.5pt)
    txt(X(p), y1 + 9, l, size: 5pt)
  }
  txt((x0 + x1) / 2, 149, [dpπ/pπ], size: 5.8pt)
  txt(8, 72, [g(pπ) (任意)], size: 5pt, angle: -90deg)
  txt(x0 + 3, y0 + 8, [s = 0, 10, 20, 30 m], size: 4.6pt, anchor: "left")
})
