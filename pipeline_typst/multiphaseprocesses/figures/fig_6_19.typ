// =====================================================================
// 图 6.19 —— 两组设计方案（Design ID 1–4）的产品单位成本对比（双面板）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_19.png（1045×419 px）
//
// 两个并排面板均由 CeTZ 按原图像素坐标绘制；曲线数据在 x = 1/2/3/4 处
// 由 PIL 实测各色线像素位置后反算为成本值（y 轴 6–9.5，线性）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1045×419，宽 18 cm
#let W = 18
#let u = W / 1045
#let H = 419
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 绘图区垂直范围（两面板相同，PIL 实测）
#let px-t = 21.0
#let px-b = 350.0
// 左/右面板的水平范围
#let l-l = 70.0
#let l-r = 502.0
#let r-l = 596.0
#let r-r = 1027.0

// 数据坐标 → 像素坐标
#let Y(v) = px-b - (v - 6) * (px-b - px-t) / 3.5
#let XL(i) = l-l + (i - 1) * (l-r - l-l) / 3
#let XR(i) = r-l + (i - 1) * (r-r - r-l) / 3

// 颜色（取自原图像素）
#let c-axis = rgb("#1f1d1e")
#let c-grid = rgb("#b8b8b8")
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

#let yticks = (6, 6.5, 7, 7.5, 8, 8.5, 9, 9.5)
#let xticks = (1, 2, 3, 4)

// 左面板曲线： (x1, x2, x3, x4, 颜色)
#let curves-left = (
  (7.59, 7.82, 7.86, 8.33, cyan),
  (7.56, 7.79, 7.45, 7.95, green),
  (7.13, 7.40, 7.55, 8.29, yellow),
  (7.05, 7.35, 7.50, 8.27, orange),
  (7.02, 7.32, 7.58, 8.25, dgray),
  (7.00, 7.30, 7.62, 8.21, black),
  (6.89, 7.36, 7.66, 8.15, green),
  (6.84, 7.32, 7.60, 8.10, blue),
  (6.71, 7.28, 7.53, 8.13, red),
  (6.65, 7.26, 7.50, 8.00, yellow),
  (6.59, 7.27, 7.46, 8.10, black),
  (6.55, 7.30, 7.45, 7.98, teal),
  (6.53, 7.25, 7.39, 8.05, red),
  (6.47, 7.25, 7.52, 8.02, black),
  (6.41, 7.24, 7.48, 7.95, gray),
  (6.36, 7.23, 7.44, 7.88, blue),
)

// 右面板曲线
#let curves-right = (
  (7.28, 7.52, 7.86, 8.36, cyan),
  (7.23, 7.48, 7.78, 8.30, green),
  (7.07, 7.33, 7.75, 8.27, yellow),
  (6.98, 7.30, 7.70, 8.18, red),
  (6.93, 7.20, 7.65, 8.15, black),
  (6.90, 7.18, 7.60, 8.07, gray),
  (6.85, 7.14, 7.55, 8.04, red),
  (6.80, 7.10, 7.62, 8.00, black),
  (6.75, 7.08, 7.58, 8.10, green),
  (6.70, 7.12, 7.48, 7.90, orange),
  (6.65, 7.05, 7.50, 7.96, black),
  (6.63, 7.02, 7.55, 7.92, teal),
  (6.62, 6.98, 7.42, 7.86, dgray),
  (6.58, 7.00, 7.45, 7.88, blue),
)

// 绘制单个面板：范围 (xl, xr)、数据、该面板的 x 像素换算函数
#let panel(xl, xr, curves, Xfn, label-x) = {
  let xc = (xl + xr) / 2
  // 网格
  for v in yticks {
    if v > 6 and v < 9.5 {
      draw.line(P(xl, Y(v)), P(xr, Y(v)), stroke: 0.55pt + c-grid)
    }
  }
  for i in xticks {
    if i > 1 and i < 4 {
      draw.line(P(Xfn(i), px-t), P(Xfn(i), px-b), stroke: 0.55pt + c-grid)
    }
  }
  // 曲线
  for c in curves {
    let path = ()
    for (i, v) in ((1, c.at(0)), (2, c.at(1)), (3, c.at(2)), (4, c.at(3))) {
      path.push(P(Xfn(i), Y(v)))
    }
    draw.line(..path, stroke: 1.0pt + c.at(4), join: "round")
  }
  // 边框
  draw.rect(P(xl, px-t), P(xr, px-b), stroke: 0.8pt + c-axis, fill: none)
  // 刻度
  for v in yticks {
    let lab = if v == int(v) { str(int(v)) } else { str(v) }
    draw.line(P(xl, Y(v)), P(xl + 4, Y(v)), stroke: 0.6pt + c-axis)
    draw.line(P(xr, Y(v)), P(xr - 4, Y(v)), stroke: 0.6pt + c-axis)
    draw.content(P(xl - 6, Y(v)), anchor: "east", text(size: 11pt, fill: c-axis, lab))
  }
  for i in xticks {
    draw.line(P(Xfn(i), px-b), P(Xfn(i), px-b - 4), stroke: 0.6pt + c-axis)
    draw.line(P(Xfn(i), px-t), P(Xfn(i), px-t + 4), stroke: 0.6pt + c-axis)
    draw.content(P(Xfn(i), px-b + 7), anchor: "north", text(size: 11pt, fill: c-axis, str(i)))
  }
  // 轴标题
  draw.content(
    P(xc, 390),
    anchor: "center",
    text(size: 11.5pt, fill: c-axis)[Design ID],
  )
  draw.content(
    P(label-x, (px-t + px-b) / 2),
    anchor: "center",
    text(size: 11.5pt, fill: c-axis, rotate(-90deg, reflow: true)[Cost per kg of Product]),
  )
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1045, H), fill: white, stroke: none)

  panel(l-l, l-r, curves-left, XL, 23)
  panel(r-l, r-r, curves-right, XR, 548)
})
