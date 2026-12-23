// =====================================================================
// 图 4.109 —— 不同温度下渗透通量随压力的变化（实验点、模型拟合与预测）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_109.png（619×512 px）
//
// 内容：
//   * 横轴：Pressure p [bar]（0–5 bar）；
//   * 纵轴：Flux [Lm⁻²h⁻¹]（0–30）；
//   * 6 组温度数据（25–50 °C）的实验点、模型拟合（实线）与模型预测（虚线）；
//   * 左上角说明框（实验点 / 模型拟合 / 模型预测）；
//   * 右下角温度图例框。
//
// 绘制约定：坐标直接沿用原图像素值（左上角为原点，y 向下），
// 由 P(x, y) 统一换算到画布（单位 cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 14
#let u = W / 619
#set page(width: W * 1cm, height: 512 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#000000")
#let c-gray   = rgb("#6D6E70") // 30 °C 数据系列（深灰菱形/虚线与实线）
#let c-green  = rgb("#70AD47") // 35 °C 数据系列（绿色三角形）
#let c-blue   = rgb("#0EAEE5") // 40 °C 数据系列（蓝色圆点）
#let c-orange = rgb("#FDBD29") // 50 °C 数据系列（橙色方块）
#let c-grid   = rgb("#A6A6A6") // 网格线灰色

#let grid-stroke  = stroke(paint: c-grid, thickness: 0.7pt)
#let frame-stroke = stroke(paint: c-ink, thickness: 1.5pt)
#let mark-stroke  = stroke(paint: c-ink, thickness: 1.0pt)

// ---------------------------------------------------------------------
// 坐标换算：数据坐标 → 原图像素坐标
// ---------------------------------------------------------------------
#let X(p) = 111 + p / 5 * (602 - 111) // 0–5 bar → 111–602 px
#let Y(v) = 419 - v / 30 * (419 - 24) // 0–30 → 419–24 px

// ---------------------------------------------------------------------
// 数据系列定义
//   name: 温度；values: p = 1,2,3,4 bar 处的实验通量；fit4 / pred4: 模型拟合与预测
//   在 p = 4 bar 处的通量；color: 线色；kind: 标记形状
// ---------------------------------------------------------------------
#let series = (
  (temp: "25 °C", vals: (3.3, 7.0, 10.4, 13.7), fit4: 13.7, pred4: 12.9, col: c-ink, kind: "square"),
  (temp: "30 °C", vals: (3.7, 7.7, 11.5, 15.6), fit4: 15.6, pred4: 15.4, col: c-gray, kind: "diamond"),
  (temp: "35 °C", vals: (4.4, 8.8, 13.2, 17.4), fit4: 17.4, pred4: 17.0, col: c-green, kind: "triangle"),
  (temp: "40 °C", vals: (5.2, 10.2, 15.4, 20.3), fit4: 20.3, pred4: 21.2, col: c-blue, kind: "circle"),
  (temp: "45 °C", vals: (5.9, 11.7, 17.7, 23.7), fit4: 23.7, pred4: 22.3, col: c-ink, kind: "cross"),
  (temp: "50 °C", vals: (6.7, 13.3, 19.7, 26.0), fit4: 26.0, pred4: 27.8, col: c-orange, kind: "square"),
)

// 标记绘制（中心 x, y 为像素坐标）
#let marker(x, y, kind, col) = {
  if kind == "square" {
    let r = 5.6
    draw.rect(P(x - r, y - r), P(x + r, y + r), fill: col, stroke: mark-stroke)
  } else if kind == "diamond" {
    let r = 6.8
    draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: c-gray, stroke: mark-stroke)
  } else if kind == "triangle" {
    let r = 7.2
    draw.line(P(x, y - r), P(x + r * 0.9, y + r * 0.75), P(x - r * 0.9, y + r * 0.75), close: true, fill: c-green, stroke: mark-stroke)
  } else if kind == "circle" {
    draw.circle(P(x, y), radius: 5.6 * u, fill: col, stroke: mark-stroke)
  } else if kind == "cross" {
    let r = 5.6
    let st = stroke(paint: c-ink, thickness: 1.6pt)
    draw.line(P(x - r, y - r), P(x + r, y + r), stroke: st)
    draw.line(P(x - r, y + r), P(x + r, y - r), stroke: st)
  }
}

#canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(619, 512), fill: white, stroke: none)

  // ---------------- 网格线 ----------------
  for p in range(0, 6) {
    draw.line(P(X(p), 24), P(X(p), 419), stroke: grid-stroke)
  }
  for k in range(0, 7) {
    draw.line(P(111, Y(k * 5)), P(602, Y(k * 5)), stroke: grid-stroke)
  }

  // ---------------- 坐标框 ----------------
  draw.rect(P(111, 24), P(602, 419), stroke: frame-stroke)

  // ---------------- 各温度系列的拟合（实线）与预测（虚线） ----------------
  // 所有直线均从原点 (p=0, flux=0) 出发，实线终止于 p=4 的拟合值，
  // 虚线终止于 p=4 的预测值（略长以延伸到绘图边界附近）。
  for s in series {
    let col = s.col
    // 模型拟合：实线
    draw.line(
      P(X(0), Y(0)),
      P(X(4), Y(s.fit4)),
      stroke: stroke(paint: col, thickness: 1.5pt),
    )
    // 模型预测：虚线
    draw.line(
      P(X(0), Y(0)),
      P(X(4), Y(s.pred4)),
      stroke: stroke(paint: col, thickness: 1.5pt, dash: (7pt, 4.5pt)),
    )
  }

  // ---------------- 实验数据点 ----------------
  for s in series {
    marker(X(0), Y(0), s.kind, s.col)
    for i in range(4) {
      let p = i + 1
      marker(X(p), Y(s.vals.at(i)), s.kind, s.col)
    }
  }

  // ---------------- 坐标轴刻度与标签 ----------------
  // 横轴 0–5
  for p in range(0, 6) {
    draw.line(P(X(p), 419), P(X(p), 419 + 6), stroke: frame-stroke)
    draw.content(P(X(p), 444), text(size: 11pt, fill: c-ink, [#p]), anchor: "center")
  }
  // 纵轴 0–30（间隔 5）
  for k in range(0, 7) {
    let v = k * 5
    draw.line(P(111, Y(v)), P(111 - 6, Y(v)), stroke: frame-stroke)
    draw.content(P(88, Y(v)), text(size: 11pt, fill: c-ink, [#v]), anchor: "east")
  }
  // 横轴标题
  draw.content(
    P((111 + 602) / 2, 483),
    text(size: 12.5pt, weight: "bold", fill: c-ink, [Pressure p [bar]]),
    anchor: "center",
  )
  // 纵轴标题（旋转 -90°）
  draw.content(
    P(31, (24 + 419) / 2),
    text(
      size: 12.5pt,
      weight: "bold",
      fill: c-ink,
      rotate(-90deg, reflow: true, [Flux [Lm#super[-2]h#super[-1]]]),
    ),
    anchor: "center",
  )

  // ---------------- 左上角说明框 ----------------
  draw.rect(
    P(133, 36),
    P(379, 114),
    radius: 8 * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.5pt),
  )
  draw.content(P(147, 59), text(size: 10.5pt, fill: c-ink, [experimental: data points]), anchor: "west")
  draw.content(P(147, 81), text(size: 10.5pt, fill: c-ink, [model fit:]), anchor: "west")
  draw.line(P(319, 81), P(365, 81), stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.content(P(147, 103), text(size: 10.5pt, fill: c-ink, [model prediction:]), anchor: "west")
  draw.line(
    P(319, 103),
    P(365, 103),
    stroke: stroke(paint: c-ink, thickness: 1.6pt, dash: (7pt, 4.5pt)),
  )

  // ---------------- 右下角温度图例框 ----------------
  draw.rect(
    P(485, 255),
    P(590, 410),
    radius: 8 * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.5pt),
  )
  for i in range(6) {
    let s = series.at(i)
    let yy = 272 + i * 25
    marker(503, yy, s.kind, s.col)
    if s.kind == "cross" {
      // 图例中 45 °C 的符号略小，避免压到文字
      draw.content(P(520, yy), text(size: 10.5pt, fill: c-ink, [#s.temp]), anchor: "west")
    } else {
      draw.content(P(520, yy), text(size: 10.5pt, fill: c-ink, [#s.temp]), anchor: "west")
    }
  }
})
