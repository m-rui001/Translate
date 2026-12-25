// =====================================================================
// 图 3.19 —— 分配系数 κ_i 随碳数 C_n 变化的散点与拟合曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_19.png（612×500 px）
//
// 四组数据系列（自上而下）：
//   * 橙色圆点：尾基/表面活性剂相关组分（n=4..12, 14, 16）；
//   * 绿色方块：另一组分（n=4..8, 10, 12, 14, 16, 18）；
//   * 蓝色三角：水相分配相关（n=4..10, 12）；
//   * 红色菱形：组分 i（n=4..7, 10, 12, 14, 15）。
// 每组数据配有一条二次多项式拟合黑实线（拟合系数由原图数据点最小二乘得到，
// 与原图曲线逐点吻合）。
//
// 坐标系：原图绘图框 x ∈ [96, 599] px ↔ C_n ∈ [3, 19]；
//         y ∈ [12, 396] px ↔ κ_i·10^18 ∈ [4.49, 0]（85.5 px / 单位）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 612×500，宽 14.5 cm
#let u = 14.5 / 612
#set page(width: 14.5cm, height: 500 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.94pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#222222") // 坐标框、刻度、曲线、文字
#let c-orange = rgb("#FDBD29") // 橙色圆点
#let c-green  = rgb("#89C763") // 绿色方块
#let c-red    = rgb("#ED1C24") // 红色菱形
#let c-blue   = rgb("#0EAEE5") // 蓝色三角

// ---------------------------------------------------------------------
// 绘图框与坐标换算常量（原图像素）
// ---------------------------------------------------------------------
#let x0 = 96       // 绘图框左边界（C_n = 3）
#let x1 = 599      // 绘图框右边界（C_n = 19）
#let y0 = 12       // 绘图框上边界（约 4.49）
#let y1 = 396      // 绘图框下边界（0）
#let n-min = 3
#let n-max = 19
#let px-per-n = (x1 - x0) / (n-max - n-min) // 31.4375 px / 每个碳数
#let px-per-y = 85.5                         // 每单位 κ 对应的像素数

// 数据坐标 (n, κ) → 原图像素坐标
#let D(n, v) = (x0 + (n - n-min) * px-per-n, y1 - v * px-per-y)
// 数据坐标 → 画布坐标（直接得到 cm 坐标）
#let C(n, v) = {
  let (px, py) = D(n, v)
  P(px, py)
}

// ---------------------------------------------------------------------
// 原始数据点（从原图标记中心逐点量取）
// ---------------------------------------------------------------------
#let data-orange = ((4, 0.509), (5, 0.556), (6, 0.731), (7, 0.860), (8, 1.047),
  (9, 1.234), (10, 1.421), (11, 1.632), (12, 1.854), (14, 2.596), (16, 3.374))
#let data-green = ((4, 0.357), (5, 0.450), (6, 0.544), (7, 0.678), (8, 0.836),
  (10, 1.175), (12, 1.690), (14, 2.292), (16, 2.871), (18, 3.585))
#let data-red = ((4, 0.152), (5, 0.222), (6, 0.292), (7, 0.392), (10, 0.754),
  (12, 1.175), (14, 1.743), (15, 2.041))
#let data-blue = ((4, 0.19), (5, 0.25), (6, 0.36), (7, 0.44), (8, 0.57),
  (9, 0.71), (10, 0.88), (12, 1.28))

// 四条拟合曲线的二次系数 (a, b, c)：κ(n) = a·n² + b·n + c
#let fit-orange = (0.01446, -0.05403, 0.50813)
#let fit-green  = (0.01094, -0.00815, 0.20541)
#let fit-red    = (0.01374, -0.09279, 0.33409)
#let fit-blue   = (0.00937, -0.01428, 0.09145)

// ---------------------------------------------------------------------
// 基础图形：数据标记
// ---------------------------------------------------------------------
// 橙色圆点（半径 8.5 px）
#let m-circle(n, v) = {
  let (px, py) = D(n, v)
  draw.circle(P(px, py), radius: 8.5 * u, fill: c-orange, stroke: none)
}
// 绿色方块（边长 17 px）
#let m-square(n, v) = {
  let (px, py) = D(n, v)
  draw.rect(P(px - 8.5, py - 8.5), P(px + 8.5, py + 8.5), fill: c-green, stroke: none)
}
// 蓝色上三角（底宽 17 px、高 16 px，中心在数据点）
#let m-triangle(n, v) = {
  let (px, py) = D(n, v)
  draw.line(
    P(px, py - 8.5),
    P(px + 8.5, py + 7.5),
    P(px - 8.5, py + 7.5),
    close: true,
    fill: c-blue,
    stroke: none,
  )
}
// 红色菱形（半对角线 9 px）
#let m-diamond(n, v) = {
  let (px, py) = D(n, v)
  draw.line(
    P(px, py - 9),
    P(px + 9, py),
    P(px, py + 9),
    P(px - 9, py),
    close: true,
    fill: c-red,
    stroke: none,
  )
}

