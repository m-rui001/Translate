// =====================================================================
// 图 3.14 —— 被动阻尼与理想主动系统下车身加速度标准差随可用驱动功率的变化
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-14.png（807×537 px）
// 画面：横轴“每个车轮角的时间平均可用驱动功率 (W)”（0–20 W），
//   纵轴“车身加速度的标准差 σ(z_b) (m/s²)”（0.6–0.8 标注，下界略低）。
//   黑色曲线为“被动阻尼”（紧凑型车辆以 70 km/h 行驶在乡间公路上）；
//   水平线为“理想主动系统”（约 0.577 m/s²）；两线在高功率端以“改善 28%”标出差距。
// 曲线由原图逐列采样；坐标轴、刻度、引线与文字位置均按原图像素设定。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 807
#set page(width: 14cm, height: 537 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 被动阻尼曲线（原图像素坐标逐点量取）
#let curve = (
  (165, 59), (175, 78), (190, 105), (205, 132), (220, 158), (235, 179), (250, 199),
  (265, 219), (280, 236), (295, 253), (310, 269), (320, 278), (340, 297), (360, 309),
  (380, 315), (400, 332), (420, 339), (440, 340), (460, 355), (480, 364), (500, 370),
  (520, 378), (540, 380), (560, 379), (580, 376), (600, 376), (620, 378), (660, 380),
  (700, 379), (740, 378),
)

#canvas({
  draw.rect(P(0, 0), P(807, 537), fill: white, stroke: none)

  // --- 1. 坐标轴与刻度 ---
  draw.line(P(141, 9), P(141, 432), stroke: 1.1pt + c-ink)
  draw.line(P(141, 432), P(742, 432), stroke: 1.1pt + c-ink)
  // 顶部水平框线（y=26，约 0.8 处，向右延伸）
  draw.line(P(141, 26), P(720, 26), stroke: 1.0pt + c-ink)
  // x 轴刻度（0/5/10/15/20）
  for (val, xx) in (("0", 141), ("5", 290), ("10", 439), ("15", 588), ("20", 736)) {
    draw.line(P(xx, 432), P(xx, 441), stroke: 1.0pt + c-ink)
    draw.content(P(xx, 462), text(size: 13pt)[#val], anchor: "center")
  }
  // y 轴刻度与标签 0.6 / 0.7 / 0.8（对应 y=346/186/26）
  for (val, yy) in (("0.6", 346), ("0.7", 186), ("0.8", 26)) {
    draw.line(P(132, yy), P(141, yy), stroke: 1.0pt + c-ink)
    draw.content(P(124, yy), text(size: 13pt)[#val], anchor: "east")
  }

  // --- 2. 理想主动系统水平参考线 ---
  draw.line(P(141, 382), P(742, 382), stroke: 1.0pt + c-ink)
  // 参考线上的两撇斜线（示意理想主动系统符号）
  draw.line(P(440, 389), P(449, 375), stroke: 0.9pt + c-ink)
  draw.line(P(463, 389), P(472, 375), stroke: 0.9pt + c-ink)
  draw.content(P(268, 368), text(size: 12.5pt)[理想主动系统], anchor: "center")

  // --- 3. 被动阻尼曲线 ---
  draw.line(..curve.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)

  // --- 4. 左上空心圆点与引线 ---
  draw.circle(P(141, 22), radius: 11 * u, fill: white, stroke: 1.2pt + c-ink)
  draw.line(P(146, 30), P(243, 82), stroke: 0.9pt + c-ink)
  draw.content(P(362, 90), text(size: 12.5pt)[被动阻尼], anchor: "center")

  // --- 5. 中部工况说明 ---
  draw.content(P(497, 166), text(size: 12.5pt)[紧凑型车辆], anchor: "center")
  draw.content(P(497, 201), text(size: 12.5pt)[以 70 km/h], anchor: "center")
  draw.content(P(497, 236), text(size: 12.5pt)[行驶在], anchor: "center")
  draw.content(P(497, 271), text(size: 12.5pt)[乡间公路上], anchor: "center")

  // --- 6. 右侧“改善 28%”双向差距箭头 ---
  draw.line(P(684, 26), P(684, 360), stroke: 1.1pt + c-ink)
  draw.line(P(684, 382), P(677, 360), P(691, 360), close: true, fill: c-ink, stroke: none)
  draw.content(P(662, 195), text(size: 13pt, rotate(-90deg, reflow: true)[改善 28%]), anchor: "center")

  // --- 7. 轴标题 ---
  draw.content(
    P(28, 250),
    text(size: 12.5pt, rotate(-90deg, reflow: true)[车身加速度的标准差]),
    anchor: "center",
  )
  draw.content(
    P(56, 250),
    text(size: 12.5pt, rotate(-90deg, reflow: true)[$sigma(z_b)$（m/s#super[2]）]),
    anchor: "center",
  )
  draw.content(
    P(440, 510),
    text(size: 13pt)[每个车轮角的时间平均可用驱动功率（W）],
    anchor: "center",
  )
})
