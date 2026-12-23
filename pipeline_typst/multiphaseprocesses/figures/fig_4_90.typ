// =====================================================================
// 图 4.90 —— 选择性随时间变化（S^TDC 与 S^{n/iso} 对比，含误差棒）（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_90.png（905×440 px）
//
// 画面结构：
//   * 直角坐标框（x: 时间 Time [h]，y: 选择性 Selectivity S [%]），带浅灰网格与外向刻度；
//   * 黑色实心菱形序列 S^TDC（带竖向误差棒与上下端帽）；
//   * 红色实心菱形序列 S^{n/iso}（位于图顶部 94–96 % 附近，局部略低）；
//   * 若干竖直虚线及底部 6 个圆角标注框 SP 1 … SP 6（稳态/采样阶段标记）；
//   * 右上角圆角图例框：■ S^TDC，◆ S^{n/iso}。
// 数据点坐标由原图逐点测量得到（x 像素、y 像素），误差棒半高约 41.5 px
// （个别点按原图实测修正），如误差棒顶端超出红线带则被红菱形遮挡，
// 与原图视觉效果一致。
//
// 绘制约定：
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为画布坐标；
//   * 全部为 CeTZ 矢量代码，不引用位图。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 905×440，宽 16 cm（保持原图宽高比）
#let u = 16 / 905
#set page(width: 16cm, height: 440 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#221F20") // 文字、坐标轴、刻度、菱形数据点
#let c-gray  = rgb("#BBBDC0") // 网格线
#let c-bar   = rgb("#5A5859") // 误差棒竖线（原图细线渲染为深灰）
#let c-red   = rgb("#ED1C24") // 红色菱形系列 S^{n/iso}
#let c-white = white

#let axis-lw = 1.1pt // 坐标轴外框
#let tick-lw = 1.0pt // 刻度线
#let grid-lw = 0.7pt // 网格线

// ---------------------------------------------------------------------
// 坐标几何常量（原图像素）
// ---------------------------------------------------------------------
#let x0 = 121     // 绘图区左边界（x 轴原点）
#let x1 = 875.5   // 绘图区右边界
#let y0 = 82      // 绘图区上边界
#let y1 = 338     // 绘图区下边界（x 轴）
#let tick-len = 12 // 刻度线长度

// x 刻度像素位置及其原图标注文字（原图数字逐字照录：02、04、0、60…180）
#let xticks = (
  (121, "02"), (205, "04"), (289, "0"), (372.5, "60"), (456, "80"),
  (540, "100"), (624, "120"), (708, "140"), (792, "160"), (875.5, "180"),
)
// y 刻度像素位置及标注（自上而下 100 → 70，步长 6）
#let yticks = ((82, "100"), (133.2, "94"), (184.8, "88"), (236.4, "82"), (287.2, "76"), (338, "70"))

// 竖直虚线：(x, y 起点, y 终点)
#let dashed-lines = ((201, 82, 338), (300, 82, 192), (570, 82, 338), (648, 82, 338), (762, 82, 338), (844, 82, 338))

// SP 标注框：(x 中心, 标签)
#let sp-boxes = ((162.5, "SP 1"), (250.5, "SP 2"), (454.5, "SP 3"), (609, "SP 4"), (704.5, "SP 5"), (799.5, "SP 6"))
#let sp-y0 = 309
#let sp-y1 = 331

