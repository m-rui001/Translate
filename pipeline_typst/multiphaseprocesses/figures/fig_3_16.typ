// =====================================================================
// 图 3.16（书中图注为 Figure 3.15）—— 乙醇与正十二烷/正十六烷等二元体系的液液相平衡
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_16.png（583×1029 px）
//
// 结构（自上而下）：
//   1. 上图：Temperature / K – w_Ethanol 相图，三条双节线（□、○、◇ 三组实验点）；
//   2. 中部：英文图注（原图为扫描排版，右侧被裁切，此处按原样保留断行）；
//   3. 下图：T / °C – w_Ethanol 相图，一条双节线与 ◇ 实验点。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 583 : 1029，宽 17 cm
#let u = 17 / 583
#set page(width: 17cm, height: 1029 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板与线型
#let c-ink = rgb("#1a1a1a") // 轴线、曲线与文字
#let c-fill = rgb("#939597") // 实验点填充灰
#let axis-stroke = stroke(paint: c-ink, thickness: 0.9pt)
#let tick-stroke = stroke(paint: c-ink, thickness: 0.7pt)
#let curve-stroke = stroke(paint: c-ink, thickness: 1.3pt)
#let mark-stroke = stroke(paint: c-ink, thickness: 0.9pt)

// ---------------------------------------------------------------------
// 上图坐标系映射（原图像素 ⇄ 数据）
// ---------------------------------------------------------------------
// 图框：x ∈ [106, 541] 对应 w ∈ [0, 1]；y ∈ [24, 340] 对应 T ∈ [340, 260] K
#let t-x(w) = 106 + w * (541 - 106)
#let t-y(T) = 24 + (340 - T) / 80 * (340 - 24)

// 下图坐标系映射
// 图框：x ∈ [120, 554] 对应 w ∈ [0, 1]；y ∈ [625, 942] 对应 T ∈ [15, -15] °C
#let b-x(w) = 120 + w * (554 - 120)
#let b-y(T) = 625 + (15 - T) / 30 * (942 - 625)

// ---------------------------------------------------------------------
// 通用绘图辅助
// ---------------------------------------------------------------------

// 数据点标记：方框 □
#let marker-square(x, y, s: 5) = draw.rect(
  P(x - s, y - s), P(x + s, y + s),
  fill: c-fill, stroke: mark-stroke,
)

// 数据点标记：圆圈 ○
#let marker-circle(x, y, r: 5) = draw.circle(
  P(x, y), radius: r * u,
  fill: c-fill, stroke: mark-stroke,
)

// 数据点标记：菱形 ◇（旋转 45° 的正方形）
#let marker-diamond(x, y, s: 5) = draw.line(
  P(x, y - s), P(x + s, y), P(x, y + s), P(x - s, y),
  close: true, fill: c-fill, stroke: mark-stroke,
)

// 二次贝塞尔（单控制点）
#let qbez(p0, c, p3, st) = draw.bezier(
  P(p0.at(0), p0.at(1)), P(p3.at(0), p3.at(1)), P(c.at(0), c.at(1)),
  stroke: st,
)

