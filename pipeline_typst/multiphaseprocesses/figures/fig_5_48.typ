// =====================================================================
// 图 5.48 —— 1-十二烯转化率 vs. 十三醛收率的选择性图 + 图例表（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_48.png（1062×532 px）
//
// 左侧为直角三角形式的选择性图：
//   * 横轴：1-Dodecen-Conversion / %（60~100，主刻度每 10、次刻度每 5）；
//   * 右纵轴：Tridecanal-Yield Y / %（50~80，主刻度每 10、次刻度每 5）；
//   * 斜边为图框边界；浅灰水平/竖直网格线对应主刻度；
//   * 深灰斜线为等选择性线（右轴截距 80,75,70,65,60,55%），
//     沿线标注 “Selectivity=80%”“S=75%”“S=70%”“S=65%”“S=60%”；
//   * 红色菱形折线（一组实验点）与黄色方块折线（另一组实验点），
//     另有一个红色空心方块与一个绿色五边形标记点；
// 右侧为图例表（原图截取自表格）：表头灰底 “Catalyst”…，各行给出
//   不同催化体系的符号与名称（本图按原图逐行重绘）。
//
// 约定：坐标沿用原图像素值（y 向下），由 P(x, y) 换算为画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1062 : 532，宽 24 cm
#let u = 24 / 1062
#set page(width: 24cm, height: 532 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11.5pt, fill: rgb("#221F20"), lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-ink   = rgb("#221F20") // 坐标轴、文字、粗斜边
#let c-grid  = rgb("#BBBFC0") // 浅灰网格与表头底色
#let c-diag  = rgb("#6E6E70") // 等选择性斜线（深灰）
#let c-red   = rgb("#ED1C24") // 红色数据系列
#let c-yel   = rgb("#FDBD29") // 黄色数据系列
#let c-grn   = rgb("#74B045") // 绿色五边形

#let axis-stroke = (paint: c-ink, thickness: 1.4pt, cap: "butt")
#let hyp-stroke  = (paint: c-ink, thickness: 2.7pt, cap: "butt", join: "miter")
#let grid-stroke = (paint: c-grid, thickness: 0.9pt)
#let diag-stroke = (paint: c-diag, thickness: 0.85pt)

// ---------------------------------------------------------------------
// 数据映射（由原图刻度标定）
//   C：转化率 %，x(C) = 26.5 + (C-60)*10.8
//   Y：收率 %，  y(Y) = 457.5 - (Y-50)*12.7
// ---------------------------------------------------------------------
#let X(C) = 26.5 + (C - 60) * 10.8
#let Y(Yv) = 457.5 - (Yv - 50) * 12.7

// 三角形斜边（图框边界）：自 (14,457.5) 至 (458.5,12.5)
#let HB(x) = 457.5 - (x - 14) * 1.0011 // 斜边在 x 处的 y
#let HX(y) = 14 + (457.5 - y) / 1.0011 // 斜边在 y 处的 x

// 右轴（x = 458.5）、下轴（y = 457.5）
#let xr = 458.5
#let yb = 457.5

// 旋转文字（沿等选择性线，约逆时针 39°；Typst 中负角度为逆时针）
#let rot-label(cx, cy, body, angle: -39deg) = draw.content(P(cx, cy), rotate(angle, reflow: true, body), anchor: "center")

