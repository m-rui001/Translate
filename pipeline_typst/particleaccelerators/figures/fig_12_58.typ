// =====================================================================
// 图 12.59  一阶传输矩阵 T(s←0) 的水平/垂直行列式沿 s 的演化
//            （由 OPTICS 根据 OBJET[KOBJ=5.1] 生成的 13 条轨迹计算）
// 原图：fig_12_58.png（256×181 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 181, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 181, fill: white, stroke: none)
  let x0 = 28
  let x1 = 248
  let y0 = 12
  let y1 = 152
  let SX(s) = x0 + s / 50 * (x1 - x0)
  let DY(v) = y1 - (v - 0.5) / 1.0 * (y1 - y0)
  // 水平与垂直行列式（在 1 附近振荡，随 s 略有漂移）
  let detH = ((0, 1.0), (5, 1.02), (10, 0.99), (15, 1.01), (20, 0.985), (25, 1.005), (30, 0.99),
              (35, 1.01), (40, 0.975), (45, 0.995), (50, 0.97))
  let detV = ((0, 1.0), (5, 0.985), (10, 1.01), (15, 0.99), (20, 1.015), (25, 0.995), (30, 1.01),
              (35, 0.98), (40, 1.005), (45, 0.985), (50, 0.99))
  curve(detH.map(p => (SX(p.at(0)), DY(p.at(1)))), stroke: st(rgb("#c02020"), 0.9pt))
  curve(detV.map(p => (SX(p.at(0)), DY(p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.9pt))
  ln((x0, DY(1)), (x1, DY(1)), stroke: st(ink, 0.5pt, dash: "dashed"))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40]), (50, [50])) {
    ln((SX(s), y1), (SX(s), y1 - 5), stroke: 0.5pt)
    txt(SX(s), y1 + 10, l, size: 5.5pt)
  }
  for (v, l) in ((0.6, [0.6]), (0.8, [0.8]), (1.0, [1.0]), (1.2, [1.2]), (1.4, [1.4])) {
    ln((x0, DY(v)), (x0 + 5, DY(v)), stroke: 0.5pt)
    txt(x0 - 4, DY(v), l, size: 5.5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 176, [s (m)], size: 6pt)
  txt(8, 82, [探测器(T) (H, V)], size: 5.5pt, angle: -90deg)
  txt(x0 + 50, y0 + 20, [探测器 H], size: 5.5pt, fill: rgb("#c02020"), anchor: "left")
  txt(x0 + 50, y0 + 36, [探测器 V], size: 5.5pt, fill: rgb("#1f4fa8"), anchor: "left")
})
