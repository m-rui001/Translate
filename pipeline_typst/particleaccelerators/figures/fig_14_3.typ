// =====================================================================
// 图 14.4  入口场形状因子 F_E(d_E) 与出口 F_S(d_S) 草图，
//           总外形 F = F_E × F_S
// 原图：fig_14_3.png（214×124 px，两栏示意图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(214, 124, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 214, 124, fill: white, stroke: none)
  // 左栏：侧视图，f(x) 与两个端面
  txt(58, 10, [SIDE], size: 6pt)
  ln((14, 96), (108, 96), stroke: 0.6pt)
  ln((14, 96), (14, 22), stroke: 0.6pt)
  arr((16, 80), (78, 80), col: rgb("#1f4fa8"), t: 0.7pt)
  arr((16, 40), (104, 40), col: rgb("#1f4fa8"), t: 0.7pt)
  txt(52, 72, [f(x)], size: 5.5pt, fill: rgb("#1f4fa8"))
  txt(56, 32, [g(x)], size: 5.5pt, fill: rgb("#1f4fa8"))
  ln((28, 22), (28, 110), stroke: st(gray, 0.4pt, dash: "dashed"))
  ln((104, 22), (104, 110), stroke: st(gray, 0.4pt, dash: "dashed"))
  txt(64, 110, [x], size: 5.5pt)
  txt(24, 110, [0], size: 5pt)
  txt(96, 110, [D], size: 5pt)
  txt(22, 22, [d_0], size: 5pt)
  // 右栏：BIS 组合
  txt(166, 10, [BIS], size: 6pt)
  ln((122, 96), (208, 96), stroke: 0.6pt)
  ln((122, 96), (122, 22), stroke: 0.6pt)
  arr((124, 74), (190, 74), col: rgb("#1f4fa8"), t: 0.7pt)
  arr((124, 42), (190, 42), col: rgb("#1f4fa8"), t: 0.7pt)
  ln((140, 26), (140, 104), stroke: st(gray, 0.4pt, dash: "dashed"))
  txt(166, 68, [f+g], size: 5.5pt)
  txt(166, 36, [f × g], size: 5.5pt)
  txt(166, 108, [x], size: 5.5pt)
})