// 菱形标记（实心）
#let diamond(cx, cy, r: 9, fill: c-red) = draw.line(
  P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy),
  close: true, fill: fill, stroke: none,
)
// 方块标记：`fill` 为 none 时仅描边
#let square(cx, cy, half: 8.5, fill: c-yel, stroke-w: 2.6pt, color: c-yel) = {
  let st = if fill == none { (paint: color, thickness: stroke-w, join: "miter") } else { none }
  draw.rect(P(cx - half, cy - half), P(cx + half, cy + half), fill: fill, stroke: st)
}
// 正五边形标记（实心，尖角朝上）
#let pentagon(cx, cy, r: 9, fill: c-grn) = {
  let pts = ()
  for k in range(5) {
    let a = (-90 + 72 * k) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满原图范围并固定画布边界
  draw.rect(P(0, 0), P(1062, 532), fill: white, stroke: none)

  // --- 网格：浅灰水平线（Y=80,70,60）与竖直线（C=70,80,90） ---
  for yv in (80, 70, 60) {
    let y = Y(yv)
    draw.line(P(HX(y), y), P(xr, y), stroke: grid-stroke)
  }
  for cv in (70, 80, 90) {
    let x = X(cv)
    draw.line(P(x, HB(x)), P(x, yb), stroke: grid-stroke)
  }

  // --- 等选择性斜线：自底轴截距到右轴截距 ---
  // (底轴 x, 右轴 y) 依次为 80%→75%→70%→65%→60%→55% 的选择性
  let diags = (
    (54.2, 76.5),   // 80%
    (98.7, 140),    // 75%
    (150.3, 203.5), // 70%
    (209.8, 267),   // 65%
    (278.5, 330.5), // 60%
    (361.5, 394),   // 55%
  )
  for (xb, yr) in diags {
    draw.line(P(xb, yb), P(xr, yr), stroke: diag-stroke)
  }

  // --- 坐标轴与图框斜边 ---
  draw.line(P(14, yb), P(xr, yb), stroke: axis-stroke) // 下轴
  draw.line(P(xr, 12.5), P(xr, yb), stroke: axis-stroke) // 右轴
  draw.line(P(14, yb), P(xr, 12.5), stroke: hyp-stroke) // 斜边（粗）

  // --- 刻度线（向内） ---
  // 下轴：每 5% 一条短刻度
  for cv in range(0, 9).map(i => 60 + 5 * i) {
    let x = X(cv)
    draw.line(P(x, yb - 7), P(x, yb), stroke: axis-stroke)
  }
  // 右轴：每 5% 一条短刻度
  for yv in range(0, 8).map(i => 50 + 5 * i) {
    let y = Y(yv)
    draw.line(P(xr - 7, y), P(xr, y), stroke: axis-stroke)
  }

  // --- 刻度数字 ---
  for cv in (60, 70, 80, 90, 100) {
    draw.content(P(X(cv), 470), text(size: 11.5pt, str(cv)), anchor: "north")
  }
  for yv in (80, 70, 60, 50) {
    draw.content(P(468, Y(yv) + 1), text(size: 11.5pt, str(yv)), anchor: "west")
  }

  // --- 坐标轴标题 ---
  draw.content(P(254, 510), text(size: 12pt, weight: "bold")[1-Dodecen-Conversion / %], anchor: "center")
  draw.content(P(513, 283), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[Tridecanal-Yield Y / %]), anchor: "center")

  // --- 红色系列：折线（菱形数据点的连线）+ 菱形点、实心方块点与空心方块点 ---
  // 折线次序：自底部起 →(332,374)→ 直接到 (425,217)（该点先折下至 (438,244) 再竖直升到 (446,198)）→ 顶部
  let red-pts = (
    (285, 456), (332.2, 374.1), (425.0, 217.3), (438.5, 244.2),
    (446.0, 197.6), (459.0, 72.5),
  )
  draw.line(..red-pts.map(p => P(..p)), stroke: (paint: c-red, thickness: 2.3pt, cap: "round", join: "round"))
  for p in red-pts.slice(1) {
    diamond(p.at(0), p.at(1), r: 7.6)
  }
  // 红色实心方块（位于红线左侧，独立标记）
  square(406.5, 290.5, half: 9.0, fill: c-red)
  // 红色空心方块（位于 (448,241.5)，与红色菱形相邻）
  square(448, 241.5, half: 6.6, fill: none, stroke-w: 2.0pt, color: c-red)

  // --- 黄色系列：折线 + 实心方块 + 空心方块 ---
  let yel-pts = (
    (301, 452), (423.5, 275.0), (453.5, 220.5), (459.0, 208.8),
  )
  draw.line(..yel-pts.map(p => P(..p)), stroke: (paint: c-yel, thickness: 2.3pt, cap: "round", join: "round"))
  // 实心黄方块（中段）
  square(423.5, 275.0, half: 6.5)
  // 实心黄方块（右上）与空心黄方块（其左下）
  square(459.0, 208.8, half: 6.5)
  square(453.5, 220.5, half: 7.8, fill: none, stroke-w: 2.0pt, color: c-yel)

  // --- 绿色五边形标记点 ---
  pentagon(291.3, 299.4, r: 9.5)

  // --- 等选择性线标注（旋转文字） ---
  rot-label(295, 231, text(size: 11.5pt)[Selectivity=80%])
  rot-label(323.5, 256.5, text(size: 11.5pt)[S=75%])
  rot-label(329, 308, text(size: 11.5pt)[S=70%])
  rot-label(334, 360, text(size: 11.5pt)[S=65%])
  rot-label(342, 411, text(size: 11.5pt)[S=60%])

  // --- 右侧图例表（原图为圆角外框、表头分隔线与一条竖向分隔线，
  //     中间两行带浅灰底纹；共三列：Reactor Design / Experiment / Simulation） ---
  let tbl-stroke = (paint: c-ink, thickness: 1.3pt, join: "round")
  // 中间两行的浅灰底纹（RSBR-CSTR b,# 与 c,* 两行）
  draw.rect(P(563, 140), P(1025, 250), fill: rgb("#EEEEEE"), stroke: none)
  // 圆角外框
  draw.rect(P(563, 14), P(1025, 311), fill: none, stroke: tbl-stroke, radius: 12 * u)
  // 表头下横线与列分隔竖线
  draw.line(P(563, 52.5), P(1025, 52.5), stroke: tbl-stroke)
  draw.line(P(771.5, 14), P(771.5, 311), stroke: tbl-stroke)

  // 表头（粗体，三列居中）
  draw.content(P(667, 34), text(size: 12.5pt, weight: "bold")[Reactor Design], anchor: "center")
  draw.content(P(836, 34), text(size: 12.5pt, weight: "bold")[Experiment], anchor: "center")
  draw.content(P(971, 34), text(size: 12.5pt, weight: "bold")[Simulation], anchor: "center")

  // 第一列：反应器设计名称（粗体 + 上标脚注），第二、三列为符号
  draw.content(P(667, 84), text(size: 12pt, weight: "bold")[HCTR-CSTR#super[a,\#]], anchor: "center")
  draw.content(P(667, 112), text(size: 11.5pt)[(Optimized Conditions)], anchor: "center")
  draw.content(P(667, 160), text(size: 12pt, weight: "bold")[RSBR-CSTR#super[b,\#]], anchor: "center")
  draw.content(P(667, 205), text(size: 12pt, weight: "bold")[RSBR-CSTR#super[c,\*]], anchor: "center")
  draw.content(P(667, 231), text(size: 11.5pt)[(Optimized Conditions)], anchor: "center")
  draw.content(P(667, 284), text(size: 12pt, weight: "bold")[CSTR#super[d,\#]], anchor: "center")

  // Experiment 列：实心符号
  square(841.5, 100.0, half: 6.5, fill: c-yel) // 黄实心方块
  square(841.5, 162.0, half: 10, fill: c-red) // 红实心方块
  diamond(841.5, 222.4, r: 8) // 红菱形
  pentagon(841.5, 283.9, r: 10.5) // 绿五边形

  // Simulation 列：空心方块
  square(975, 100.0, half: 7.6, fill: none, stroke-w: 2.2pt, color: c-yel)
  square(976, 162.0, half: 6.8, fill: none, stroke-w: 2.2pt, color: c-red)
})
