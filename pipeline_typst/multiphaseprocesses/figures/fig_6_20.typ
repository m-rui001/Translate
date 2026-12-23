// =====================================================================
// 图 6.20 —— 三种 ODoE 策略的产率（Yield）随迭代次数的收敛对比（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_20.png（706×560 px）
//
// 三条数据系列（图中上下各有一组数据点，分别对应两组运行结果）：
//   * Standard ODoE                        —— 红色星号
//   * ODoE weighted with local sensitivities —— 黑色空心方块
//   * ODoE weighted with global sensitivities —— 青色实线 + 空心菱形
// 三条水平参考线：两条实线（约 86.4%、81.4%）与一条虚线（约 76.5%）。
//
// 坐标约定：沿用原图像素值（左上角原点，y 向下），经 P(x, y) 换算为 cm 画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：706 : 560，宽 12 cm
#let u = 12 / 706
#set page(width: 12cm, height: 560 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#231F20") // 坐标轴、方块与文字
#let c-red  = rgb("#ED1C24") // 红色星号（Standard ODoE）
#let c-cyan = rgb("#0EAEE5") // 青色曲线与菱形（global sensitivities）
#let axis-stroke = stroke(paint: c-ink, thickness: 1pt)

// ---------------------------------------------------------------------
// 数据坐标映射：迭代次数 i = 0..25 → 像素 x；产率 v = 0..100% → 像素 y
// ---------------------------------------------------------------------
#let X0 = 101.5 // i = 0
#let X1 = 679.0 // i = 25
#let Y0 = 21.5  // v = 100%
#let Y1 = 464.5 // v = 0%
#let D(iter, v) = (X0 + iter * (X1 - X0) / 25, Y1 - v / 100 * (Y1 - Y0))

// ---------------------------------------------------------------------
// 数据点集合（由原图逐点量测；每组 25 个值，对应迭代 1..25）
// ---------------------------------------------------------------------
// 上组数据（高值区，约 84%–96%）
#let up-red   = (95.8, 96.4, 89.3, 88.1, 88.5, 88.4, 89.1, 88.1, 87.6, 87.5, 87.6, 87.5, 87.2, 87.7, 87.6, 86.9, 86.9, 87.4, 87.0, 86.1, 85.7, 85.6, 85.5, 86.0, 85.8)
#let up-black = (95.0, 87.6, 87.0, 86.7, 86.9, 86.8, 85.8, 86.6, 86.5, 86.3, 86.3, 86.2, 86.2, 85.8, 85.2, 84.8, 84.6, 84.5, 84.3, 84.1, 84.0, 83.9, 83.7, 83.6, 83.5)
#let up-cyan  = (95.4, 89.5, 88.5, 89.7, 86.6, 86.2, 88.7, 85.8, 85.6, 84.9, 84.9, 85.1, 85.0, 84.8, 84.7, 84.8, 84.7, 84.7, 84.7, 84.8, 84.5, 84.5, 84.5, 84.5, 84.5)
// 下组数据（低值区，约 53%–79%）
#let lo-cyan  = (56.2, 69.0, 73.3, 72.7, 72.5, 75.4, 73.5, 76.6, 77.5, 78.2, 77.9, 77.3, 76.6, 76.0, 76.7, 75.4, 78.8, 77.5, 78.8, 79.1, 78.1, 75.9, 79.5, 78.0, 78.7)
#let lo-black = (53.5, 61.6, 69.1, 69.9, 71.6, 63.9, 75.4, 74.9, 76.0, 76.7, 76.5, 77.9, 77.3, 73.6, 76.4, 76.3, 73.6, 77.8, 77.7, 77.1, 75.8, 77.8, 78.1, 76.9, 79.7)
#let lo-red   = (53.6, 63.8, 65.3, 53.2, 62.2, 61.5, 57.7, 64.9, 68.1, 65.2, 63.0, 75.6, 75.2, 61.4, 70.5, 73.0, 71.6, 73.5, 78.1, 73.7, 74.9, 78.1, 76.4, 76.1, 76.6)

// ---------------------------------------------------------------------
// 标记符号
// ---------------------------------------------------------------------
// 红色星号（8 条辐射线）
#let asterisk(iter, v, r: 6.2) = {
  let (x, y) = D(iter, v)
  let st = stroke(paint: c-red, thickness: 1.35pt)
  for a in (0deg, 45deg, 90deg, 135deg) {
    let dx = r * calc.cos(a)
    let dy = r * calc.sin(a)
    draw.line(P(x - dx, y - dy), P(x + dx, y + dy), stroke: st)
  }
}

// 黑色空心方块（边长 9 px）
#let square(iter, v, h: 4.6) = {
  let (x, y) = D(iter, v)
  draw.rect(
    P(x - h, y - h),
    P(x + h, y + h),
    fill: none,
    stroke: stroke(paint: c-ink, thickness: 1.2pt),
  )
}

// 青色空心菱形（半对角线 5.6 px）
#let diamond(iter, v, r: 5.6) = {
  let (x, y) = D(iter, v)
  draw.line(
    P(x, y - r),
    P(x + r, y),
    P(x, y + r),
    P(x - r, y),
    close: true,
    fill: none,
    stroke: stroke(paint: c-cyan, thickness: 1.3pt),
  )
}

