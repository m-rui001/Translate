// =====================================================================
// 图 4.45 —— Triton X-100 体系电导率–温度曲线（a）与相高分数组成（b）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_45.png（1061×474 px）
//
// 面板 a：升温/降温过程归一化电导率曲线、2φ/3φ 相区示意框与箭头；
// 面板 b：7 根堆叠柱（blue = aq、gray = mi、yellow = org）及竖直 “continuous” 标注。
// 坐标框、刻度、柱高、相区液滴与文字位置均按原图像素实测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1061
#set page(width: W * 1cm, height: 474 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en", fill: black)

#let P(x, y) = (x * u, -y * u)

// 颜色（原图取色）
#let c-blk = rgb("#221F20")
#let c-yel = rgb("#FDBD29")
#let c-blu = rgb("#18AEE4")
#let c-gry = rgb("#BBBDC0")
#let c-dgry = rgb("#6D6E70")
#let c-lgry = rgb("#939597")
#let c-grid = rgb("#BDBDBD")

// 圆形标记
#let dot(x, y, c, r: 4.6) = {
  draw.circle(P(x, y), radius: r * u, fill: c, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1061, 474), fill: white, stroke: none)

  // ===================================================================
  // 面板 a：归一化电导率 vs 温度
  // ===================================================================
  // 坐标系：x 79..409.5 ↔ 80..100 °C（16.5 px/°C）；y 383.5..79.5 ↔ 0..1.0（304 px/单位）
  let X(T) = 79 + (T - 80) * 16.5
  let Y(v) = 383.5 - v * 304
  // 网格（0.2 主刻度）
  for v in (0.2, 0.4, 0.6, 0.8) {
    draw.line(P(79, Y(v)), P(409.5, Y(v)), stroke: (paint: c-grid, thickness: 0.8pt))
  }
  // 两条略倾斜的灰色虚线（相转变边界）
  draw.line(P(204, 82), P(226, 380), stroke: (paint: c-lgry, thickness: 1.2pt, dash: (4pt, 4pt)))
  draw.line(P(228, 82), P(239, 380), stroke: (paint: c-lgry, thickness: 1.2pt, dash: (4pt, 4pt)))
  // 坐标框
  draw.rect(P(79, 79), P(409.5, 383.5), fill: none, stroke: (paint: c-blk, thickness: 1.2pt))

  // 升温（浅灰圆点）：低温平台 → 爬升 → 跃变 → 低平台
  let heat = (
    (80.2, 0.74), (81.3, 0.745), (82.3, 0.76), (84.0, 0.755), (85.2, 0.765),
    (86.1, 0.78), (86.7, 0.81), (87.2, 0.92), (88.2, 0.97), (89.2, 1.00),
    (90.0, 0.26), (90.7, 0.03), (91.9, 0.03), (93.0, 0.03), (94.2, 0.03), (95.5, 0.03),
  )
  let cool = (
    (80.5, 0.765), (81.5, 0.77), (82.5, 0.772), (83.5, 0.776), (84.5, 0.78),
    (85.6, 0.80), (86.5, 0.85), (87.2, 0.90), (88.0, 0.955), (89.5, 0.03),
    (90.5, 0.03), (91.6, 0.03), (92.8, 0.03), (94.0, 0.03), (95.3, 0.03),
  )
  // 连线（浅灰、深灰）
  draw.line(..heat.map(((t, v)) => P(X(t), Y(v))), stroke: (paint: c-lgry, thickness: 1.4pt))
  draw.line(..cool.map(((t, v)) => P(X(t), Y(v))), stroke: (paint: c-dgry, thickness: 1.4pt))
  for (t, v) in heat { dot(X(t), Y(v), c-lgry) }
  for (t, v) in cool { dot(X(t), Y(v), c-dgry) }

  // ---- 2φ / 3φ 相区示意框 --------------------------------------------
  // 2φ 框（蓝底 + 5 个黄色液滴）
  draw.rect(P(94, 211), P(162, 282), radius: 6 * u, fill: c-blu, stroke: none)
  for (cx, cy, r) in ((106, 225, 6), (143, 225, 6), (124, 248, 7.5), (116, 270, 8.5), (146, 265, 12)) {
    draw.circle(P(cx, cy), radius: r * u, fill: c-yel, stroke: none)
  }
  // 3φ 框 1（黄底 + 白色/蓝色液滴）
  draw.rect(P(245, 211), P(316, 282), radius: 6 * u, fill: c-yel, stroke: none)
  for (cx, cy, r) in ((258, 266, 4.5), (290, 224, 7.5)) {
    draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: none)
  }
  for (cx, cy, r) in ((258, 223, 4.5), (276, 248, 7), (298, 264, 11.5)) {
    draw.circle(P(cx, cy), radius: r * u, fill: c-blu, stroke: none)
  }
  // 3φ 框 2（黄底 + 白色大液滴（内含蓝色小滴）+ 零散液滴）
  draw.rect(P(332, 211), P(403, 282), radius: 6 * u, fill: c-yel, stroke: none)
  draw.circle(P(373, 243), radius: 25 * u, fill: white, stroke: none)
  for (cx, cy, r) in ((346, 223, 5), (343, 272, 5), (355, 243, 6), (374, 231, 5.5), (380, 252, 9)) {
    draw.circle(P(cx, cy), radius: r * u, fill: c-blu, stroke: none)
  }
  draw.circle(P(393, 272), radius: 5 * u, fill: white, stroke: none)
  // 相区标注
  draw.content(P(124, 197.5), anchor: "center", text(size: 9pt)[2φ])
  draw.content(P(335.5, 197.5), anchor: "center", text(size: 9pt)[3φ])
  // 两框之间的双向箭头（上箭头向右、下箭头向左，箭头翼 ±9 px）
  draw.line(P(169, 232), P(240, 232), stroke: (paint: c-blk, thickness: 1.3pt))
  draw.line(P(240, 232), P(231, 223), stroke: (paint: c-blk, thickness: 1.3pt))
  draw.line(P(240, 232), P(231, 241), stroke: (paint: c-blk, thickness: 1.3pt))
  draw.line(P(240, 261), P(169, 261), stroke: (paint: c-blk, thickness: 1.3pt))
  draw.line(P(169, 261), P(178, 252), stroke: (paint: c-blk, thickness: 1.3pt))
  draw.line(P(169, 261), P(178, 270), stroke: (paint: c-blk, thickness: 1.3pt))

  // 右上条件框
  draw.rect(P(283, 87), P(402, 162), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.content(P(294, 102), anchor: "west", text(size: 8pt)[Triton X 100])
  draw.content(P(294, 123.5), anchor: "west", text(size: 8pt)[α = 0.5])
  draw.content(P(294, 146), anchor: "west", text(size: 8pt)[γ = 0.2])

  // 左下曲线图例（圆点 + 水平线）
  draw.rect(P(98, 309), P(201, 366), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.line(P(100, 324.5), P(136, 324.5), stroke: (paint: c-lgry, thickness: 1.0pt))
  dot(117, 324.5, c-lgry, r: 5.5)
  draw.content(P(140, 325.5), anchor: "west", text(size: 8pt)[Heating])
  draw.line(P(100, 351.5), P(138, 351.5), stroke: (paint: c-dgry, thickness: 1.0pt))
  dot(117, 351.5, c-dgry, r: 5.5)
  draw.content(P(140, 353), anchor: "west", text(size: 8pt)[Cooling])

  // 刻度：纵轴每 0.04 一内向短刻度，每 0.2 标注
  for i in range(1, 25) {
    let yy = Y(i * 0.04)
    draw.line(P(79, yy), P(84, yy), stroke: (paint: c-blk, thickness: 1.0pt))
  }
  for (v, lab) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    draw.content(P(64, Y(v)), anchor: "east", text(size: 7.5pt, lab))
  }
  // 横轴：每 1 °C 一内向短刻度（整 5 °C 略长），每 5 °C 标注
  for i in range(1, 20) {
    let xx = X(80 + i)
    let l = if calc.rem(i, 5) == 0 { 7 } else { 5 }
    draw.line(P(xx, 383.5 - l), P(xx, 383.5), stroke: (paint: c-blk, thickness: 1.0pt))
  }
  for T in (80, 85, 90, 95, 100) {
    draw.content(P(X(T), 400.5), anchor: "center", text(size: 7.5pt, str(T)))
  }
  draw.content(P(21, 231.5), anchor: "center",
    text(size: 8pt, rotate(-90deg, reflow: true)[Normalized electrical conductivity κ [-]]))
  draw.content(P(250.5, 426), anchor: "center", text(size: 8pt)[Temperature T [°C]])

  // ===================================================================
  // 面板 b：归一化相高分数堆叠柱
  // ===================================================================
  // 坐标框：x 504..1047.5，y 79.5..383.5 ↔ 1.0..0.0（304 px/单位）
  let bx0 = 504
  let bx1 = 1047.5
  let by0 = 380    // 柱底（压在下边框上）
  let by1 = 82     // 柱顶
  let Yb(v) = 383.5 - v * 304
  // 网格（0.2 主刻度，横跨整个面板）
  for v in (0.2, 0.4, 0.6, 0.8) {
    draw.line(P(505, Yb(v)), P(bx1, Yb(v)), stroke: (paint: c-grid, thickness: 0.8pt))
  }
  let bars = (
    (528, 558, 224, 182, 82),  // (x0,x1, blueTop, grayTop, yellowTop)
    (606, 635, 252, 214, 82),
    (683, 713, 267, 246, 82),
    (761, 790, 281, 242, 82),
    (839, 868, 292, 233, 82),
    (917, 946, 314, 188, 82),
    (994, 1023, 328, 181, 82),
  )
  // 三色堆叠（黄 → 灰 → 蓝）
  for (x0, x1, tb, tg, ty) in bars {
    draw.rect(P(x0, ty), P(x1, by0), fill: c-yel, stroke: none)
    draw.rect(P(x0, tg), P(x1, by0), fill: c-gry, stroke: none)
    draw.rect(P(x0, tb), P(x1, by0), fill: c-blu, stroke: none)
  }
  // 柱内竖直 “continuous” 标注：第 1–2 根位于蓝色段（y≈327），
  // 第 3–5 根位于黄色段上部（y≈137），第 6–7 根位于灰色段（y≈257.5）
  for (k, (x0, x1, tb, tg, ty)) in bars.enumerate() {
    let xc = (x0 + x1) / 2
    let yc = if k < 2 { 327 } else if k < 5 { 136.5 } else { 257.5 }
    draw.content(P(xc, yc), anchor: "center",
      text(size: 8pt, rotate(-90deg, reflow: true)[continuous]))
  }
  // 坐标框
  draw.rect(P(bx0, 79.5), P(bx1, 383.5), fill: none, stroke: (paint: c-blk, thickness: 1.2pt))
  // 左侧纵轴：内向短刻度（每 0.04）与标注（每 0.2）
  for i in range(1, 25) {
    let yy = Yb(i * 0.04)
    draw.line(P(505, yy), P(512, yy), stroke: (paint: c-blk, thickness: 1.0pt))
  }
  for (v, lab) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    draw.content(P(489, Yb(v)), anchor: "east", text(size: 7.5pt, lab))
  }
  // 左侧纵轴标题
  draw.content(P(445.5, 221), anchor: "center",
    text(size: 8pt, rotate(-90deg, reflow: true)[Normalized phase height h [-]]))

  // 左上两个图例框
  draw.rect(P(512, 88), P(602, 122), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.content(P(524, 105), anchor: "west", text(size: 8pt)[T = 83°C])
  draw.rect(P(512, 127), P(653, 159), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.rect(P(521, 136.5), P(532, 147.5), fill: c-yel, stroke: none)
  draw.content(P(537, 142), anchor: "west", text(size: 8pt)[org])
  draw.rect(P(569, 136.5), P(580, 147.5), fill: c-gry, stroke: none)
  draw.content(P(585, 142), anchor: "west", text(size: 8pt)[mi])
  draw.rect(P(610, 136.5), P(621, 147.5), fill: c-blu, stroke: none)
  draw.content(P(626, 142), anchor: "west", text(size: 8pt)[aq])

  // 柱下倾斜的组成标注（位于柱左下方、倾角约 -11°）
  let labs = (
    [α = 0.3 γ = 0.2], [α = 0.4 γ = 0.2], [α = 0.5 γ = 0.175],
    [α = 0.5 γ = 0.2], [α = 0.5 γ = 0.225], [α = 0.5 γ = 0.34], [α = 0.5 γ = 0.37],
  )
  for (k, (x0, x1, tb, tg, ty)) in bars.enumerate() {
    draw.content(P(x0 - 55, 431), anchor: "center",
      text(size: 8.5pt, rotate(-10deg, reflow: true, labs.at(k))))
  }

  // 面板编号
  draw.circle(P(30, 30.5), radius: 18 * u, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.content(P(30, 30.5), anchor: "center", text(size: 11pt, style: "italic", weight: "bold")[a])
  draw.circle(P(455, 31), radius: 18 * u, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.content(P(455, 31), anchor: "center", text(size: 11pt, style: "italic", weight: "bold")[b])
})
