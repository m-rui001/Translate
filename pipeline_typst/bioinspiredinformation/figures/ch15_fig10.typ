// =====================================================================
//  图 ch15_fig10 —— 两个耦合的神经形态振荡器（Oscillator 1 / 2）
//  左侧蓝色框内 Oscillator 1（f_1st = 414 Hz），右侧橙色框 Oscillator 2
//  （f_2st = 543 Hz）；中间通过 M(x,t) 膜耦合网络（C_c1/C_c2、R_c1/R_c2、R_m1/R_m2）
//  以及 A1/A2、G1/G2 节点互连；顶部 V_DD、底部地
//  原图：figures/ch15_fig10.png（685×271）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 271, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 271 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let bluec = rgb("#5b9bd5")
#let orangec = rgb("#e8a060")
#let bluef = rgb("#e8f2fc")
#let orangef = rgb("#fdf0e0")

// 电阻小矩形
#let res(x, y, w: 22, h: 9, lab: none) = {
  rect(x, y, x + w, y + h, fill: white, stroke: st(ink, 1.0pt))
  if lab != none { txt(x + w / 2, y - 5, lab, size: 6pt) }
}
// 电容
#let cap(x, y, lab: none) = {
  draw.line(P(x - 9, y), P(x + 9, y), stroke: st(ink, 1.5pt))
  draw.line(P(x - 9, y + 4), P(x + 9, y + 4), stroke: st(ink, 1.5pt))
  if lab != none { txt(x - 16, y + 2, lab, size: 6pt, anchor: "east") }
}
// 反相器三角
#let inv(x, y) = {
  draw.line(P(x, y), P(x, y + 20), P(x + 18, y + 10), close: true, fill: white, stroke: st(ink, 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 271), fill: white, stroke: none)

  // 顶部 V_DD 与底部地
  txt(330, 16, [V_DD], size: 7pt)
  draw.line(P(300, 26), P(440, 26), stroke: st(ink, 1.1pt))
  draw.line(P(340, 26), P(340, 44), stroke: st(ink, 1.0pt))
  draw.line(P(340, 44), P(320, 44), stroke: st(ink, 1.0pt))
  draw.line(P(340, 44), P(360, 44), stroke: st(ink, 1.0pt))
  // 地
  draw.line(P(310, 258), P(430, 258), stroke: st(ink, 1.1pt))
  draw.line(P(365, 246), P(365, 258), stroke: st(ink, 1.0pt))
  draw.line(P(358, 258), P(372, 258), stroke: st(ink, 1.2pt))
  draw.line(P(362, 263), P(368, 263), stroke: st(ink, 1.2pt))

  // ============ Oscillator 1 蓝色虚框 ============
  rect(110, 34, 275, 240, fill: bluef, stroke: st(bluec, 1.2pt, dash: (4pt, 3pt)), radius: 8pt)
  txt(192, 52, [振荡器 1], size: 7.5pt, fill: rgb("#2a5a8a"))
  txt(192, 234, [f#sub[第 1 次]=414Hz], size: 7pt, fill: rgb("#2a5a8a"))
  // R1、反相器 A1、G1、C1、R_01、R_01 网络
  res(130, 74, w: 12, h: 24, lab: [R₁])
  draw.line(P(136, 98), P(136, 118), stroke: st(ink, 1pt))
  inv(150, 104)
  txt(144, 130, [A1], size: 6pt)
  txt(166, 114, [G1], size: 6pt)
  // 反馈电阻 R_D1
  res(176, 74, w: 30, h: 9, lab: [R_D1])
  draw.line(P(206, 78), P(230, 78), P(230, 104), P(168, 104), stroke: st(ink, 1pt))
  // 电容 C1 / C_R1
  draw.line(P(136, 118), P(136, 150), stroke: st(ink, 1pt))
  draw.line(P(196, 114), P(196, 150), stroke: st(ink, 1pt))
  cap(136, 150, lab: [C₁])
  cap(196, 150, lab: [C_R1])
  draw.line(P(136, 154), P(136, 200), P(196, 200), stroke: st(ink, 1pt))
  // 偏置电阻 R_D1 / R_D1
  res(150, 176, w: 30, h: 8, lab: [R_D1])
  res(150, 214, w: 30, h: 8, lab: [R_D1])
  draw.line(P(196, 154), P(196, 214), stroke: st(ink, 1pt))
  // 输出节点 A1/G1 连线到中央
  draw.line(P(230, 104), P(290, 104), stroke: st(bluec, 1.2pt))
  draw.line(P(230, 150), P(290, 150), stroke: st(bluec, 1.2pt))

  // ============ Oscillator 2 橙色虚框 ============
  rect(435, 34, 600, 240, fill: orangef, stroke: st(orangec, 1.2pt, dash: (4pt, 3pt)), radius: 8pt)
  txt(517, 52, [振荡器 2], size: 7.5pt, fill: rgb("#9a5a10"))
  txt(517, 234, [f#sub[第 2 次]=543Hz], size: 7pt, fill: rgb("#9a5a10"))
  // 右对称网络
  res(556, 74, w: 12, h: 24, lab: [R₂])
  draw.line(P(562, 98), P(562, 118), stroke: st(ink, 1pt))
  inv(540, 104)
  txt(544, 130, [A2], size: 6pt)
  txt(524, 114, [G2], size: 6pt)
  res(526, 74, w: 30, h: 9, lab: [R_D2])
  draw.line(P(526, 78), P(506, 78), P(506, 104), P(540, 104), stroke: st(ink, 1pt))
  draw.line(P(562, 118), P(562, 150), stroke: st(ink, 1pt))
  draw.line(P(504, 114), P(504, 150), stroke: st(ink, 1pt))
  cap(562, 150, lab: [C₂])
  cap(504, 150, lab: [C_R2])
  draw.line(P(562, 154), P(562, 200), P(504, 200), stroke: st(ink, 1pt))
  res(516, 176, w: 30, h: 8, lab: [R_D2])
  res(516, 214, w: 30, h: 8, lab: [R_D2])
  draw.line(P(504, 154), P(504, 214), stroke: st(ink, 1pt))
  draw.line(P(470, 104), P(440, 104), stroke: st(orangec, 1.2pt))
  draw.line(P(470, 150), P(440, 150), stroke: st(orangec, 1.2pt))

  // ============ 中央耦合网络 M(x,t) ============
  rect(292, 96, 428, 196, fill: rgb("#f0f0f0"), stroke: st(rgb("#777777"), 0.7pt))
  txt(360, 86, [M(x,t)], size: 8pt)
  // 上支路 C_c1 - R_c2 - C_c2
  draw.line(P(292, 112), P(428, 112), stroke: st(ink, 1pt))
  cap(318, 112, lab: [C_c1])
  res(348, 108, w: 34, h: 8, lab: [R_c2])
  cap(402, 112, lab: [C_c2])
  // 下支路 R_m1 - R_0 - R_m2
  draw.line(P(292, 176), P(428, 176), stroke: st(ink, 1pt))
  res(302, 172, w: 28, h: 8, lab: [R_m1])
  res(344, 172, w: 28, h: 8, lab: [R_0])
  res(388, 172, w: 28, h: 8, lab: [R_m2])
  // 中间竖直电阻 R_c1
  res(354, 132, w: 10, h: 26, lab: none)
  txt(368, 146, [R_c1], size: 6pt, anchor: "west")
  // 中央 G1/G2 标注
  txt(292, 104, [G1], size: 6pt, anchor: "east")
  txt(428, 104, [G2], size: 6pt, anchor: "west")
  txt(292, 152, [A1], size: 6pt, anchor: "east")
  txt(428, 152, [A2], size: 6pt, anchor: "west")
  // 左右框到中央的横线
  draw.line(P(292, 152), P(275, 152), stroke: st(ink, 1pt))
  draw.line(P(428, 152), P(435, 152), stroke: st(ink, 1pt))
})