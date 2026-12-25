// =====================================================================
// 图 12.74  最终电子位置（方形）与角度（空心圆），左轴；相对自旋旋转角误差，
//            右轴；横轴为步长（E_Y、B_Z 保持理论恒定值）
// 原图：fig_12_68.png（326×231 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 231, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#let sq(cx, cy, r, col) = { rect(cx - r, cy - r, cx + r, cy + r, fill: col, stroke: none) }

#context canvas({
  rect(0, 0, 326, 231, fill: white, stroke: none)
  let x0 = 34
  let x1 = 302
  let y0 = 14
  let y1 = 200
  let LSTEP(s) = x0 + (calc.log(s, base: 10) - calc.log(1, base: 10)) / 2 * (x1 - x0)
  let YL(v) = y1 - (v + 0.02) / 0.14 * (y1 - y0)
  let YR(v) = y1 - (v + 0.5) / 5.5 * (y1 - y0)

  // 位置偏差（红方块）、角度偏差（蓝圆）、自旋误差（绿线）
  let steps = (1, 1.5, 2, 3, 4, 6, 8, 10, 15, 20, 30, 50, 70, 100)
  let pos = (-0.008, -0.010, -0.012, -0.016, -0.021, -0.031, -0.042, -0.052, -0.073, -0.090, -0.106, -0.118, -0.122, -0.124)
  let ang = (-0.004, -0.006, -0.008, -0.011, -0.015, -0.022, -0.029, -0.036, -0.048, -0.056, -0.062, -0.065, -0.066, -0.067)
  let serr = (0.4, 0.6, 0.8, 1.1, 1.5, 2.2, 2.8, 3.3, 4.0, 4.3, 4.5, 4.6, 4.65, 4.68)
  for i in range(0, steps.len()) {
    let xx = LSTEP(steps.at(i))
    sq(xx, YL(pos.at(i)), 3, rgb("#c02020"))
    circle(xx, YL(ang.at(i)), 3, fill: white, stroke: st(rgb("#1f4fa8"), 0.8pt))
  }
  let serr_pts = ()
  for i in range(0, steps.len()) {
    serr_pts.push((LSTEP(steps.at(i)), YR(serr.at(i))))
  }
  curve(serr_pts, stroke: st(rgb("#2a8a3a"), 0.9pt))
  for i in range(0, steps.len()) {
    circle(LSTEP(steps.at(i)), YR(serr.at(i)), 1.6, fill: rgb("#2a8a3a"), stroke: none)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((1, [1]), (2, [2]), (5, [5]), (10, [10]), (20, [20]), (50, [50]), (100, [100])) {
    ln((LSTEP(s), y1), (LSTEP(s), y1 - 4), stroke: 0.5pt)
    txt(LSTEP(s), y1 + 9, l, size: 5pt)
  }
  for (v, l) in ((-0.12, [-0.12]), (-0.08, [-0.08]), (-0.04, [-0.04]), (0.0, [0.0])) {
    ln((x0, YL(v)), (x0 + 4, YL(v)), stroke: 0.5pt)
    txt(x0 - 3, YL(v), l, size: 5pt, anchor: "right")
  }
  for (v, l) in ((0, [0]), (2, [2]), (4, [4])) {
    ln((x1, YR(v)), (x1 - 4, YR(v)), stroke: 0.5pt)
    txt(x1 + 3, YR(v), l, size: 5pt, anchor: "left")
  }
  txt((x0 + x1) / 2, 226, [步长], size: 6pt)
  txt(8, 105, [位置 (cm), 角度 (mrad)], size: 5pt, angle: -90deg)
  txt(318, 105, [自旋误差 (deg.)], size: 5pt, angle: -90deg)
  txt(x0 + 50, y0 + 14, [位置], size: 5pt, fill: rgb("#c02020"), anchor: "left")
  txt(x0 + 50, y0 + 28, [角度], size: 5pt, fill: rgb("#1f4fa8"), anchor: "left")
  txt(x0 + 50, y0 + 42, [自旋误差], size: 5pt, fill: rgb("#2a8a3a"), anchor: "left")
})