// 青色折线（连接菱形中心）
#let cyan-curve(vals) = {
  let pts = ()
  for (i, v) in vals.enumerate() {
    pts.push(P(..D(i + 1, v)))
  }
  draw.line(..pts, stroke: stroke(paint: c-cyan, thickness: 1.15pt))
}

// ---------------------------------------------------------------------
// 坐标轴：框线、刻度、刻度标签与轴名
// ---------------------------------------------------------------------
#let draw-axes() = {
  // 坐标框
  draw.rect(P(X0, Y0), P(X1, Y1), fill: none, stroke: axis-stroke)
  // 纵轴：0..100，步长 20
  for k in range(0, 6) {
    let v = k * 20
    let (_, y) = D(0, v)
    draw.line(P(X0, y), P(X0 + 6, y), stroke: axis-stroke)
    draw.content(P(X0 - 12, y), text(size: 10.5pt, weight: "bold", fill: c-ink, str(v)), anchor: "east")
  }
  // 横轴：0..25，步长 5
  for k in range(0, 6) {
    let it = k * 5
    let (x, _) = D(it, 0)
    draw.line(P(x, Y1), P(x, Y1 - 6), stroke: axis-stroke)
    draw.content(P(x, Y1 + 18), text(size: 10.5pt, weight: "bold", fill: c-ink, str(it)), anchor: "north")
  }
  // 轴名
  draw.content(
    P(26.5, 246),
    rotate(-90deg, reflow: true, text(size: 12.5pt, weight: "bold", fill: c-ink, "Yield [%]")),
    anchor: "center",
  )
  draw.content(P(393.5, 523), text(size: 12.5pt, weight: "bold", fill: c-ink, "Iterations"), anchor: "north")
}

// ---------------------------------------------------------------------
// 图例框（圆角白底 + 三项）
// ---------------------------------------------------------------------
#let draw-legend() = {
  draw.rect(P(390, 262), P(675, 428), fill: white, stroke: stroke(paint: c-ink, thickness: 1pt), radius: 8 * u)
  // 第 1 项：红色星号 + Standard ODoE
  let (ax, ay) = D(14, 82.6) // 图例中星号位置（像素 424, 288）
  for a in (0deg, 45deg, 90deg, 135deg) {
    let dx = 6.5 * calc.cos(a)
    let dy = 6.5 * calc.sin(a)
    draw.line(P(424 - dx, 288 - dy), P(424 + dx, 288 + dy), stroke: stroke(paint: c-red, thickness: 1.35pt))
  }
  draw.content(P(457, 288), text(size: 10.5pt, fill: c-ink, "Standard ODoE"), anchor: "west")
  // 第 2 项：黑色空心方块 + 两行文字
  draw.rect(P(421 - 4.6, 329 - 4.6), P(421 + 4.6, 329 + 4.6), fill: none, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(457, 317), text(size: 10.5pt, fill: c-ink, "ODoE weighted with"), anchor: "west")
  draw.content(P(457, 347), text(size: 10.5pt, fill: c-ink, "local sensitivities"), anchor: "west")
  // 第 3 项：青色线段 + 空心菱形 + 两行文字
  draw.line(P(397, 390), P(452, 390), stroke: stroke(paint: c-cyan, thickness: 1.15pt))
  draw.line(
    P(423, 390 - 5.6),
    P(423 + 5.6, 390),
    P(423, 390 + 5.6),
    P(423 - 5.6, 390),
    close: true,
    fill: none,
    stroke: stroke(paint: c-cyan, thickness: 1.3pt),
  )
  draw.content(P(457, 382), text(size: 10.5pt, fill: c-ink, "ODoE weighted with"), anchor: "west")
  draw.content(P(457, 412), text(size: 10.5pt, fill: c-ink, "global sensitivities"), anchor: "west")
}

// ---------------------------------------------------------------------
// 绘制入口
// ---------------------------------------------------------------------
#canvas({
  // 白色底：固定画布边界为整页
  draw.rect((0cm, 0cm), (12cm, -560 * u * 1cm), fill: white, stroke: none)

  draw-axes()

  // 三条水平参考线（自 x=124 起，与原图一致）
  draw.line(P(124, Y1 - 86.4 / 100 * (Y1 - Y0)), P(682, Y1 - 86.4 / 100 * (Y1 - Y0)), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.line(P(124, Y1 - 81.4 / 100 * (Y1 - Y0)), P(682, Y1 - 81.4 / 100 * (Y1 - Y0)), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.line(
    P(124, Y1 - 76.5 / 100 * (Y1 - Y0)),
    P(685, Y1 - 76.5 / 100 * (Y1 - Y0)),
    stroke: stroke(paint: c-ink, thickness: 1.1pt, dash: (9pt, 5pt)),
  )

  // 两组青色折线（连接各自的菱形）
  cyan-curve(up-cyan)
  cyan-curve(lo-cyan)

  // 上组标记：方块、星号、菱形（菱形画在最上层，与原图遮挡关系一致）
  for (i, v) in up-black.enumerate() { square(i + 1, v) }
  for (i, v) in up-red.enumerate() { asterisk(i + 1, v) }
  for (i, v) in up-cyan.enumerate() { diamond(i + 1, v) }

  // 下组标记
  for (i, v) in lo-black.enumerate() { square(i + 1, v) }
  for (i, v) in lo-red.enumerate() { asterisk(i + 1, v) }
  for (i, v) in lo-cyan.enumerate() { diamond(i + 1, v) }

  draw-legend()
})