// 刻度：在一条坐标轴上绘制一个短刻度（向内）
#let tick(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: tick-stroke)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(583, 1029), fill: white, stroke: none)

  // ===================================================================
  // (1) 上图：Temperature / K — w_Ethanol
  // ===================================================================
  {
    // --- 图框 ---
    draw.line(P(106, 24), P(541, 24), stroke: axis-stroke)
    draw.line(P(106, 340), P(541, 340), stroke: axis-stroke)
    draw.line(P(106, 24), P(106, 340), stroke: axis-stroke)
    draw.line(P(541, 24), P(541, 340), stroke: axis-stroke)

    // --- x 轴刻度（主刻度 0.2，小刻度 0.1） ---
    for i in range(0, 11) {
      let w = i / 10
      let len = if calc.even(i) { 7 } else { 4 }
      tick(t-x(w), 340, t-x(w), 340 - len)
    }
    // x 轴刻度数字
    for i in range(0, 6) {
      let w = i / 5
      draw.content(
        P(t-x(w), 360),
        text(size: 18.5pt, fill: c-ink, str(w * 1.0) + if i == 0 or i == 5 { ".0" } else { "" }),
        anchor: "center",
      )
    }

    // --- y 轴刻度（主刻度 20 K，小刻度 10 K） ---
    for i in range(0, 9) {
      let T = 260 + i * 10
      let len = if calc.even(i) { 7 } else { 4 }
      tick(106, t-y(T), 106 + len, t-y(T))
    }
    for i in range(0, 5) {
      let T = 260 + i * 20
      draw.content(P(96, t-y(T) + 1), text(size: 18.5pt, fill: c-ink, str(T)), anchor: "east")
    }

    // --- 轴标题 ---
    draw.content(
      P(33, 182),
      rotate(90deg, reflow: true, text(size: 20pt, fill: c-ink)[Temperature / K]),
      anchor: "center",
    )
    // x 轴：w_Ethanol / g g⁻¹（w 斜体，Ethanol 下标，g g^-1 上标）
    draw.content(
      P(323, 399),
      text(size: 19.5pt, fill: c-ink)[#emph[w]#sub[Ethanol] / g g#super[-1]],
      anchor: "center",
    )

    // --- 三条双节线（由原图逐列采样后平滑得到的折线，像素坐标） ---
    let curve-sq = (
      (130.0, 338.0), (141.8, 308.6), (153.5, 289.7), (165.3, 275.7), (177.0, 265.1),
      (188.8, 257.0), (200.6, 250.8), (212.3, 244.2), (224.1, 240.1), (235.9, 237.9),
      (247.6, 237.0), (259.4, 237.3), (271.1, 238.4), (282.9, 241.9), (294.7, 248.0),
      (306.4, 253.2), (318.2, 260.1), (330.0, 270.1), (341.7, 282.1), (353.5, 296.1),
      (365.2, 312.7), (377.0, 338.0),
    )
    let curve-ci = (
      (120.0, 338.0), (136.1, 265.7), (152.2, 230.9), (168.3, 206.6), (184.4, 189.4),
      (200.5, 174.3), (216.6, 163.7), (232.7, 156.5), (248.8, 150.8), (264.9, 148.3),
      (281.0, 147.6), (297.0, 147.5), (313.1, 147.8), (329.2, 149.4), (345.3, 154.7),
      (361.4, 164.2), (377.5, 181.6), (393.6, 197.5), (409.7, 215.1), (425.8, 242.7),
      (441.9, 281.9), (458.0, 338.0),
    )
    let curve-di = (
      (114.0, 338.0), (132.1, 238.3), (150.2, 193.6), (168.3, 162.4), (186.4, 139.7),
      (204.5, 121.3), (222.6, 108.2), (240.7, 94.0), (258.8, 83.0), (276.9, 78.9),
      (295.0, 78.0), (313.0, 78.7), (331.1, 79.0), (349.2, 79.3), (367.3, 84.3),
      (385.4, 93.4), (403.5, 105.2), (421.6, 124.4), (439.7, 149.0), (457.8, 183.6),
      (475.9, 235.0), (494.0, 338.0),
    )
    for pts in (curve-sq, curve-ci, curve-di) {
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: curve-stroke)
    }

    // --- 实验数据点 ---
    // 方框组（16 个）
    let squares = (
      (260.5, 236.5), (231.5, 238.5), (245.5, 238.5), (292.5, 238.5),
      (313.5, 238.5), (207.5, 240.5), (189.5, 246.5), (350.5, 249.5),
      (366.5, 261.5), (179.5, 252.8), (170.1, 259.8), (376.3, 273.4),
      (387.5, 280.5), (159.0, 273.5), (389.5, 297.5), (153.5, 290.5),
    )
    for (x, y) in squares { marker-square(x, y) }

    // 圆圈组（14 个）
    let circles = (
      (293.6, 149.5), (303.6, 149.4), (260.0, 150.0), (278.9, 150.2),
      (317.4, 151.9), (327.2, 152.5), (231.9, 152.9), (338.0, 155.0),
      (209.0, 157.0), (356.2, 161.1), (189.7, 168.3), (384.4, 185.4),
      (170.1, 188.0), (416.1, 230.5),
    )
    for (x, y) in circles { marker-circle(x, y) }

    // 菱形组（12 个）
    let diamonds = (
      (261.5, 79.5), (292.5, 79.5), (274.5, 80.5), (322.9, 81.0),
      (238.5, 83.5), (333.5, 83.5), (219.0, 89.1), (371.9, 91.1),
      (385.0, 99.5), (398.8, 112.9), (188.5, 114.5), (176.5, 126.5),
    )
    for (x, y) in diamonds { marker-diamond(x, y) }
  }

  // ===================================================================
  // (2) 中部图注（原图扫描排版，行尾被裁切，按可见文字照录）
  // ===================================================================
  {
    let cap(body) = text(size: 17.5pt, fill: c-ink, body)
    let capline(y, body) = {
      draw.content(P(8, y), body, anchor: "west")
    }
    // 第一行：粗体 “Figure 3.15:” + 正文
    draw.content(P(8, 459), text(size: 17.5pt, fill: c-ink, weight: "bold")[Figure 3.15:], anchor: "west")
    draw.content(P(133, 459), cap[LLE of the binary systems n-dodecane (squa], anchor: "west")
    // 第二行
    capline(485, cap[n-hexadecane (diamonds) all with the solvent ethanol.])
    // 第三行
    capline(511, cap[literature [46]. The solid lines were calculated using th])
  }

  // ===================================================================
  // (3) 下图：T / °C — w_Ethanol
  // ===================================================================
  {
    // --- 图框 ---
    draw.line(P(120, 625), P(554, 625), stroke: axis-stroke)
    draw.line(P(120, 942), P(554, 942), stroke: axis-stroke)
    draw.line(P(120, 625), P(120, 942), stroke: axis-stroke)
    draw.line(P(554, 625), P(554, 942), stroke: axis-stroke)

    // --- x 轴刻度（主刻度 0.2，小刻度 0.1） ---
    for i in range(0, 11) {
      let w = i / 10
      let len = if calc.even(i) { 7 } else { 4 }
      tick(b-x(w), 942, b-x(w), 942 - len)
    }
    for i in range(0, 6) {
      let w = i / 5
      draw.content(
        P(b-x(w), 962),
        text(size: 18.5pt, fill: c-ink, str(w * 1.0) + if i == 0 or i == 5 { ".0" } else { "" }),
        anchor: "center",
      )
    }

    // --- y 轴刻度（主刻度 5 °C，小刻度 2.5 °C） ---
    for i in range(0, 13) {
      let T = -15 + i * 2.5
      let len = if calc.even(i) { 7 } else { 4 }
      tick(120, b-y(T), 120 + len, b-y(T))
    }
    for i in range(0, 7) {
      let T = 15 - i * 5
      draw.content(P(111, b-y(T) + 1), text(size: 18.5pt, fill: c-ink, str(T)), anchor: "east")
    }

    // --- 轴标题 ---
    draw.content(P(32, 635), text(size: 19pt, fill: c-ink)[T / °C], anchor: "center")
    draw.content(
      P(337, 1011),
      text(size: 19.5pt, fill: c-ink)[#emph[w]#sub[Ethanol] / g g#super[-1]],
      anchor: "center",
    )

    // --- 双节线（由原图采样平滑得到，像素坐标） ---
    let curve-bot = (
      (155.0, 942.0), (165.4, 894.9), (175.8, 863.3), (186.1, 838.1), (196.5, 817.2),
      (206.9, 800.8), (217.3, 778.7), (227.7, 772.2), (238.0, 765.8), (248.4, 762.7),
      (258.8, 760.6), (269.2, 760.3), (279.6, 762.4), (290.0, 766.4), (300.3, 772.8),
      (310.7, 780.9), (321.1, 799.8), (331.5, 813.8), (341.9, 826.7), (352.2, 860.7),
      (362.6, 891.3), (373.0, 942.0),
    )
    draw.line(..curve-bot.map(p => P(p.at(0), p.at(1))), stroke: curve-stroke)

    // --- 菱形实验点（11 个） ---
    let diamonds2 = (
      (231.5, 782.5), (254.0, 783.0), (271.5, 782.3), (215.5, 785.5),
      (279.1, 787.0), (299.5, 786.5), (196.5, 812.5), (333.1, 821.1),
      (347.7, 822.8), (190.0, 829.9), (381.5, 879.5),
    )
    for (x, y) in diamonds2 { marker-diamond(x, y) }
  }
})
