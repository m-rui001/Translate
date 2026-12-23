// =====================================================================
// 图 6.16 —— 不同设计方案（Design ID 1–4）的产品单位成本曲线
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_16.png（654×524 px）
//
// 采用 CeTZ 逐点按原图像素量取绘制：坐标以原图像素为单位（左上原点，y 向下），
// 由 P(x, y) 换算到画布；曲线数据在 x=1/2/3/4 四个离散位置由 PIL 实测像素反算
// 为成本值（y 轴：6 → 9.5，线性），颜色取原图对应曲线像素。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 654×524，宽 15 cm，保持原图宽高比
#let W = 15
#let u = W / 654
#let H = 524
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 绘图区像素范围（由 PIL 实测：左/右/上/下边框）
#let px-l = 88.0
#let px-r = 635.0
#let px-t = 24.0
#let px-b = 439.5

// 数据坐标 → 像素坐标
// x：设计编号 1–4；y：成本 6–9.5
#let X(i) = px-l + (i - 1) * (px-r - px-l) / 3
#let Y(v) = px-b - (v - 6) * (px-b - px-t) / 3.5

// 常用颜色（取自原图像素）
#let c-axis = rgb("#1f1d1e")
#let c-grid = rgb("#b8b8b8")

// MATLAB 风格调色板 + 原图出现的高饱和色
#let blue = rgb("#0e7ec6")
#let cyan = rgb("#0eaee5")
#let green = rgb("#89c763")
#let red = rgb("#ed1c24")
#let yellow = rgb("#fdbd29")
#let black = rgb("#221f20")
#let gray = rgb("#6d6e70")
#let dgray = rgb("#7d7e80")
#let teal = rgb("#1e5e77")
#let orange = rgb("#ed6a1e")
#let purple = rgb("#7e2f8e")

// 每条曲线 = (x=1, x=2, x=3, x=4 的成本值, 颜色)
// 数值由原图对应列像素位置反算（上下密集处取代表线，保持整体分布与走势）
#let curves = (
  // 两条显著偏离的高成本曲线（在 x=3 处急降至主簇顶部）
  (9.07, 9.24, 7.53, 7.94, green),
  (8.94, 9.12, 7.89, 8.08, cyan),
  // 中上部几条特殊走向的曲线
  (7.62, 7.82, 7.55, 7.88, rgb("#b5c832")),
  (7.50, 7.57, 7.71, 8.05, black),
  (7.42, 7.52, 7.63, 7.88, dgray),
  (7.36, 7.39, 7.62, 7.90, green),
  (7.32, 7.54, 7.64, 7.82, red),
  (7.28, 7.50, 7.60, 7.80, gray),
  (7.24, 7.50, 7.65, 7.86, yellow),
  // 主簇（x=1 处 6.5–7.2 区间密排，x=4 处 7.65–8.05）
  (7.18, 7.37, 7.72, 8.02, dgray),
  (7.05, 7.30, 7.68, 7.96, teal),
  (7.00, 7.21, 7.70, 7.98, blue),
  (6.96, 7.18, 7.61, 7.85, red),
  (6.93, 7.14, 7.66, 7.92, teal),
  (6.91, 7.12, 7.58, 7.80, dgray),
  (6.88, 7.09, 7.55, 7.82, orange),
  (6.85, 7.06, 7.50, 7.76, yellow),
  (6.80, 7.01, 7.64, 7.88, black),
  (6.75, 6.95, 7.54, 7.80, cyan),
  (6.72, 6.97, 7.56, 8.00, blue),
  (6.70, 6.93, 7.60, 7.84, black),
  (6.67, 6.90, 7.52, 7.78, red),
  (6.62, 6.88, 7.47, 7.72, red),
  (6.59, 6.84, 7.55, 7.80, black),
  (6.54, 6.80, 7.50, 7.75, gray),
  (6.50, 6.78, 7.42, 7.68, dgray),
)

// y 轴刻度值（原图 6–9.5，步长 0.5）
#let yticks = (6, 6.5, 7, 7.5, 8, 8.5, 9, 9.5)
// x 轴刻度
#let xticks = (1, 2, 3, 4)

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(654, H), fill: white, stroke: none)

  // --- 网格线（水平 + 垂直） ---
  for v in yticks {
    if v > 6 and v < 9.5 {
      draw.line(P(px-l, Y(v)), P(px-r, Y(v)), stroke: 0.7pt + c-grid)
    }
  }
  for i in xticks {
    if i > 1 and i < 4 {
      draw.line(P(X(i), px-t), P(X(i), px-b), stroke: 0.7pt + c-grid)
    }
  }

  // --- 曲线 ---
  for c in curves {
    let pts = ((1, c.at(0)), (2, c.at(1)), (3, c.at(2)), (4, c.at(3)))
    let path = ()
    for (i, v) in pts {
      path.push(P(X(i), Y(v)))
    }
    draw.line(..path, stroke: 1.3pt + c.at(4), join: "round")
  }

  // --- 坐标轴边框 ---
  draw.rect(P(px-l, px-t), P(px-r, px-b), stroke: 1.0pt + c-axis, fill: none)

  // --- 刻度线（朝内，四边）与坐标标签 ---
  for v in yticks {
    let y = Y(v)
    draw.line(P(px-l, y), P(px-l + 5, y), stroke: 0.8pt + c-axis)
    draw.line(P(px-r, y), P(px-r - 5, y), stroke: 0.8pt + c-axis)
    // 刻度文字（6 写 "6"，其余保留一位小数或整数）
    let lab = if v == int(v) { str(int(v)) } else { str(v) }
    draw.content(P(px-l - 8, y), anchor: "east", text(size: 12pt, fill: c-axis, lab))
  }
  for i in xticks {
    let x = X(i)
    draw.line(P(x, px-b), P(x, px-b - 5), stroke: 0.8pt + c-axis)
    draw.line(P(x, px-t), P(x, px-t + 5), stroke: 0.8pt + c-axis)
    draw.content(P(x, px-b + 8), anchor: "north", text(size: 12pt, fill: c-axis, str(i)))
  }

  // --- 轴标题 ---
  // y 轴标题：竖排逆时针旋转 90°
  draw.content(
    P(25, (px-t + px-b) / 2),
    anchor: "center",
    text(size: 13pt, fill: c-axis, rotate(-90deg, reflow: true)[Cost per kg of Product]),
  )
  // x 轴标题
  draw.content(P((px-l + px-r) / 2, 478), anchor: "center", text(size: 13pt, fill: c-axis)[Design ID])
})
