// =====================================================================
// 图 12.16  π、μ 或 π+μ 束流传输效率随收集通道距离 s 的变化
//            （FODO 段准直半径 0.2、0.3、0.4、0.5 m）
// 原图：fig_12_15.png（213×143 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 143, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 143, fill: white, stroke: none)
  let x0 = 30
  let x1 = 208
  let y0 = 10
  let y1 = 126
  let X(s) = x0 + s / 45 * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)
  // 四种准直半径的效率曲线（均从 ~0.9 起下降，半径越小下降越快）
  let sets = (
    (0.5, ((0, 0.92), (5, 0.90), (10, 0.87), (20, 0.80), (30, 0.72), (40, 0.65), (45, 0.60))),
    (0.4, ((0, 0.92), (5, 0.89), (10, 0.85), (20, 0.76), (30, 0.66), (40, 0.57), (45, 0.52))),
    (0.3, ((0, 0.92), (5, 0.87), (10, 0.82), (20, 0.70), (30, 0.58), (40, 0.47), (45, 0.41))),
    (0.2, ((0, 0.92), (5, 0.84), (10, 0.77), (20, 0.61), (30, 0.47), (40, 0.35), (45, 0.29))),
  )
  for (r, pts) in sets {
    curve(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 0.7pt))
    txt(X(44), Y(pts.last().at(1)) + 6, str(r), size: 5pt, anchor: "right")
  }
  txt(24, 14, [传输效率], size: 5pt, anchor: "left")
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40])) {
    ln((X(s), y1), (X(s), y1 - 4), stroke: 0.5pt)
    txt(X(s), y1 + 9, l, size: 5pt)
  }
  for (v, l) in ((0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (0.8, [0.8])) {
    ln((x0, Y(v)), (x0 + 4, Y(v)), stroke: 0.5pt)
    txt(x0 - 3, Y(v), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 140, [s (m)], size: 5.5pt)
  txt(8, 68, [π%, μ%, (π+μ)%], size: 4.5pt, angle: -90deg)
})