// ---------------------------------------------------------------------
// 数据点（原图像素坐标，逐点测自原图）
// ---------------------------------------------------------------------
// x 坐标（两系列共用，共 54 个采样时刻）
#let xs = (
  207, 216, 224, 232, 241, 249, 258, 266, 274, 287, 299, 312, 325, 337, 350, 362, 375, 387,
  400, 413, 425, 438, 450, 463, 476, 488, 501, 513, 526, 538, 551, 563, 576, 589, 601, 614,
  626, 639, 651, 664, 677, 689, 702, 714, 727, 740, 752, 765, 777, 790, 803, 815, 828, 844,
)
// 黑菱形 S^TDC 的 y 像素
#let ys-black = (
  220, 169, 163, 151, 154, 154, 150, 150, 148, 151, 151, 153, 152, 132, 156, 156, 159, 155,
  153, 155, 151, 187, 148, 149, 149, 145, 126, 126, 127, 142, 144, 143, 123, 126, 145, 151,
  151, 149, 149, 156, 135, 148, 182, 183, 181, 177, 181, 229, 141, 142, 186, 190, 188, 187,
)
// 红菱形 S^{n/iso} 的 y 像素
#let ys-red = (
  82.5, 82.5, 82.5, 90.5, 90.5, 90.0, 82.5, 89.5, 90.0, 89.5, 89.0, 89.5, 89.5, 89.5, 89.0, 89.5,
  89.0, 89.0, 89.5, 89.0, 89.5, 82.5, 89.5, 89.5, 89.0, 89.5, 89.5, 89.5, 89.5, 89.5, 89.5, 90.0,
  89.5, 89.5, 90.5, 89.5, 90.0, 90.0, 90.5, 89.5, 90.0, 89.5, 90.0, 90.0, 89.5, 90.0, 89.5, 89.5,
  90.0, 82.5, 82.0, 90.0, 90.0, 91.0,
)
// 误差棒竖直延长至红线带底部的列（其余列误差棒从顶端帽开始）
#let ext-cols = (
  207, 224, 241, 249, 266, 274, 287, 299, 312, 337, 350, 362, 375, 400, 413, 425, 438, 450,
  463, 488, 501, 513, 526, 538, 551, 563, 576, 589, 601, 614, 639, 651, 664, 677, 689, 702,
  727, 752, 765, 777, 790, 815, 828, 844,
)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------
// 菱形数据点
#let diamond(cx, cy, rx, ry, fill-color) = draw.line(
  P(cx, cy - ry), P(cx + rx, cy), P(cx, cy + ry), P(cx - rx, cy),
  close: true,
  fill: fill-color,
  stroke: none,
)

// 圆角标注框（白底黑框）
#let sp-box(cx, body) = {
  draw.rect(
    P(cx - 24.5, sp-y0),
    P(cx + 24.5, sp-y1),
    radius: 8 * u,
    fill: c-white,
    stroke: stroke(paint: c-ink, thickness: 0.9pt),
  )
  draw.content(P(cx, (sp-y0 + sp-y1) / 2), text(fill: c-ink, size: 8.5pt, body), anchor: "center")
}

