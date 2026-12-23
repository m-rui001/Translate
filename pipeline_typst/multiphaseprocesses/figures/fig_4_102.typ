// =====================================================================
// 图 4.102 —— 乳状液与悬浮液的动态黏度随剪切速率的变化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_102.png（1061×499 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布；
//   * 双对数坐标：x 轴 1~1000 s⁻¹（每十倍程 127.5 px），
//     y 轴 1~0.001 Pa·s（每十倍程 112.33 px），上端为 1、下端为 0.001；
//   * 左图 (a)：三种分散相（H20 实心圆、H18 方块、H2000 空心菱形）；
//   * 右图 (b)：四种 HDK H20 质量分数的乳状液（0.25~1.00 wt%）；
//   * 各曲线数据点由原图量取（像素纵坐标），按对数横坐标等间距展开。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1061×499，宽 18 cm
#let u = 18 / 1061
#set page(width: 18cm, height: 499 * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 9pt, fill: black, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#2B2B2B") // 文字与坐标框
#let c-grid  = rgb("#BFBFBF") // 主网格线
#let c-gray1 = rgb("#6D6E70") // 1.00 wt% 深灰
#let c-gray2 = rgb("#939597") // 0.75 wt% / H18 中灰
#let c-gray3 = rgb("#BBBDBF") // 0.50 wt% 浅灰
#let c-gray4 = rgb("#939597") // H20 圆点灰

// ---------------------------------------------------------------------
// 坐标映射：双对数轴
// ---------------------------------------------------------------------
#let Y(y-top, y-bot, v) = y-top + (y-bot - y-top) * (-calc.log(v, base: 10) / 3)
// 左图 a
#let ay(v) = Y(75, 412, v)
// 右图 b 的 y 映射与左图相同
// x 映射：x0 ~ x1 覆盖 1~1000，三个十倍程
#let X(x0, x1, v) = x0 + (x1 - x0) * calc.log(v, base: 10) / 3

// 线宽工具
#let frame-stroke = stroke(paint: c-ink, thickness: 1pt)
#let grid-stroke  = stroke(paint: c-grid, thickness: 0.55pt)
#let tick-stroke  = stroke(paint: c-ink, thickness: 0.8pt)
#let curve-stroke = stroke(paint: c-gray2, thickness: 1.0pt)

// ---------------------------------------------------------------------
// 通用绘图工具
// ---------------------------------------------------------------------

// 取对数等间距的横坐标采样列表（1 ~ 1000，共 n 点；线宽内的标记密度与原图一致）
#let logspace(n) = range(0, n).map(i => calc.pow(10, 3 * i / (n - 1)))

// 分段线性插值：给定锚点 (x, y) 数组（x 为对数刻度），返回 y
#let interp-log(anchors, xv) = {
  let lx = calc.log(xv, base: 10)
  if lx <= calc.log(anchors.first().at(0), base: 10) {
    return anchors.first().at(1)
  }
  if lx >= calc.log(anchors.last().at(0), base: 10) {
    return anchors.last().at(1)
  }
  for i in range(0, anchors.len() - 1) {
    let (xa, ya) = anchors.at(i)
    let (xb, yb) = anchors.at(i + 1)
    let la = calc.log(xa, base: 10)
    let lb = calc.log(xb, base: 10)
    if lx >= la and lx <= lb {
      return ya + (yb - ya) * (lx - la) / (lb - la)
    }
  }
  anchors.last().at(1)
}

