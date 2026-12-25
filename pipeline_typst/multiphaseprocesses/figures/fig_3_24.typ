// =====================================================================
// 图 3.24 —— 正构烷烃-水体系界面张力随温度变化图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_24.png（620×502 px）
//
// 内容：三条二次曲线与两类实验点：
//   n-decane（红）：实心方块 + 红色曲线
//   n-heptane（黑）：实心方块 / 空心圆 + 黑色曲线
//   n-hexane（蓝）：实心方块 / 空心圆 + 蓝色曲线
// 坐标框：x 轴 T/K（280→360 K），y 轴 σ^LLE / mN·m^-1（44→54）。
// 原图内刻度朝内，主刻度长 9 px、次刻度长 5 px，刻度间距 20 K / 2 mN·m^-1。
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：620 : 502，宽 14 cm
#let u = 14 / 620
#set page(width: 14cm, height: 502 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.81pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm

// 调色板（取自原图）
#let c-ink   = rgb("#221F20") // 坐标轴、黑色数据与黑线
#let c-red   = rgb("#ED1C24") // n-decane
#let c-cyan  = rgb("#0EAEE5") // n-hexane

// ---------------------------------------------------------------------
// 几何常量（原图像素）
// ---------------------------------------------------------------------
#let fx0 = 109  // 坐标框左边界
#let fx1 = 607  // 坐标筐右边界
#let fy0 = 12   // 坐标框上边界
#let fy1 = 413  // 坐标框下边界

// 三条曲线的二次拟合系数 y = a x² + b x + c（由原图曲线像素拟合）
#let red-co  = (-7.98e-5, 6.013e-1, -29.11)
#let cyan-co = (4.84e-4, 2.706e-1, 71.34)
#let blk-co  = (3.45e-4, 3.628e-1, 44.58)

// 二次曲线：按 6 px 步长采样成折线（足够平滑）
#let qline(co, x0, x1, col, thick) = {
  let pts = ()
  let x = x0
  while x <= x1 {
    let y = co.at(0) * x * x + co.at(1) * x + co.at(2)
    pts.push(P(x, y))
    x += 6
  }
  // 补上右端点，保证曲线画到精确终点
  let y1 = co.at(0) * x1 * x1 + co.at(1) * x1 + co.at(2)
  pts.push(P(x1, y1))
  draw.line(..pts, stroke: stroke(paint: col, thickness: L(thick)))
}

// 实心方块（边长 s px）
#let sq(cx, cy, s, col) = {
  draw.rect(
    P(cx - s / 2, cy - s / 2),
    P(cx + s / 2, cy + s / 2),
    fill: col,
    stroke: none,
  )
}

// 空心圆（白底 + 彩色描边，半径 r px）
#let circ(cx, cy, r, col, thick: 2.2) = {
  draw.circle(
    P(cx, cy),
    radius: r * u,
    fill: white,
    stroke: stroke(paint: col, thickness: L(thick)),
  )
}

