// =====================================================================
// 图 4.4 —— 比传质面积 a 随搅拌频率 n 的变化（四种气体体系、两个温度）
// （CeTZ 手工重绘：四组散点 + 右下角图例表）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_4.png（683×538 px）
//
// 绘制约定：坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 换算到
// 画布坐标（cm，y 向上）。数据点由原图标记中心量取：
//   a_react = 菱形，a_abs = 圆点；蓝色 95 °C，红色 105 °C。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 683 : 538，宽 14 cm
#let W = 683
#let H = 538
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-blue  = rgb("#0EAEE5") // 95 °C
#let c-red   = rgb("#ED1C24") // 105 °C
#let c-grid  = rgb("#BBBDC0") // 网格线
#let c-ink   = rgb("#221F20") // 坐标轴、文字、标记描边

#let axis-stroke = stroke(paint: c-ink, thickness: 1.1pt)
#let grid-stroke = stroke(paint: c-grid, thickness: 0.9pt)
#let mark-stroke = stroke(paint: c-ink, thickness: 0.9pt)
#let tick-text(body) = text(size: 15.3pt, fill: c-ink, body)
#let axis-title(body) = text(size: 14.9pt, fill: c-ink, weight: "bold", body)
#let legend-text(body) = text(size: 15.8pt, fill: c-ink, body)
#let legend-head(body) = text(size: 11.5pt, fill: c-ink, body)
#let legend-sub(body) = text(size: 8.6pt, fill: c-ink, body)

// ---------------------------------------------------------------------
// 坐标换算：绘图区（原图像素）
//   x：400 rpm → 114.5 px，1000 rpm → 646.5 px
//   y：0 → 443.0 px，140 → 21.5 px
// ---------------------------------------------------------------------
#let xr = (l: 114.5, r: 646.5)
#let yr = (b: 443.0, t: 21.5)
#let X(n) = xr.l + (n - 400) / 600 * (xr.r - xr.l)
#let Y(a) = yr.b - a / 140 * (yr.b - yr.t)

// 旋转文字（reflow 使布局盒按旋转后尺寸计算，不越出画布）
#let rot-text(body, ang) = rotate(ang, reflow: true, body)

// ---------------------------------------------------------------------
// 数据标记（`r` 为半径 / 半对角线，单位 px）
// ---------------------------------------------------------------------
#let circle-mk(x, y, col, r: 7.2) = draw.circle(P(x, y), radius: r * u, fill: col, stroke: mark-stroke)
#let diamond-mk(x, y, col, r: 7.6) = draw.line(
  P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: col, stroke: mark-stroke)

// 坐标框架：网格 + 四周边框 + 内向刻度
//   横轴：每 20 rpm 一条小刻度（长 4 px），每 100 rpm 一条大刻度（长 7 px），标签每 100 rpm
//   纵轴：每 4 一条小刻度（长 7 px），每 20 一条大刻度（长 10 px），标签每 20
#let draw-frame() = {
  // 水平网格线（20–120）
  for v in range(1, 7) {
    let y = Y(v * 20)
    draw.line(P(xr.l, y), P(xr.r, y), stroke: grid-stroke)
  }
  // 竖直网格线（500–900；最右 1000 与右边框重合）
  for v in range(1, 6) {
    let x = X(400 + v * 100)
    draw.line(P(x, yr.t), P(x, yr.b), stroke: grid-stroke)
  }
  // 边框
  draw.rect(P(xr.l, yr.t), P(xr.r, yr.b), stroke: axis-stroke)
  // 横轴刻度（底部，向内）
  for k in range(1, 30) { // 420, 440, …, 1000
    let v = 400 + k * 20
    let len = if calc.rem(v, 100) == 0 { 7 } else { 4 }
    let x = X(v)
    draw.line(P(x, yr.b), P(x, yr.b - len), stroke: axis-stroke)
  }
  // 纵轴刻度（左侧，向内）
  for k in range(1, 35) { // 4, 8, …, 136
    let v = k * 4
    let len = if calc.rem(v, 20) == 0 { 10 } else { 7 }
    let y = Y(v)
    draw.line(P(xr.l, y), P(xr.l + len, y), stroke: axis-stroke)
  }
}

