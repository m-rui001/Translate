// =====================================================================
// 图 9.12 —— 临界热流密度与加热器尺寸的关系（小表面单射流与大加热器）
// 原图：figures/fig09-12.png（1698×1144）
// 说明：横轴为加热器尺寸 L/λ_d1，纵轴为 q_max/q_max,z（原文曲线为紫色）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1698
#let H = 1144
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.8pt, lang: "zh", region: "cn")

#let purple = rgb("#5a2d82")
#let X0 = 150.0
#let X1 = 1610.0
#let Y0 = 85.0
#let Y1 = 1000.0
#let px(v) = X0 + v * (X1 - X0) / 14.8
#let py(v) = Y1 - v * (Y1 - Y0) / 0.30

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  rect(X0, Y0, X1, Y1, stroke: st(ink, 1.2pt))

  // ---- 坐标刻度 ----
  for v in range(0, 15, step: 2) {
    let x = px(v)
    pl(((x, Y1), (x, Y1 - 14)), stroke: st(ink, 1.0pt))
    pl(((x, Y0), (x, Y0 + 14)), stroke: st(ink, 1.0pt))
    txt(x, Y1 + 28, str(v), size: 6.4pt)
  }
  for i in range(0, 7) {
    let v = i * 0.05
    let y = py(v)
    pl(((X0, y), (X0 + 14, y)), stroke: st(ink, 1.0pt))
    pl(((X1, y), (X1 - 14, y)), stroke: st(ink, 1.0pt))
    txt(X0 - 8, y, if v == 0 { [0] } else { str(v) }, size: 6.4pt, anchor: "east")
  }
  // 纵轴标题
  txt(X0 - 72, (Y0 + Y1) / 2, rotate(-90deg, reflow: true)[$q_"max" \/ q_"max,z"$], size: 7pt)
  // 横轴标题
  txt((X0 + X1) / 2, Y1 + 88, [以波长计加热器尺寸 $L \/ lambda_(d 1)$], size: 7.2pt)

  // ---- 曲线 ----
  let fine = ()
  for i in range(0, 60) {
    let v = 0.30 + i * 0.04
    let yv = 0.30 * calc.pow(0.35 / v, 0.73) * (1 - 0.15 * (v / 3.0))
    fine.push((px(v), py(calc.max(yv, 0.04))))
  }
  curve(fine, stroke: st(purple, 1.1pt))
  // 水平渐近线与虚线段
  pl(((px(1.8), py(0.145)), (px(4.7), py(0.145))), stroke: st(purple, 0.9pt, dash: (6pt, 4pt)))
  pl(((px(4.7), py(0.145)), (px(14.4), py(0.145))), stroke: st(purple, 1.1pt))
  pl(((px(3.0), py(0.30)), (px(3.0), py(0.04))), stroke: st(ink, 0.7pt, dash: (5pt, 4pt)))

  // ---- 实验数据点（空心圆） ----
  for (v, q) in ((0.5, 0.295), (0.45, 0.26), (0.5, 0.21), (0.35, 0.17), (0.55, 0.17),
    (0.6, 0.15), (0.65, 0.13), (0.7, 0.09), (0.85, 0.08), (1.0, 0.115), (1.1, 0.10),
    (1.4, 0.07), (1.8, 0.075), (1.9, 0.08), (2.8, 0.07), (3.4, 0.14), (3.6, 0.12),
    (3.8, 0.12), (5.2, 0.165), (5.6, 0.145), (5.9, 0.10), (6.3, 0.155), (6.9, 0.11),
    (7.2, 0.105), (7.6, 0.095), (8.8, 0.12), (9.9, 0.115), (12.0, 0.115),
    (14.3, 0.145), (14.5, 0.12)) {
    draw.circle(P(px(v), py(q)), radius: 9 * u, fill: white, stroke: st(ink, 1.2pt))
  }

  // ---- 文字与引线 ----
  txt(px(4.8), 140, [一个射流在较小表面上的], size: 5.8pt)
  txt(px(4.8), 185, [流体动力学预测，], size: 5.8pt)
  txt(px(4.8), 230, [不同尺寸，式 (9.17)], size: 5.8pt)
  arr((px(2.35), 210), (px(0.55), 225), t: 0.8pt, scale: 0.5)
  txt(px(9.6), 465, [大加热器], size: 5.8pt)
  txt(px(9.6), 510, [式 (9.11)], size: 5.8pt)
  arr((px(8.7), 535), (px(7.0), 545), t: 0.8pt, scale: 0.5)
  txt(px(6.2), 760, [四位研究者、八种流体数据，], size: 5.8pt)
  txt(px(6.2), 810, [包括重力达], size: 5.8pt)
  txt(px(6.2), 860, [$17.5 times g_"earth"$ 的离心研究], size: 5.8pt)
})