// 画一条曲线及其数据标记
// `kind`：circle（实心圆）/ square（方块）/ diamond（空心菱形）
#let draw-curve(x0, x1, anchors, kind, fill-col, n: 44, r: 4.8) = {
  let xs = logspace(n)
  let pts = xs.map(xv => P(X(x0, x1, xv), interp-log(anchors, xv)))
  // 拟合折线
  draw.line(..pts, stroke: stroke(paint: rgb("#8C8C8C"), thickness: 1.0pt))
  // 数据标记
  for (i, xv) in xs.enumerate() {
    let (px, py) = (X(x0, x1, xv), interp-log(anchors, xv))
    if kind == "circle" {
      draw.circle(P(px, py), radius: r * u, fill: fill-col,
        stroke: stroke(paint: c-ink, thickness: 0.7pt))
    } else if kind == "square" {
      draw.rect(P(px - r * 0.9, py - r * 0.9), P(px + r * 0.9, py + r * 0.9),
        fill: fill-col, stroke: stroke(paint: c-ink, thickness: 0.7pt))
    } else {
      draw.line(P(px, py - r), P(px + r, py), P(px, py + r), P(px - r, py),
        close: true, fill: white, stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
  }
}

// 面板公共内容：网格、边框、刻度、标题
#let frame-panel(x0, x1, title-x) = {
  // 水平主网格线（0.1、0.01）
  for v in (0.1, 0.01) {
    draw.line(P(x0, ay(v)), P(x1, ay(v)), stroke: grid-stroke)
  }
  // 垂直主网格线（10、100）
  for v in (10, 100) {
    let px = X(x0, x1, v)
    draw.line(P(px, 75), P(px, 412), stroke: grid-stroke)
  }
  // 坐标框
  draw.rect(P(x0, 75), P(x1, 412), stroke: frame-stroke)
  // x 轴刻度：主刻度（十倍程）+ 次刻度（2~9）
  for d in (0, 1, 2, 3) {
    let px = X(x0, x1, calc.pow(10, d))
    draw.line(P(px, 412), P(px, 412 - 11), stroke: tick-stroke)
    if d < 3 {
      for m in (2, 3, 4, 5, 6, 7, 8, 9) {
        let pm = X(x0, x1, calc.pow(10, d) * m)
        draw.line(P(pm, 412), P(pm, 412 - 6), stroke: tick-stroke)
      }
    }
  }
  // y 轴刻度：主刻度（1、0.1、0.01、0.001）+ 每个十倍程内的 2~9 次刻度
  for d in (0, 1, 2) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let py = ay(m * calc.pow(10, -d - 1))
      draw.line(P(x0, py), P(x0 + 6, py), stroke: tick-stroke)
    }
  }
  for py in (75, 187.3, 299.7, 412) {
    draw.line(P(x0, py), P(x0 + 11, py), stroke: tick-stroke)
  }
  // x 轴刻度数字
  for (d, txt) in ("1", "10", "100", "1000").enumerate() {
    draw.content(
      P(X(x0, x1, calc.pow(10, d)), 439),
      text(size: 9pt, txt), anchor: "center",
    )
  }
  // x 轴标题
  draw.content(
    P(title-x, 477),
    text(size: 10.5pt, weight: "bold")[Shear rate #$dot(gamma)$ [s#super[−1]]],
    anchor: "center",
  )
}

