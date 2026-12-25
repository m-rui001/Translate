// =====================================================================
// 图 3.12 —— 位错屏蔽与晶界屏蔽模型及 GPA 应变分布
// 原图：figures/fig_3_12.png（1028×360）—— 此处按 1028×360 比例绘制
// (a) 位错屏蔽 k = K + Σ K_dish,i；(b) 叠加晶界屏蔽 k = K + Σ K_dish,i + Σ K_gb,i；
// (c)(d) σ_z GPA 分布（800 MPa 至 0 MPa），标尺 10 nm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1028
#let H = 360
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

// “⊥” 位错符号（可旋转）
#let perp(x, y, rot: -60deg, s: 8) = {
  draw.line(P(x, y), P(x + s * calc.sin(rot), y + s * calc.cos(rot)), stroke: black + 1.6pt)
  draw.line(P(x - s * 0.7 * calc.cos(rot), y + s * 0.7 * calc.sin(rot)),
            P(x + s * 0.7 * calc.cos(rot), y - s * 0.7 * calc.sin(rot)), stroke: black + 1.6pt)
}

// 灰度 GPA 图（对角/水平暗带与亮区；矢量示意近似）
#let gpa-panel(x0, y0, x1, y1, band-y, theta-txt, theta-x, theta-y, band-diag: true) = {
  rect(x0, y0, x1, y1, fill: rgb("#8e8e8e"), stroke: black + 1.0pt)
  // 暗带（σ_z 高值区）
  if band-diag {
    ln(((x0, band-y), (x1, band-y - 34), (x1, band-y - 12), (x0, band-y + 12)), close: true, fill: rgb("#2e2e2e"), stroke: none)
  } else {
    rect(x0, band-y - 6, x1, band-y + 4, fill: rgb("#2e2e2e"), stroke: none)
  }
  // 下部暗斑
  ell((x0 + x1) / 2 - 12, y1 - 36, 22, 20, fill: rgb("#3a3a3a"), stroke: none)
  ell((x0 + x1) / 2 + 26, y1 - 30, 18, 16, fill: rgb("#555555"), stroke: none)
  // 亮区（负 σ_z）
  ell((x0 + x1) / 2 + 8, band-y + 28, 24, 18, fill: rgb("#c4c4c4"), stroke: none)
  // 白色切线
  draw.line(P(x0 + 6, band-y + 4), P(x1 - 34, band-y - 10), stroke: white + 1.6pt)
  // 角度标注
  txt(theta-x, theta-y, theta-txt, size: 5.0pt, fill: white)
  // 标尺 10 nm
  draw.line(P(x0 + 8, y1 - 18), P(x0 + 62, y1 - 18), stroke: white + 1.8pt)
  txt(x0 + 35, y1 - 32, [10 nm], size: 5.0pt, fill: white)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) 位错屏蔽 ===================
  txt(8, 18, [(a)], size: 7.2pt, anchor: "west")
  rect(28, 10, 412, 290, fill: rgb("#e6e6e6"), stroke: none)
  // 顶部/底部 K 箭头
  draw.line(P(224, 36), P(224, 8), stroke: black + 2.6pt)
  ln(((224, 4), (214, 18), (234, 18)), fill: black, stroke: none)
  txt(238, 22, [$K$], size: 7.7pt)
  draw.line(P(224, 292), P(224, 318), stroke: black + 2.6pt)
  ln(((224, 324), (214, 310), (234, 310)), fill: black, stroke: none)
  // 滑移面与位错壁
  draw.line(P(60, 62), P(332, 250), stroke: black + 1.4pt)
  draw.line(P(318, 240), P(340, 252), stroke: black + 1.4pt)
  // 滑移面右侧晶界（台阶）
  ln(((332, 250), (412, 250), (412, 262), (332, 262), (322, 250)), close: true, fill: rgb("#2a2a2a"), stroke: none)
  ln(((332, 250), (318, 238), (400, 238), (412, 250)), close: true, fill: rgb("#f4f4f4"), stroke: black + 1.0pt)
  // 位错符号与标注
  perp(92, 84, rot: -60deg)
  perp(130, 112, rot: -60deg)
  perp(180, 140, rot: -60deg)
  perp(238, 184, rot: -60deg)
  perp(286, 218, rot: -60deg)
  txt(55, 120, [$b_i$], size: 6.1pt)
  txt(108, 180, [$r_i$], size: 6.1pt)
  txt(248, 252, [$theta_i$], size: 6.1pt)
  // 屏蔽文字
  txt(316, 74, [位错屏蔽], size: 6.1pt)
  txt(316, 100, [$sum_i^(n_("diso")) K_("dislo",i)$], size: 5.8pt)
  // 底部公式
  txt(206, 278, [$k = K + sum_i^(n_("diso")) K_("dislo",i)$], size: 6.1pt)

  // =================== (b) 晶界屏蔽 ===================
  txt(456, 18, [(b)], size: 7.2pt, anchor: "west")
  rect(476, 10, 860, 290, fill: rgb("#e6e6e6"), stroke: none)
  draw.line(P(672, 36), P(672, 8), stroke: black + 2.6pt)
  ln(((672, 4), (662, 18), (682, 18)), fill: black, stroke: none)
  txt(686, 22, [$K$], size: 7.7pt)
  draw.line(P(672, 292), P(672, 318), stroke: black + 2.6pt)
  ln(((672, 324), (662, 310), (682, 310)), fill: black, stroke: none)
  // 晶界（水平线）
  draw.line(P(476, 112), P(860, 112), stroke: black + 1.8pt)
  txt(715, 160, [（晶界）], size: 5.5pt, anchor: "west")
  // 晶界上的晶格/台阶形
  for k in range(0, 8) {
    draw.line(P(490 + k * 45, 112), P(496 + k * 45, 104), stroke: black + 1.2pt)
    draw.line(P(496 + k * 45, 104), P(506 + k * 45, 104), stroke: black + 1.2pt)
  }
  // 位错滑移面
  draw.line(P(505, 112), P(700, 238), stroke: black + 1.4pt)
  draw.line(P(688, 228), P(708, 240), stroke: black + 1.4pt)
  // b_i 圆圈
  circ(506, 110, 16, fill: none, stroke: rgb("#2a4aa0") + 1.4pt)
  txt(480, 88, [$b_i$], size: 6.1pt)
  perp(560, 136, rot: -60deg)
  perp(624, 172, rot: -60deg)
  perp(690, 206, rot: -60deg)
  txt(640, 150, [$r_("gb",i)$], size: 6.1pt)
  txt(716, 240, [$theta_i$], size: 6.1pt)
  // 晶界屏蔽文字
  txt(650, 56, [晶界屏蔽], size: 6.1pt)
  txt(650, 82, [$sum_i^(n_("gb")) K_("gb",i)$], size: 5.8pt)
  // 台阶
  ln(((700, 238), (786, 238), (786, 250), (700, 250), (690, 238)), close: true, fill: rgb("#2a2a2a"), stroke: none)
  ln(((700, 238), (688, 226), (776, 226), (786, 238)), close: true, fill: rgb("#f4f4f4"), stroke: black + 1.0pt)
  txt(662, 278, [$k = K + sum_i^(n_("diso")) K_("dislo",i) + sum_i^(n_("gb")) K_("gb",i)$], size: 5.5pt)

  // =================== (c) GPA 图 1 ===================
  gpa-panel(790, 10, 908, 300, 132, "-0.5°", 800, 40, band-diag: true)
  txt(796, 26, [(c)], size: 6.6pt)
  txt(900, 82, [▷], size: 5.5pt)

  // =================== (d) GPA 图 2 ===================
  gpa-panel(922, 10, 1024, 300, 110, "-0.2°", 968, 32, band-diag: false)
  txt(928, 26, [(d)], size: 6.6pt)
  // 色标
  rect(930, 138, 968, 268, fill: rgb("#f4f4f4"), stroke: rgb("#cccccc") + 0.8pt)
  // 竖条色标（深→浅）
  rect(942, 158, 952, 250, fill: rgb("#444444"), stroke: black + 0.6pt)
  rect(942, 158, 952, 188, fill: rgb("#2a2a2a"), stroke: none)
  rect(942, 220, 952, 250, fill: rgb("#8a8a8a"), stroke: none)
  txt(955, 152, [800 MPa], size: 3.9pt)
  txt(957, 205, [$sigma_z$], size: 4.4pt)
  txt(955, 258, [0 MPa], size: 3.9pt)
})
