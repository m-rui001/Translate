// =====================================================================
// 图 3.33 —— 不同风轮质量 m_b 与刚度 k_w 组合下，输出振动标准差 σ_{z_b}
//             随归一化风载荷波动 σ_{F_w}/F_{w,0} 的变化
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-33.png（667×435 px）
// 画面：横轴 σ_{F_w}/F_{w,0}（0.04–0.14），纵轴 σ_{z_b} in m/s²（0–0.6）。
// 三条曲线（两侧浅灰、中间黑）分别对应三组 (m_b, k_w)，每条曲线上有一个方形标记：
//   左灰方块 (0.0485, 0.245)、黑方块 (0.0715, 0.32)、右灰方块 (0.102, 0.405)。
// 曲线由原图逐列采样后以折线绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 667
#set page(width: 12cm, height: 435 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#9a9a9a")
#let c-light = rgb("#8f8f8f")

// 三条曲线（原图像素坐标）
#let curve-left = (
  (100, 136), (110, 160), (120, 182), (130, 194), (140, 204), (150, 215), (160, 226),
  (170, 235), (180, 243), (190, 251), (200, 258), (210, 265), (220, 272), (230, 279),
  (240, 285), (250, 291), (260, 296), (270, 302), (280, 307), (290, 313), (300, 318),
  (315, 325),
)
#let curve-mid = (
  (182, 53), (190, 80), (200, 102), (210, 119), (220, 133), (230, 145), (240, 155),
  (250, 163), (260, 171), (270, 181), (280, 191), (290, 199), (300, 206), (310, 213),
  (320, 219), (330, 226), (340, 232), (350, 239), (360, 245), (370, 251), (380, 256),
  (390, 262), (400, 267), (410, 273), (420, 278), (430, 283), (440, 288), (450, 293),
  (460, 297), (472, 301),
)
#let curve-right = (
  (332, 14), (340, 36), (350, 55), (360, 72), (370, 79), (380, 86), (390, 93), (400, 99),
  (410, 106), (420, 112), (430, 120), (440, 128), (450, 136), (460, 143), (470, 151),
  (480, 158), (490, 165), (500, 172), (510, 179), (520, 185), (530, 191), (540, 197),
  (550, 203), (560, 209), (570, 215), (580, 220), (590, 225), (600, 230), (610, 235),
  (620, 240), (628, 244),
)

#canvas({
  draw.rect(P(0, 0), P(667, 435), fill: white, stroke: none)

  // --- 1. 坐标轴 ---
  draw.line(P(96, 339), P(632, 339), stroke: 1.1pt + c-ink)
  draw.line(P(96, 6), P(96, 339), stroke: 1.1pt + c-ink)
  // y 轴刻度与标签（0..0.6）
  for k in range(7) {
    let yy = 339 - 55 * 10 * k / 10.0
    let yy2 = 339 - 55 * k
    draw.line(P(88, yy2), P(96, yy2), stroke: 0.9pt + c-ink)
    let lab = if k == 0 { "0" } else { "0." + str(k) }
    draw.content(P(82, yy2), text(size: 11pt)[#lab], anchor: "east")
  }
  // x 轴刻度与标签（0.04..0.14）
  for (kk, lab) in ((0.04, "0.04"), (0.06, "0.06"), (0.08, "0.08"), (0.10, "0.10"), (0.12, "0.12"), (0.14, "0.14")) {
    let xx = 96 + (kk - 0.04) * 5220
    draw.line(P(xx, 339), P(xx, 347), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 362), text(size: 11pt)[#lab], anchor: "center")
  }

  // --- 2. 三条曲线 ---
  draw.line(..curve-left.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-light)
  draw.line(..curve-right.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-light)
  draw.line(..curve-mid.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)

  // --- 3. 方形标记 ---
  draw.rect(P(131, 194), P(149, 212), fill: c-gray, stroke: none)
  draw.rect(P(251, 153), P(269, 171), fill: c-ink, stroke: none)
  draw.rect(P(411, 103), P(429, 121), fill: c-gray, stroke: none)

  // --- 4. 参数文字说明 ---
  // 左侧：m_b = 340 kg, k_w = 150 N/mm
  draw.content(P(185, 272), text(size: 11pt)[$m_b = 340 "kg"$], anchor: "center")
  draw.content(P(185, 304), text(size: 11pt)[$k_w = 150 "N/mm"$], anchor: "center")
  // 中间：m_b = 290 kg, k_w = 200 N/mm
  draw.content(P(455, 207), text(size: 11pt)[$m_b = 290 "kg"$], anchor: "center")
  draw.content(P(455, 238), text(size: 11pt)[$k_w = 200 "N/mm"$], anchor: "center")
  // 右侧：m_b = 240 kg, k_w = 250 N/mm
  draw.content(P(565, 94), text(size: 11pt)[$m_b = 240 "kg"$], anchor: "center")
  draw.content(P(565, 125), text(size: 11pt)[$k_w = 250 "N/mm"$], anchor: "center")

  // --- 5. 轴标题 ---
  draw.content(
    P(24, 180),
    text(size: 12pt, rotate(-90deg, reflow: true)[$sigma_(z_b)$ in m/s#super[2]]),
    anchor: "center",
  )
  draw.content(
    P(360, 412),
    text(size: 12pt)[$sigma_(F_w) \/ F_(w,0)$],
    anchor: "center",
  )
})