// 图例中的 S 上标标签
#let s-label(sup) = text(fill: c-ink, size: 12pt)[#text(style: "italic")[S]#super[#text(style: "italic", size: 8pt)[#sup]]]

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(905, 440), fill: c-white, stroke: none)

  // ---------------- 浅灰网格 ----------------
  for (x, _) in xticks {
    draw.line(P(x, y0), P(x, y1), stroke: stroke(paint: c-gray, thickness: grid-lw))
  }
  for (y, _) in yticks {
    draw.line(P(x0, y), P(x1, y), stroke: stroke(paint: c-gray, thickness: grid-lw))
  }

  // ---------------- 顶部“Start Reaction”标注 ----------------
  draw.content(P(207, 30), text(fill: c-ink, size: 11pt)[Start], anchor: "center")
  draw.content(P(208, 56), text(fill: c-ink, size: 11pt)[Reaction], anchor: "center")
  draw.line(P(205, 68), P(205, 80), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(201, 74), P(205, 80), P(209, 74), stroke: stroke(paint: c-ink, thickness: 0.9pt))

  // ---------------- 竖直虚线（阶段分隔） ----------------
  let dash-stroke = stroke(paint: c-ink, thickness: 0.9pt, dash: (6.5pt, 2pt))
  for (x, ya, yb) in dashed-lines {
    draw.line(P(x, ya), P(x, yb), stroke: dash-stroke)
  }

  // ---------------- 误差棒与数据点 ----------------
  for i in range(xs.len()) {
    let x = xs.at(i)
    let yb = ys-black.at(i)
    // 误差棒半高：默认 ±41.5 px；少数点按原图实测修正
    let ht = if x == 438 { 38.0 } else if x == 765 { 36.0 } else { 41.5 }
    let hb = if x == 803 { 39.0 } else if x == 815 { 39.0 } else if x == 828 { 39.0 } else if x == 844 { 39.0 } else if x == 765 { 37.0 } else { 41.5 }
    let top = calc.max(100, yb - ht) // 顶端不越过红线带下缘（y≈100）
    let bot = yb + hb
    // 竖线：若该列属于“延伸至红线带”的列，则自 y=100 画起，否则自顶端帽画起
    let line-top = if x in ext-cols { 100 } else { top }
    draw.line(P(x, line-top), P(x, bot), stroke: stroke(paint: c-bar, thickness: 0.7pt))
    // 上下端帽（宽 16 px）
    if line-top < top - 1 {
      draw.line(P(x - 8, top), P(x + 8, top), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }
    draw.line(P(x - 8, bot), P(x + 8, bot), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    // 黑色菱形 S^TDC
    diamond(x, yb, 5.5, 9.5, c-ink)
    // 红色菱形 S^{n/iso}
    diamond(x, ys-red.at(i), 7.2, 10.0, c-red)
  }

  // ---------------- 坐标轴外框与刻度 ----------------
  let ax = stroke(paint: c-ink, thickness: axis-lw)
  let tk = stroke(paint: c-ink, thickness: tick-lw)
  draw.line(P(x0, y0), P(x1, y0), stroke: ax) // 上边框
  draw.line(P(x0, y1), P(x1, y1), stroke: ax) // 下边框（x 轴）
  draw.line(P(x0, y0), P(x0, y1), stroke: ax) // 左边框（y 轴）
  draw.line(P(x1, y0), P(x1, y1), stroke: ax) // 右边框
  // x 轴刻度（向下）
  for (x, lab) in xticks {
    draw.line(P(x, y1), P(x, y1 + tick-len), stroke: tk)
    draw.content(P(x, y1 + 24), text(fill: c-ink, size: 8.5pt, lab), anchor: "center")
  }
  // y 轴刻度（向左）
  for (y, lab) in yticks {
    draw.line(P(x0, y), P(x0 - tick-len, y), stroke: tk)
    draw.content(P(x0 - 19, y), text(fill: c-ink, size: 8.5pt, lab), anchor: "east")
  }

  // ---------------- 坐标轴标题 ----------------
  // x 轴标题：Time [h]
  draw.content(P(502, 416), text(fill: c-ink, size: 11pt)[Time [h]], anchor: "center")
  // y 轴标题：Selectivity S [%]（逆时针旋转 90°，自下而上阅读）
  draw.content(
    P(26, 206),
    rotate(-90deg, reflow: true, text(fill: c-ink, size: 11pt)[Selectivity S [%]]),
    anchor: "center",
  )

  // ---------------- 底部 SP 标注框 ----------------
  for (cx, lab) in sp-boxes {
    sp-box(cx, lab)
  }

  // ---------------- 图例 ----------------
  draw.rect(
    P(409, 12),
    P(571, 74),
    radius: 10 * u,
    fill: c-white,
    stroke: stroke(paint: c-ink, thickness: 1.3pt),
  )
  // 黑色方块 + S^TDC
  draw.rect(P(423, 35), P(432, 44), fill: c-ink, stroke: none)
  draw.content(P(466, 41), s-label[TDC], anchor: "center")
  // 红色菱形 + S^{n/iso}
  diamond(501, 41, 8.5, 11.0, c-red)
  draw.content(P(539, 41), s-label[n/iso], anchor: "center")
})
