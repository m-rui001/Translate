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
#set page(width: 17cm, height: (1029 - 611) * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.32pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -(y - 611) * u)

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
  draw.rect(P(0, 611), P(583, 1029), fill: white, stroke: none)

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
        text(size: 8.87pt, fill: c-ink, str(w * 1.0) + if i == 0 or i == 5 { ".0" } else { "" }),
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
      draw.content(P(111, b-y(T) + 1), text(size: 8.87pt, fill: c-ink, str(T)), anchor: "east")
    }

    // --- 轴标题 ---
    draw.content(P(32, 635), text(size: 9.11pt, fill: c-ink)[T / °C], anchor: "center")
    draw.content(
      P(337, 1011),
      text(size: 9.35pt, fill: c-ink)[#emph[w]#sub[乙醇] / g g#super[-1]],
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