// 刻度线（朝内）：水平轴上竖线、竖直轴上横线
#let tick-x(x, len) = draw.line(P(x, fy1), P(x, fy1 - len), stroke: stroke(paint: c-ink, thickness: L(2)))
#let tick-y(y, len) = draw.line(P(fx0, y), P(fx0 + len, y), stroke: stroke(paint: c-ink, thickness: L(2)))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(620, 502), fill: white, stroke: none)

  // --- 坐标框 ---
  draw.rect(P(fx0, fy0), P(fx1, fy1), fill: none, stroke: stroke(paint: c-ink, thickness: L(2.4)))

  // --- 刻度（朝内） ---
  // x 轴主刻度：280, 300, 320, 340, 360 K；次刻度位于相邻两主刻度中点
  for x in (159, 258.5, 358, 457.5, 557) { tick-x(x, 9) }
  for x in (208.5, 308.5, 408, 507) { tick-x(x, 5) }
  // y 轴主刻度：54, 52, 50, 48, 46, 44；次刻度位于相邻两主刻度中点
  for y in (46, 113, 180, 246.5, 313, 380) { tick-y(y, 9) }
  for y in (79.5, 146, 213, 279.5, 346.5) { tick-y(y, 5) }

  // --- 刻度数字 ---
  // x 轴刻度数字（位于框下方居中）
  for (x, t) in ((159, "280"), (258.5, "300"), (358, "320"), (457.5, "340"), (557, "360")) {
    draw.content(P(x, 431), anchor: "center", text(size: L(19), fill: c-ink, t))
  }
  // y 轴刻度数字（位于框左侧右对齐）
  for (y, t) in ((46, "54"), (113, "52"), (180, "50"), (246.5, "48"), (313, "46"), (380, "44")) {
    draw.content(P(100, y), anchor: "east", text(size: L(19), fill: c-ink, t))
  }

  // --- 坐标轴名称 ---
  // x 轴：T/K
  draw.content(P(359, 478), anchor: "center", text(size: L(21), fill: c-ink)[T/K])
  // y 轴：σ^LLE / mN·m^-1（整行逆时针旋转 90°，自下而上阅读）
  draw.content(
    P(24.5, 209.5),
    anchor: "center",
    rotate(-90deg, reflow: true,
      text(size: L(21), fill: c-ink)[σ#super[LLE] / mN·m#super[−1]],
    ),
  )

  // --- 三条拟合曲线（原图中三条线均画到 T≈360 K、px 556 处） ---
  qline(red-co, 160, 556, c-red, 2.4)
  qline(cyan-co, 158, 556, c-cyan, 2.4)
  qline(blk-co, 160, 556, c-ink, 2.4)

  // --- 数据点（按原图叠放次序：先实心方块，再空心圆） ---
  // n-decane：红色实心方块（14 个）
  for (x, y) in (
    (174, 80.5), (199.5, 90.5), (224, 101.5), (249.5, 113.5), (262, 120.5),
    (274.5, 129), (286.5, 137.5), (299, 144), (311, 152), (323.5, 168.5),
    (349, 175.5), (373.5, 187), (398.5, 197.5), (423.5, 205.5),
  ) { sq(x, y, 10, c-red) }

  // n-hexane：蓝色实心方块（10 个）
  for (x, y) in (
    (175, 132), (200, 142.5), (262, 176), (274, 182.5), (287, 190),
    (299, 198.5), (311, 207), (323.5, 215.5), (348.5, 229), (374, 242),
  ) { sq(x, y, 10, c-cyan) }

  // n-heptane：黑色实心方块（5 个，位于曲线左侧上部）
  for (x, y) in (
    (200, 126.5), (250, 155), (262, 164.5), (287, 176), (312, 192),
  ) { sq(x, y, 9.5, c-ink) }

  // n-heptane：黑色空心圆（11 个）
  for (x, y) in (
    (225, 136), (250, 150), (275, 167), (298.5, 184), (324, 193),
    (349, 211), (374, 226), (399, 240), (424.5, 255), (449, 267), (473.4, 290.4),
  ) { circ(x, y, 5.6, c-ink) }

  // n-hexane：蓝色空心圆（9 个）
  for (x, y) in (
    (225.5, 152), (250, 164), (275, 176), (299, 190),
    (324, 204.5), (349, 218), (374, 231), (399, 248.5), (423.3, 283.1),
  ) { circ(x, y, 5.6, c-cyan) }

  // --- 曲线名称 ---
  draw.content(P(332, 114), anchor: "west", text(size: L(19), fill: c-red)[正癸烷])
  draw.content(P(155, 193), anchor: "west", text(size: L(19), fill: c-ink)[正庚烷])
  draw.content(P(278, 262), anchor: "west", text(size: L(19), fill: c-cyan)[正己烷])
})
