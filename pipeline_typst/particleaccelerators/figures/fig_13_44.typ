// =====================================================================
// 图 13.23  GANIL/GANIL HRS-DESIR 质量分离器终聚焦处中心动量的水平相空间，
//            随 pcos 参数的高阶像差优化（散点云，按 pcos 着色）
// 原图：fig_13_44.png（284×201 px，gnuplot 散点图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(284, 201, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.8pt, lang: "en")

#context canvas({
  rect(0, 0, 284, 201, fill: white, stroke: none)
  // 标题
  txt(142, 6, [GANIL/GANIL HRS-DESIR 质量分离器], size: 5pt)
  txt(142, 14, [水平相空间 在 最终 焦平面], size: 5pt)
  txt(142, 22, [3-momenta 带 中心动量 = 100?], size: 4pt)
  let x0 = 26
  let x1 = 206
  let y0 = 30
  let y1 = 166
  let X(y) = x0 + (y + 0.02) / 0.12 * (x1 - x0)
  let Y(yp) = y1 - (yp + 4) / 10 * (y1 - y0)
  rect(x0, y0, x1, y1, fill: none, stroke: st(ink, 0.5pt))
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(gray, 0.3pt, dash: "dashed"))
  ln((X(0), y0), (X(0), y1), stroke: st(gray, 0.3pt, dash: "dashed"))
  for (y, l) in ((-0.02, [-0.02]), (0.0, [0]), (0.02, [0.02]), (0.04, [0.04]), (0.06, [0.06]), (0.08, [0.08]), (0.10, [0.1])) {
    ln((X(y), y1), (X(y), y1 - 3), stroke: 0.4pt)
    txt(X(y), y1 + 8, l, size: 4.2pt)
  }
  for (yp, l) in ((-4, [-4]), (-2, [-2]), (0, [0]), (2, [2]), (4, [4]), (6, [6])) {
    ln((x0, Y(yp)), (x0 + 3, Y(yp)), stroke: 0.4pt)
    txt(x0 - 2, Y(yp), l, size: 4.2pt, anchor: "right")
  }
  // 按 pcos 值着色的多条散点云：pcos 越大越接近理论 C 形曲线
  let cols = (rgb("#6a3a1a"), rgb("#c02020"), rgb("#e0a000"), rgb("#2a9a3a"), rgb("#1aa8c0"), rgb("#1f4fa8"), rgb("#7030a0"), rgb("#c040a0"))
  let pc = (0, 11, 21, 33, 43, 57, 71, 85)
  for j in range(0, 8) {
    let spread = 0.9 - j * 0.10
    let phase = j * 0.7
    for i in range(0, 90) {
      let t = i / 89
      let y = if t < 0.57 {
        // 上支：从 (-0.01, -3) 上升到 (0.09, 4.8)
        let u = t / 0.57
        -0.012 + 0.092 * u + 0.02 * calc.sin(u * calc.pi)
      } else {
        // 下支：从右侧回卷
        let u = (t - 0.57) / 0.43
        0.085 - 0.085 * u + 0.012 * calc.sin(u * calc.pi)
      }
      let yp_base = if t < 0.57 {
        let u = t / 0.57
        -3.0 + 7.9 * u - 0.4 * calc.sin(u * 4)
      } else {
        let u = (t - 0.57) / 0.43
        4.5 - 6.2 * calc.sin(u * calc.pi * 0.62)
      }
      let noise = (calc.sin(i * 2.3 + phase) + calc.sin(i * 1.1 + j)) * 0.5 * spread
      let px = X(calc.clamp(y + noise * 0.004, -0.018, 0.105))
      let py = Y(calc.clamp(yp_base + noise * 1.5, -3.8, 5.6))
      circle(px, py, 0.9, fill: cols.at(j), stroke: none)
    }
  }
  // 图例
  for j in range(0, 8) {
    txt(x1 + 4, 38 + j * 10, [pcos=] + str(pc.at(j)), size: 4.2pt, fill: cols.at(j), anchor: "left")
  }
  txt((x0 + x1) / 2, 190, [Y (cm)], size: 5pt)
  txt(8, 96, [Y' (mrad)], size: 5pt, angle: -90deg)
})
