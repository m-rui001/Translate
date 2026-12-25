// =====================================================================
// 图 12.29  左：沿扩展线的光学函数（目标处 β_Z=10 m）；
//            右：一阶映射行列式与 1 的微弱偏差
// 原图：fig_12_28.png（326×110 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 110, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 110, fill: white, stroke: none)
  // ---- 左：光学函数 ----
  let x0 = 20
  let x1 = 158
  let y0 = 10
  let y1 = 92
  let X(d) = x0 + d / 700 * (x1 - x0)
  let Y(b) = y1 - b / 80 * (y1 - y0)
  let bx = ((0, 8), (100, 12), (200, 18), (300, 25), (400, 32), (500, 38), (600, 30), (700, 25))
  let by = ((0, 8), (150, 30), (300, 60), (450, 45), (600, 70), (700, 60))
  curve(bx.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.8pt))
  curve(by.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#c02020"), 0.8pt))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  txt((x0 + x1) / 2, 4, [光学, β_Z(0)=10 m], size: 4.8pt)
  txt((x0 + x1) / 2, 104, [s (m)], size: 4.8pt)
  txt(6, 50, [β (m)], size: 4.5pt, angle: -90deg)
  for (d, l) in ((0, [0]), (200, [200]), (400, [400]), (600, [600])) {
    txt(X(d), y1 + 8, l, size: 4pt)
  }

  // ---- 右：det(T) - 1 ----
  let rx0 = 186
  let rx1 = 322
  let ry0 = 10
  let ry1 = 92
  let RX(d) = rx0 + d / 700 * (rx1 - rx0)
  let RY(v) = ry1 - (v + 2) / 4 * (ry1 - ry0)
  ln((rx0, RY(0)), (rx1, RY(0)), stroke: st(ink, 0.5pt))
  let det = ((0, -1.2), (100, -0.8), (200, -0.4), (300, -0.1), (400, 0.3), (500, 0.6), (600, 0.9), (700, 1.1))
  curve(det.map(p => (RX(p.at(0)), RY(p.at(1)))), stroke: st(ink, 0.7pt))
  rect(rx0, ry0, rx1, ry1, fill: none, stroke: 0.5pt)
  txt((rx0 + rx1) / 2, 4, [探测器(T) - 1], size: 4.8pt)
  txt((rx0 + rx1) / 2, 104, [s (m)], size: 4.8pt)
  txt(rx0 - 2, 50, [探测器 - 1], size: 4.5pt, angle: -90deg)
  for (d, l) in ((0, [0]), (200, [200]), (400, [400]), (600, [600])) {
    txt(RX(d), ry1 + 8, l, size: 4pt)
  }
  for (v, l) in ((-2, [-2]), (0, [0]), (2, [2])) {
    txt(rx0 - 4, RY(v), l, size: 4pt, anchor: "right")
  }
})
