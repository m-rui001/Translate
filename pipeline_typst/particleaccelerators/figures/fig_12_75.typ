// =====================================================================
// 图 12.79  不同 λ_B/λ_E 比值下维恩滤波器的动量参考轨迹扫描
//            入口坐标为零，出口由 E、B 幅度拟合结果决定
// 原图：fig_12_75.png（256×168 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 168, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 168, fill: white, stroke: none)
  let x0 = 30
  let x1 = 248
  let y0 = 12
  let y1 = 140
  let SX(s) = x0 + s / 50 * (x1 - x0)
  let XY(x) = (y0 + y1) / 2 - x * 140
  ln((x0, XY(0)), (x1, XY(0)), stroke: st(ink, 0.5pt, dash: "dashed"))
  // 多条参考轨迹，出口偏差随 λ 比变化
  let ratios = (0.2, 0.5, 0.8, 1.0, 1.2, 1.5, 2.0, 2.5)
  for j in range(0, ratios.len()) {
    let off = (ratios.at(j) - 1.0) * 0.004
    let pts = ((0, 0.0), (8, -0.001), (18, -0.004 + off * 0.3), (30, -0.010 + off * 0.7),
               (40, -0.018 + off), (50, -0.026 + off * 1.4))
    curve(pts.map(p => (SX(p.at(0)), XY(p.at(1)))), stroke: st(if j == 3 { rgb("#c02020") } else { ink }, if j == 3 { 1.0pt } else { 0.5pt }))
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40]), (50, [50])) {
    ln((SX(s), y1), (SX(s), y1 - 4), stroke: 0.5pt)
    txt(SX(s), y1 + 9, l, size: 5pt)
  }
  for (v, l) in ((-0.03, [-0.03]), (-0.02, [-0.02]), (-0.01, [-0.01]), (0.0, [0.0])) {
    ln((x0, XY(v)), (x0 + 4, XY(v)), stroke: 0.5pt)
    txt(x0 - 3, XY(v), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 164, [s (cm)], size: 6pt)
  txt(8, 76, [X (cm)], size: 5.5pt, angle: -90deg)
  txt(x0 + 3, y0 + 10, [λ_B/λ_E = 0.2 … 2.5], size: 5pt, anchor: "left")
})
