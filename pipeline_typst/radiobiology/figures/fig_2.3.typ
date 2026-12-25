// =====================================================================
// 图 2.3 —— 康普顿散射（光子与静止电子碰撞前后动量/能量关系）
// 原图：fig_2.3.png（617×340 px）
// 纯 CeTZ 手绘：入射/散射光子、反冲电子、角度 θ 与 Φ、能量动量公式。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 340
#let wcm = 12.5
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
// 居中文字辅助
#let T(x, y, s, size: 10pt, ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: "center")

#context canvas({
  // 白色底板固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // --- 入射光子 γ（水平向右） ---
  draw.line(P(0, 160), P(200, 160), stroke: 1.6pt)
  draw.line(P(200, 160), P(186, 153), stroke: 1.6pt)
  draw.line(P(200, 160), P(186, 167), stroke: 1.6pt)
  T(14, 148, [γ], size: 13pt, fill: rgb("#5a2a82"))

  // --- 碰撞电子 e⁻ ---
  draw.circle(P(205, 160), radius: 5 * u, fill: rgb("#7b3fa0"), stroke: none)
  T(205, 185, [e⁻], size: 11pt, fill: rgb("#5a2a82"))

  // --- 水平虚线（原光子方向） ---
  for i in range(0, 24) {
    let x0 = 215 + i * 14
    draw.line(P(x0, 160), P(x0 + 8, 160), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  }

  // --- 散射光子 γ' ---
  draw.line(P(205, 160), P(345, 62), stroke: 1.8pt, fill: rgb("#5a2a82"))
  draw.line(P(345, 62), P(329, 64), stroke: 1.8pt)
  draw.line(P(345, 62), P(340, 77), stroke: 1.8pt)
  T(315, 82, [γ′], size: 13pt, fill: rgb("#5a2a82"))

  // --- 散射角 θ ---
  draw.arc(P(205, 160), start: 0deg, stop: 36deg, radius: 40 * u, stroke: 1.2pt)
  T(285, 122, [θ], size: 13pt)

  // --- 反冲电子 e⁻（斜向下） ---
  draw.line(P(205, 160), P(298, 290), stroke: 1.8pt, fill: rgb("#5a2a82"))
  draw.line(P(298, 290), P(282, 279), stroke: 1.8pt)
  draw.line(P(298, 290), P(285, 298), stroke: 1.8pt)
  draw.circle(P(288, 272), radius: 5 * u, fill: rgb("#7b3fa0"), stroke: none)
  T(262, 292, [e⁻], size: 11pt, fill: rgb("#5a2a82"))

  // --- 反冲角 Φ ---
  draw.arc(P(205, 160), start: -90deg, stop: -60deg, radius: 48 * u, stroke: 1.2pt)
  T(265, 205, [Φ], size: 13pt)

  // --- 左上：碰撞前光子 ---
  T(105, 18, [散射前的], size: 11pt, weight: "bold")
  T(95, 42, [光子：], size: 11pt)
  T(95, 70, [$E = h nu$], size: 10pt)
  T(95, 100, [$p = h/λ$], size: 10pt)

  // --- 右上：碰撞后光子 ---
  T(495, 18, [散射后的], size: 11pt, weight: "bold")
  T(485, 44, [光子：], size: 11pt)
  T(485, 72, [$E' = h nu'$], size: 10pt)
  T(485, 104, [$p' = h/λ'$], size: 10pt)

  // --- 左下：碰撞前电子 ---
  T(95, 210, [散射前的], size: 11pt, weight: "bold")
  T(100, 236, [电子：], size: 11pt)
  T(95, 265, [$E_0 = m_0 c^2$], size: 10pt)
  T(95, 293, [$p_e = 0$], size: 10pt)

  // --- 右下：碰撞后电子 ---
  T(495, 208, [散射后的], size: 11pt, weight: "bold")
  T(500, 234, [电子：], size: 11pt)
  T(500, 262, [$E_e = m c^2$], size: 10pt)
  T(510, 296, [$p'_e = 1/c sqrt(E_e^2 - E_0^2)$], size: 10pt)
})
