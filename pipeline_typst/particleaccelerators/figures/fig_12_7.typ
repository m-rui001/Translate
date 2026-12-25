// =====================================================================
// 图 12.8  粒子 1 在 M(x1,y1,z1) 处飞行中衰变，粒子 2 以 (θ, φ) 射出
// 原图：fig_12_7.png（213×145 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 145, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 145, fill: white, stroke: none)
  // 坐标轴
  ln((14, 12), (14, 134), stroke: st(ink, 0.7pt))
  ln((14, 126), (206, 126), stroke: st(ink, 0.7pt))
  ln((14, 126), (52, 140), stroke: st(ink, 0.5pt, dash: "dashed"))
  txt(6, 12, [y], size: 7pt)
  txt(206, 132, [x], size: 7pt)
  txt(46, 142, [z], size: 7pt)
  // 粒子 1 的飞行线（虚线，带箭头）
  ln((16, 100), (128, 60), stroke: st(ink, 0.8pt, dash: "dashed"))
  arr((40, 90), (70, 80), col: ink, t: 0.7pt)
  txt(38, 82, [p], size: 7pt)
  txt(42, 74, [1], size: 5pt)
  // 衰变点 M
  circle(128, 60, 3, fill: ink, stroke: none)
  txt(124, 48, [M(x], size: 6pt, anchor: "left")
  txt(150, 48, [1], size: 4.5pt)
  // 粒子 2 的出射方向（实线）
  ln((128, 60), (190, 28), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(186, 16, [p], size: 7pt)
  txt(190, 22, [2], size: 5pt)
  // 投影到 x-y 平面
  ln((128, 60), (162, 78), stroke: st(ink, 0.5pt, dash: "dashed"))
  curve(((162, 78), (168, 70), (172, 62), (174, 54)), stroke: st(ink, 0.5pt, dash: "dashed"))
  ln((174, 54), (190, 28), stroke: st(ink, 0.5pt, dash: "dashed"))
  // 角度 θ 与 φ 及标注
  txt(156, 50, [θ], size: 7pt)
  txt(196, 44, [θ], size: 7pt)
  txt(172, 86, [φ], size: 7pt)
  txt(60, 130, [x], size: 7pt)
  txt(24, 132, [y], size: 7pt)
  txt(34, 92, [x], size: 6pt)
  txt(34, 100, [1], size: 4.5pt)
  txt(34, 108, [y], size: 6pt)
  txt(34, 116, [1], size: 4.5pt)
})
