// =====================================================================
// 图 11.14  沿一对细胞的闭合轨道（Y_Lab vs X_Lab，10–20 MeV 五条轨道）
// 原图：fig_11_15.png（213×143 px），zpop 输出
// 红色：5 个能量下的闭合轨道；蓝色：QD/QF 四极透镜轮廓。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 143, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 143, fill: white, stroke: none)
  let x0 = 12
  let x1 = 208
  let y0 = 20
  let y1 = 128
  let X(x) = x0 + x / 0.85 * (x1 - x0)
  let Y(y) = y0 + (-y) / 0.155 * (y1 - y0)

  // QD/QF 四极轮廓（蓝）
  let blue = rgb("#2a4ac0")
  pl(((X(0.05), Y(0.0)), (X(0.16), Y(0.0)), (X(0.115), Y(-0.06)), (X(0.05), Y(-0.06))), stroke: st(blue, 0.8pt), close: true)
  pl(((X(0.21), Y(0.0)), (X(0.32), Y(0.0)), (X(0.32), Y(-0.07)), (X(0.21), Y(-0.07))), stroke: st(blue, 0.8pt), close: true)
  pl(((X(0.45), Y(0.0)), (X(0.56), Y(0.0)), (X(0.56), Y(-0.13)), (X(0.45), Y(-0.13))), stroke: st(blue, 0.8pt), close: true)
  pl(((X(0.62), Y(0.0)), (X(0.73), Y(0.0)), (X(0.73), Y(-0.03)), (X(0.70), Y(-0.03)), (X(0.70), Y(-0.12)), (X(0.62), Y(-0.12))), stroke: st(blue, 0.8pt), close: true)
  txt(X(0.12), Y(-0.075), [QD], size: 8pt)
  txt(X(0.21), Y(-0.085), [QF], size: 8pt)
  txt(X(0.47), Y(-0.145), [QD], size: 8pt)
  txt(X(0.63), Y(-0.145), [QF], size: 8pt)

  // 红线：5 个能量下的闭合轨道，随能量增大而变陡
  let red = rgb("#d02020")
  for j in range(0, 5) {
    let pts = (
      (0.0, -0.002 - 0.0008 * j), (0.06, -0.004), (0.10, -0.012 - 0.001 * j), (0.17, -0.03),
      (0.24, -0.036 - 0.002 * j), (0.32, -0.044), (0.42, -0.058 - 0.001 * j), (0.50, -0.072),
      (0.58, -0.086 - 0.004 * j), (0.66, -0.104 - 0.006 * j), (0.76, -0.126 - 0.006 * j), (0.85, -0.146 - 0.008 * j),
    )
    curve(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(red, 0.7pt))
  }
  txt(X(0.30), Y(-0.018), [20 MeV], size: 6.5pt)
  txt(X(0.34), Y(-0.063), [10 MeV], size: 6.5pt)

  // 轴
  ln((x0, y0), (x0, y1), stroke: 0.6pt)
  ln((x0, y0), (x1, y0), stroke: 0.6pt)
  txt(x0, 8, [Y_Lab (m) 随 X_Lab (m) 变化], size: 6.5pt, anchor: "left")
  for (x, l) in ((0.0, [0.0]), (0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (0.8, [0.8])) {
    ln((X(x), y0), (X(x), y0 + 3), stroke: 0.5pt)
    txt(X(x), y0 - 7, l, size: 5.5pt)
  }
  for (y, l) in ((0.0, [0.0]), (-0.02, [-0.02]), (-0.04, [-0.04]), (-0.06, [-0.06]), (-0.08, [-0.08]), (-0.10, [-0.1]), (-0.12, [-0.12]), (-0.14, [-0.14])) {
    ln((x0, Y(y)), (x0 + 3, Y(y)), stroke: 0.5pt)
    txt(x0 - 2, Y(y), l, size: 5.5pt, anchor: "right")
  }
})
