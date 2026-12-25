// =====================================================================
// 图 4.2 —— 能量的另一种划分：自由能/熵 与 有用能/无用能
// 原图：figures/fig_4.2.png（1117×562）
// 两个并列的“宇宙”圆：左侧 E_free energy / E_entropy，右侧 E_useful / E_useless。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1117
#let H = 562
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, ln, txt, u) = (k.P, k.circle, k.ln, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.72pt, lang: "zh", region: "cn")

#let E(x, y, sb, size: 8.56pt) = draw.content(P(x, y), anchor: "center",
  text(font: "Times New Roman", weight: "bold", size: size)[E#sub[#sb]])

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(330, 42, [宇宙中的能量……], size: 7.81pt, weight: "bold")
  txt(915, 26, [以及另一种方法来], size: 7.81pt, weight: "bold")
  txt(915, 74, [看这里！], size: 7.81pt, weight: "bold")

  // 两个圆
  circle(325, 295, 230, fill: none, stroke: st(ink, 1.2pt))
  circle(930, 285, 230, fill: none, stroke: st(ink, 1.2pt))
  txt(330, 520, [宇宙], size: 7.81pt, weight: "bold")
  txt(920, 520, [宇宙], size: 7.81pt, weight: "bold")

  // 左圆内容
  E(345, 185, [自由能])
  E(450, 365, [熵])
  txt(73, 225, [us], size: 7.81pt, weight: "bold")
  ln((105, 222), (155, 248), stroke: st(ink, 2.2pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  for (x, y) in ((170, 232), (182, 252), (195, 240), (160, 265), (195, 268)) {
    circle(x, y, 5.5, fill: ink)
  }

  // 右圆内容
  E(865, 185, [有用的])
  E(945, 365, [无用])
  for (x, y) in ((705, 228), (718, 250), (715, 240), (708, 265), (740, 268)) {
    circle(x, y, 5.5, fill: ink)
  }
})