// 图例中的“线 + 标记”组合（线长 121 px，位于 y 行高上）
#let legend-sym(y, col, kind) = {
  let x0 = 419
  let x1 = 540
  draw.line(P(x0, y), P(x1, y), stroke: stroke(paint: col, thickness: 1.5pt))
  if kind == "diamond" { diamond-mk(445, y, col, r: 7.6) } else { circle-mk(512.5, y, col, r: 7.4) }
}

// ---------------------------------------------------------------------
// 数据（单位：rpm, m⁻¹）
//   红色 105 °C：450 / 550 / 650 / 750 rpm 各一组
//   蓝色 95 °C ：只有 550 / 650 / 750 rpm
// ---------------------------------------------------------------------
// 圆形 a_abs（先画，位于菱形下层）
#let circles = (
  (c-red, 450, 10.4), (c-red, 550, 38.9), (c-red, 650, 84.6), (c-red, 750, 118.2),
  (c-blue, 550, 43.6), (c-blue, 650, 100.3), (c-blue, 750, 128.9),
)
// 菱形 a_react（后画，压在圆形之上）
#let diamonds = (
  (c-red, 450, 10.0), (c-red, 550, 30.4), (c-red, 650, 83.1), (c-red, 750, 116.7),
  (c-blue, 550, 38.9), (c-blue, 650, 99.4), (c-blue, 750, 128.0),
)

#canvas({
  // 白底铺满整页（固定画布边界）
  draw.rect((0cm, 0cm), (14cm, -H * u * 1cm), fill: white, stroke: none)

  // ---- 框架、网格 ----
  draw-frame()

  // ---- 数据点 ----
  for (col, n, a) in circles { circle-mk(X(n), Y(a), col) }
  for (col, n, a) in diamonds { diamond-mk(X(n), Y(a), col) }

  // ---- 坐标轴刻度文字 ----
  for k in range(0, 7) { // 400…1000 rpm
    draw.content(P(X(400 + k * 100), 477), anchor: "center", tick-text(str(400 + k * 100)))
  }
  for k in range(0, 8) { // 0…140 m⁻¹
    draw.content(P(96, Y(k * 20)), anchor: "east", tick-text(str(k * 20)))
  }
  // 轴标题（粗体；纵轴标题竖排）
  draw.content(P(383, 508), anchor: "center", axis-title("Stirring frequency n [rpm]"))
  draw.content(P(27, 234), anchor: "center", rot-text(axis-title("Specific transfer area a [m⁻¹]"), -90deg))

  // ---- 图例：圆角框 + 表格线 + 文字与符号 ----
  draw.rect(P(416, 139.5), P(647, 424), radius: 11 * u, fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.8pt))
  // 表内分隔线：三条水平线（p 行下方、表头下方）与一条竖线（T 列左侧）
  draw.line(P(417, 314.5), P(646, 314.5), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(417, 351.5), P(646, 351.5), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(546.5, 314.5), P(546.5, 422), stroke: stroke(paint: c-ink, thickness: 0.9pt))

  // 体系列表（左对齐 x=433）
  draw.content(P(433, 166), anchor: "west", legend-text("1-dodecene"))
  draw.content(P(433, 200), anchor: "west", legend-text("decane"))
  draw.content(P(433, 232), anchor: "west", legend-text("DMF"))
  draw.content(P(433, 268), anchor: "west", legend-text("syngas"))
  draw.content(P(434, 298), anchor: "west", legend-text("p = 19 bar"))

  // 表头：a_react | a_abs | T（下标用较小字号）
  draw.content(P(422, 336), anchor: "west",
    legend-head([a#sub("react")]))
  draw.content(P(490, 336), anchor: "west",
    legend-head([a#sub("abs")]))
  draw.content(P(593, 332), anchor: "center", text(size: 12.5pt, fill: c-ink, "T"))

  // 两行温度符号
  legend-sym(368.5, c-blue, "diamond")
  legend-sym(368.5, c-blue, "circle")
  draw.content(P(597, 365), anchor: "center", legend-text("95 °C"))
  legend-sym(404.5, c-red, "diamond")
  legend-sym(404.5, c-red, "circle")
  draw.content(P(590, 404), anchor: "center", legend-text("105 °C"))
})
