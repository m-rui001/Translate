// =====================================================================
// 图 5.77 —— 测量/估计、仿真与优化目标及最优控制动作的时间曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_77.png（1013×469 px）
//
// 三层共用同一时间轴 t：
//   * 顶层 y^d：灰色段（measured & estimated）→ 黑色段（simulated），
//     灰色曲线上有两枚星形标记（实测/估计点）；
//   * 中层 x：灰-黑-灰三段曲线，右侧有水平虚线 “target for optimization”；
//   * 底层 u：分段常值的最优控制动作 “optimal control actions”；
//   * 竖向虚线（x = 455, 599, 979）把时间轴划分为 估计 / 仿真 / 优化 区间；
//     原图顶部两段标题被裁切，仅露出文字底部，这里按原样贴页顶摆放。
//
// 约定：坐标沿用原图像素值（y 向下），由 P(x, y) 换算为画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1013 : 469，宽 24 cm
#let u = 24 / 1013
#set page(width: 24cm, height: 469 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 17pt, fill: rgb("#221F20"), lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-ink  = rgb("#221F20") // 坐标轴、文字、仿真段曲线
#let c-gray = rgb("#6E6E70") // 测量/估计段曲线（灰）
#let c-dash = rgb("#2D2D2D") // 虚线（区间分界与目标线）

#let axis-stroke  = (paint: c-ink, thickness: 1.0pt, cap: "round", join: "round")
#let gray-stroke  = (paint: c-gray, thickness: 1.4pt, cap: "round", join: "round")
#let black-stroke = (paint: c-ink, thickness: 1.7pt, cap: "round", join: "round")
// 虚线：原图实线段 16 px、间隙 8 px，换算为 pt（1 px ≈ 0.672 pt）
#let dash-stroke  = (paint: c-dash, thickness: 1.0pt, dash: (array: (10.7pt, 5.4pt), phase: 0pt))

// ---------------------------------------------------------------------
// 光滑曲线：给定一串采样点，用 Catmull-Rom 样条逐段转成三次 Bézier
//   （节点处切线连续，避免折线感；采样点取自原图曲线中心线）
// ---------------------------------------------------------------------
#let smooth(pts, stroke) = {
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, n - 1))
    let c1 = (
      p1.at(0) + (p2.at(0) - p0.at(0)) / 6,
      p1.at(1) + (p2.at(1) - p0.at(1)) / 6,
    )
    let c2 = (
      p2.at(0) - (p3.at(0) - p1.at(0)) / 6,
      p2.at(1) - (p3.at(1) - p1.at(1)) / 6,
    )
    draw.bezier(P(..p1), P(..p2), P(..c1), P(..c2), stroke: stroke)
  }
}

// 五角星标记（实心）：`r-out` 外接半径，`r-in` 内接半径（px），尖角朝上
#let star(cx, cy, r-out: 10.5, r-in: 4.3) = {
  let pts = ()
  for k in range(10) {
    let ang = (-90 + 36 * k) * 1deg
    let r = if calc.even(k) { r-out } else { r-in }
    pts.push(P(cx + r * calc.cos(ang), cy + r * calc.sin(ang)))
  }
  draw.line(..pts, close: true, fill: c-ink, stroke: none)
}