#canvas({
  // 白色画布底板：固定边界
  draw.rect(P(0, 0), P(1061, 499), fill: white, stroke: none)

  // ===================================================================
  // 左图 (a)
  // ===================================================================
  frame-panel(119, 501, 303)

  // y 轴刻度数字（两种面板共用一套，画在左图左侧）
  for (py, txt) in ((75, "1"), (187.3, "0.1"), (299.7, "0.01"), (412, "0.001")) {
    draw.content(P(100, py), text(size: 9pt, txt), anchor: "east")
  }
  // y 轴标题（旋转 90°，自下而上阅读）
  draw.content(
    P(23, 243),
    text(size: 10.5pt, weight: "bold")[Dynamic viscosity #$eta$ [Pa s]],
    anchor: "center", angle: 90deg,
  )

  // 三条曲线：H20（实心圆）、H18（方块）、H2000（空心菱形）
  // 锚点 (x, y) 取自原图，y 为像素纵坐标
  draw-curve(119, 501, (
    (1, 232), (1.2, 234.5), (1.5, 235.5), (2, 246.5), (2.5, 253.5),
    (3, 258.5), (4, 265.5), (5, 274), (7, 288.5), (10, 301),
    (15, 315.5), (20, 325), (30, 335.5), (50, 345.5), (70, 351),
    (100, 356), (150, 360), (200, 363.5), (300, 367), (500, 372),
    (700, 375), (1000, 378.5),
  ), "circle", c-gray4)
  // H18 方块先画，H2000 空心菱形后画并略微下移，复现原图两者在高剪切区重叠、菱形从下方露出的样子
  draw-curve(119, 501, (
    (1, 350), (1.2, 352.5), (1.5, 356.5), (2, 360.2), (2.5, 362.5),
    (3, 365), (4, 367), (5, 368.5), (7, 371), (10, 374),
    (15, 376.5), (20, 379), (30, 382), (50, 384), (70, 385.5),
    (100, 386.5), (150, 388), (200, 388.8), (300, 389.5), (500, 390.2),
    (700, 390.7), (1000, 391),
  ), "square", c-gray2)
  draw-curve(119, 501, (
    (1, 314), (1.2, 312), (1.5, 306), (2, 298), (2.5, 300),
    (3, 309.5), (4, 321.5), (5, 329.5), (7, 345), (10, 356),
    (15, 367), (20, 376.5), (30, 381), (50, 388), (70, 390),
    (100, 392), (150, 393.5), (200, 394.5), (300, 395.5), (500, 396.5),
    (700, 397), (1000, 397.5),
  ), "diamond", white, n: 41)

  // 左图图例框 1（三种分散相）
  draw.rect(P(336, 87), P(487, 188), radius: 8 * u, fill: white, stroke: frame-stroke)
  draw.circle(P(361, 104), radius: 5.5 * u, fill: c-gray4, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(379, 104), text(size: 11pt)[H20], anchor: "west")
  draw.rect(P(355.5, 130.5), P(366.5, 141.5), fill: c-gray2, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(379, 136), text(size: 11pt)[H18], anchor: "west")
  draw.line(P(361, 161), P(366.5, 168), P(361, 175), P(355.5, 168), close: true,
    fill: white, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(379, 168), text(size: 11pt)[H2000], anchor: "west")
  // 左图图例框 2（悬浮液说明）
  draw.rect(P(336, 198), P(487, 266), radius: 8 * u, fill: white, stroke: frame-stroke)
  draw.content(P(411.5, 218), text(size: 11pt)[Suspensions], anchor: "center")
  draw.content(P(411.5, 243), text(size: 11pt)[(0.5 wt%)], anchor: "center")

  // ===================================================================
  // 右图 (b)
  // ===================================================================
  frame-panel(646, 1024, 812)

  // 四条曲线：0.25（空心）、0.50（浅灰）、0.75（中灰）、1.00 wt%（深灰）
  draw-curve(646, 1024, (
    (1, 266), (1.2, 277.8), (1.5, 289), (2, 294.5), (2.5, 297),
    (3, 299.5), (4, 301), (5, 300), (7, 295.5), (10, 295.5),
    (15, 297.5), (20, 300.5), (30, 306.5), (50, 316), (70, 320.5),
    (100, 326), (150, 330), (200, 333.5), (300, 337), (500, 342),
    (700, 344), (1000, 346),
  ), "circle", white)
  draw-curve(646, 1024, (
    (1, 161.5), (1.2, 187.5), (1.5, 199.5), (2, 210.5), (2.5, 214.5),
    (3, 218), (4, 223), (5, 224.5), (7, 227.5), (10, 239.5),
    (15, 251), (20, 263), (30, 279), (50, 292), (70, 301),
    (100, 309.5), (150, 319), (200, 326.5), (300, 331.5), (500, 340),
    (700, 342.5), (1000, 345),
  ), "circle", c-gray3)
  draw-curve(646, 1024, (
    (1, 127), (1.2, 138), (1.5, 151), (2, 162.5), (2.5, 169.5),
    (3, 176), (4, 185.5), (5, 190), (7, 202), (10, 218.5),
    (15, 231), (20, 244.5), (30, 261), (50, 276), (70, 287),
    (100, 296.5), (150, 309.5), (200, 317.5), (300, 323), (500, 333.5),
    (700, 338), (1000, 341),
  ), "circle", c-gray2)
  draw-curve(646, 1024, (
    (1, 87), (1.2, 103), (1.5, 117), (2, 130), (2.5, 138),
    (3, 145), (4, 155.5), (5, 163), (7, 175), (10, 190),
    (15, 206.5), (20, 221), (30, 236), (50, 255), (70, 267),
    (100, 277.5), (150, 290.5), (200, 298), (300, 306), (500, 318),
    (700, 326), (1000, 333.5),
  ), "circle", c-gray1)

  // 右图图例框（0.25 ~ 1.00 wt%）
  draw.rect(P(824, 83), P(1010, 216), radius: 8 * u, fill: white, stroke: frame-stroke)
  let b-rows = (100, 131, 162, 193)
  let b-fills = (white, c-gray3, c-gray2, c-gray1)
  let b-labels = ("0.25 wt%", "0.50 wt%", "0.75 wt%", "1.00 wt%")
  for i in range(0, 4) {
    draw.circle(P(869, b-rows.at(i)), radius: 5.5 * u, fill: b-fills.at(i),
      stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.content(P(888, b-rows.at(i)), text(size: 11pt, b-labels.at(i)), anchor: "west")
  }

  // 右图下方说明框
  draw.rect(P(667, 353), P(905, 393), radius: 7 * u, fill: white, stroke: frame-stroke)
  draw.content(P(786, 373), text(size: 11pt)[Emulsions with HDK H20], anchor: "center")

  // ===================================================================
  // 面板标号 a / b（左上角圆圈，斜体粗字）
  // ===================================================================
  draw.circle(P(32, 31), radius: 17 * u, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(32, 31), text(size: 14pt, weight: "bold", style: "italic", fill: c-ink)[a], anchor: "center")
  draw.circle(P(570, 31), radius: 17 * u, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(570, 31), text(size: 14pt, weight: "bold", style: "italic", fill: c-ink)[b], anchor: "center")
})
