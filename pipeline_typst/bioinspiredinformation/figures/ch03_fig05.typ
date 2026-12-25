// =====================================================================
//  图 ch03_fig05 —— 双极性阻变 I–V 特性：SET、RESET 与 Electro-forming 曲线
//  原图：figures/ch03_fig05.png（685×712），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 712, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 712 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let blue = rgb("#1f3f9f")

#context canvas({
  draw.rect(P(0, 0), P(W, 712), fill: white, stroke: none)

  let ax0 = 112
  let ax1 = 672
  let ay0 = 18
  let ay1 = 568
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.2pt))
  let X(v) = ax0 + (ax1 - ax0) * (v + 1.2) / 3.7
  let Y(c) = ay1 - (ay1 - ay0) * (c + 5.2) / 15.7

  // 坐标刻度
  for v in (-1, 0, 1, 2) {
    let xx = if v == -1 { ax0 + 22 } else { X(v) }
    ln((xx, ay1), (xx, ay1 + 10), stroke: st(ink, 1.1pt))
    txt(xx, ay1 + 30, str(v), size: 15pt)
  }
  for c in (-4, -2, 0, 2, 4, 6, 8, 10) {
    ln((ax0, Y(c)), (ax0 + 10, Y(c)), stroke: st(ink, 1.1pt))
    txt(ax0 - 18, Y(c), str(c), size: 15pt)
  }
  txt(28, (ay0 + ay1) / 2, [电流（mA）], size: 16pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 72, [电压（V）], size: 16pt)

  // ---------------- Electro-forming（灰色） ----------------
  let ef = ((0.0, 0.0), (0.2, 0.02), (0.45, 0.05), (0.75, 0.35), (1.0, 1.2), (1.2, 2.4), (1.38, 4.4),
    (1.55, 8.6), (1.72, 9.9), (1.78, 10.0), (2.45, 10.0), (2.45, 0.0), (0.0, 0.0))
  draw.line(..ef.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#8a8a8a"), 2.2pt))

  // ---------------- 负偏压分支（SET 之后 LRS） ----------------
  let neg1 = ((-0.95, -5.0), (-0.9, -4.5), (-0.8, -3.6), (-0.72, -2.6), (-0.62, -1.6), (-0.52, -0.8), (-0.42, -0.3), (-0.3, -0.08), (-0.15, 0.0), (0.0, 0.01))
  let neg2 = ((-0.95, -4.7), (-0.88, -4.0), (-0.78, -2.9), (-0.68, -1.9), (-0.58, -1.2), (-0.48, -0.55), (-0.38, -0.2), (-0.28, -0.05), (-0.15, 0.0))
  draw.catmull(..neg1.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#4a4a4a"), 1.8pt))
  draw.catmull(..neg2.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#3a3a3a"), 1.8pt))

  // ---------------- 正偏压：HRS -> SET 分支 ----------------
  let hrs = ((0.0, 0.0), (0.2, 0.02), (0.45, 0.1), (0.7, 0.4), (0.9, 0.95), (1.05, 1.7), (1.2, 2.8),
    (1.32, 4.0), (1.42, 5.1), (1.5, 6.0))
  draw.catmull(..hrs.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#111111"), 2.4pt))
  // LRS -> RESET 分支（先升到峰、下凹再回升）
  let lrs = ((0.02, 0.02), (0.18, 0.1), (0.32, 0.35), (0.48, 1.0), (0.6, 1.9), (0.7, 3.0), (0.78, 4.1),
    (0.82, 4.35), (0.88, 3.7), (0.95, 3.15), (1.04, 3.05), (1.12, 3.35), (1.18, 3.15), (1.28, 3.6),
    (1.38, 4.4), (1.5, 5.0))
  draw.catmull(..lrs.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#111111"), 2.4pt))

  // ---------------- 标注 ----------------
  txt(138, 380, [置位], size: 16pt, fill: blue, weight: "bold")
  // 蓝色弯箭头（向右上弯）
  draw.catmull(P(170, 396), P(186, 390), P(190, 376), P(186, 364), stroke: st(blue, 3.0pt), mark: (end: "stealth", scale: 0.5, fill: blue))
  txt(336, 212, [复位], size: 16pt, fill: red, weight: "bold")
  // 红色弯箭头
  draw.catmull(P(346, 246), P(372, 244), P(394, 232), P(416, 212), stroke: st(red, 3.0pt), mark: (end: "stealth", scale: 0.5, fill: red))
  txt(552, 438, [电铸], size: 16pt, fill: rgb("#8a8a8a"), weight: "bold")
})