// 开口箭头头部：自尖点 tip 向两侧各画 45° 的短斜线（原图 chevron 造型）
#let chevron(tip, d: 10) = {
  let (x, y) = tip
  draw.line(P(x - d, y + d), P(x, y), P(x + d, y + d), stroke: axis-stroke)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满原图范围并固定画布边界
  draw.rect(P(0, 0), P(1013, 469), fill: white, stroke: none)

  // --- 竖向虚线：三条时间区间分界线（贯穿全图高度） ---
  draw.line(P(455, 0), P(455, 435), stroke: dash-stroke)
  draw.line(P(599, 0), P(599, 436), stroke: dash-stroke)
  draw.line(P(979, 0), P(979, 435), stroke: dash-stroke)
  // --- 水平虚线：x 曲线的优化目标线（自 x=599 到 x=979） ---
  draw.line(P(599, 197), P(979, 197), stroke: dash-stroke)

  // --- 坐标轴 ---
  // 左侧三段纵轴：y^d 轴（顶端被裁切，无箭头）、x 轴、u 轴（各自带向上箭头）
  draw.line(P(45, 0), P(45, 121), stroke: axis-stroke)
  draw.line(P(45, 136), P(45, 267), stroke: axis-stroke)
  chevron((45, 135))
  draw.line(P(45, 283), P(45, 415), stroke: axis-stroke)
  chevron((45, 282))
  // 底部时间轴 t（右端带箭头）
  draw.line(P(55, 422), P(1000, 422), stroke: axis-stroke)
  draw.line(P(990, 412), P(1000, 422), P(990, 432), stroke: axis-stroke)

  // --- 顶层 y^d 曲线：灰（测量与估计）→ 黑（仿真） ---
  // 灰段：x = 53 ~ 455
  smooth((
    (53, 55.5), (65, 43.5), (77, 30), (89, 21.5), (101, 15), (113, 13),
    (125, 17), (137, 25.5), (149, 36), (161, 55.5), (173, 76), (185, 88.5),
    (197, 94), (209, 94), (221, 91), (233, 87), (245, 83), (257, 78),
    (269, 73), (281, 66.5), (293, 62), (305, 58), (317, 54.5), (329, 52),
    (341, 50), (353, 49), (365, 47), (377, 45), (389, 42.5), (401, 40.5),
    (413, 41), (425, 46.5), (437, 57.5), (449, 72), (455, 80.5),
  ), gray-stroke)
  // 黑段：x = 455 ~ 598
  smooth((
    (455, 80.5), (461, 88.5), (473, 100.5), (485, 107), (497, 109),
    (509, 109), (521, 106.5), (533, 101.5), (545, 95.5), (557, 90),
    (569, 86), (581, 81), (593, 75.5), (598, 73),
  ), black-stroke)
  // 灰段上的两枚星形标记（实测/估计采样点）
  star(83, 23)
  star(282.5, 67.5)

  // --- 中层 x 曲线：灰（左）→ 黑（仿真区间）→ 灰（右，优化区间） ---
  // 灰段 1：x = 53 ~ 455
  smooth((
    (53, 196.5), (69, 179), (85, 163), (101, 156), (117, 157), (133, 163),
    (149, 171.5), (165, 182), (181, 198), (197, 221.5), (213, 235),
    (229, 239), (245, 240), (261, 239), (277, 237), (293, 234), (309, 230),
    (325, 222), (341, 208.5), (357, 195.5), (373, 189), (389, 184),
    (405, 181.5), (421, 185), (437, 198.5), (455, 216.8),
  ), gray-stroke)
  // 黑段：x = 455 ~ 599
  smooth((
    (455, 216.8), (469, 236), (485, 246), (501, 249), (517, 248),
    (533, 247), (549, 243.5), (565, 239.5), (581, 237), (599, 230.7),
  ), black-stroke)
  // 灰段 2：x = 599 ~ 978
  smooth((
    (599, 230.7), (613, 225), (629, 220), (645, 216), (661, 212),
    (677, 209), (693, 207), (709, 205), (725, 204), (741, 203),
    (757, 202.5), (773, 202), (789, 202.5), (805, 203), (821, 204),
    (837, 206), (853, 207), (869, 208), (885, 210), (901, 211),
    (917, 212), (933, 212), (949, 211), (965, 209), (978, 205),
  ), gray-stroke)

  // --- 底层 u 曲线：分段常值的最优控制动作（段间留约 9 px 空隙） ---
  let steps = (
    (55, 142, 378), (151, 238, 349), (238, 325, 360), (325, 412, 370),
    (412, 499, 346), (499, 586, 381), (586, 686, 369), (686, 772, 360),
    (772, 859, 349), (859, 946, 360), (946, 979, 370),
  )
  for (x0, x1, y) in steps {
    draw.line(P(x0, y), P(x1, y), stroke: (paint: c-dash, thickness: 1.4pt, cap: "round"))
  }

  // --- 文字标注 ---
  // 左侧各层纵轴的变量名（数学斜体）
  // y^d：原图顶部被裁切，仅露出下半部分，这里贴近页顶摆放再现裁切效果
  draw.content(P(16, 7), text(size: 20pt, $y^d$), anchor: "center")
  draw.content(P(25, 146), text(size: 20pt, $x$), anchor: "center")
  draw.content(P(27, 291), text(size: 20pt, $u$), anchor: "center")
  // 时间轴变量名
  draw.content(P(972, 440), text(size: 20pt, $t$), anchor: "center")
  // 顶部两段被裁切的标题（只露出字脚，紧贴页顶）
  draw.content(P(272.5, 0), text(size: 17pt)[measured & estimated], anchor: "north")
  draw.content(P(528, 0), text(size: 17pt)[simulated], anchor: "north")
  // 原图顶部把这两段标题裁掉了大半（仅露出字脚）：用两块白色矩形遮住文字上部再现裁切效果，
  // 遮挡范围避开 x=455 与 x=599 两条竖向虚线的顶端
  draw.rect(P(135, 0), P(449, 8), fill: white, stroke: none)
  draw.rect(P(461, 0), P(595, 8), fill: white, stroke: none)
  // 中层右侧：优化目标线说明
  draw.content(P(805.5, 176), text(size: 17pt)[target for optimization], anchor: "center")
  // 底层右侧：最优控制动作说明
  draw.content(P(817, 320), text(size: 17pt)[optimal control actions], anchor: "center")
})