// 二次拟合曲线：在 n ∈ [3.83, 18] 上按 0.2 步长采样折线
#let fit-curve(coef) = {
  let (a, b, c) = coef
  let pts = ()
  let n = 3.83
  while n <= 18.001 {
    pts.push(C(n, a * n * n + b * n + c))
    n += 0.2
  }
  draw.line(..pts, stroke: stroke(paint: c-ink, thickness: 1.25pt))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布为原图范围 (0,0)~(612,500)
  draw.rect(P(0, 0), P(612, 500), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 数据标记（原图绘制顺序：蓝 → 绿 → 橙 → 红；曲线压在最上层）
  // -------------------------------------------------------------------
  for (n, v) in data-blue { m-triangle(n, v) }
  for (n, v) in data-green { m-square(n, v) }
  for (n, v) in data-orange { m-circle(n, v) }
  for (n, v) in data-red { m-diamond(n, v) }

  // -------------------------------------------------------------------
  // 2. 四条黑色拟合曲线（叠加在标记之上，与原图一致）
  // -------------------------------------------------------------------
  fit-curve(fit-blue)
  fit-curve(fit-red)
  fit-curve(fit-green)
  fit-curve(fit-orange)

  // -------------------------------------------------------------------
  // 3. 坐标框与刻度
  // -------------------------------------------------------------------
  let frame-stroke = stroke(paint: c-ink, thickness: 1.4pt)
  draw.rect(P(x0, y0), P(x1, y1), stroke: frame-stroke)
  // X 轴刻度：n = 3..19，每个整数一条向内的刻度线；偶数为主刻度（长 10 px），奇数次刻度（长 5 px）
  for n in range(3, 20) {
    let px = x0 + (n - n-min) * px-per-n
    let len = if calc.even(n) { 10 } else { 5 }
    draw.line(P(px, y1), P(px, y1 - len), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  }
  // Y 轴刻度：v = 0..4（每 0.5 一条）；整数为主刻度，半整数为次刻度
  for k in range(0, 9) {
    let v = k / 2
    let py = y1 - v * px-per-y
    let len = if calc.even(k) { 10 } else { 5 }
    draw.line(P(x0, py), P(x0 + len, py), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  }
  // 上边框与右边框的对向刻度（原图四边均有向内刻度）
  for n in range(3, 20) {
    let px = x0 + (n - n-min) * px-per-n
    let len = if calc.even(n) { 10 } else { 5 }
    draw.line(P(px, y0), P(px, y0 + len), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  }
  for k in range(0, 9) {
    let v = k / 2
    let py = y1 - v * px-per-y
    let len = if calc.even(k) { 10 } else { 5 }
    draw.line(P(x1, py), P(x1 - len, py), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  }

  // -------------------------------------------------------------------
  // 4. 刻度数字
  // -------------------------------------------------------------------
  // X 轴数字（4, 6, …, 18），位于框下方居中
  for n in range(4, 19, step: 2) {
    let px = x0 + (n - n-min) * px-per-n
    draw.content(P(px, 419), text(size: 7.57pt, fill: c-ink)[#n], anchor: "center")
  }
  // Y 轴数字（0..4），位于框左侧右对齐
  for v in range(0, 5) {
    let py = y1 - v * px-per-y
    draw.content(P(85, py), text(size: 7.57pt, fill: c-ink)[#v], anchor: "east")
  }

  // -------------------------------------------------------------------
  // 5. 坐标轴标题
  // -------------------------------------------------------------------
  // X 轴标题：C_n / -
  draw.content(
    P(347, 466),
    text(size: 8.83pt, fill: c-ink)[C#sub[n]/-],
    anchor: "center",
  )
  // Y 轴标题（逆时针旋转 90°）：κ_i·10^18 / Jm^5·mol^-2
  draw.content(
    P(30, 206),
    rotate(-90deg, origin: center, reflow: false, box(width: 0pt, align(center, text(size: 8.2pt, fill: c-ink)[κ#sub[i]·10#super[18] / Jm#super[5]·mol#super[−2]]))),
    anchor: "center",
  )
})
