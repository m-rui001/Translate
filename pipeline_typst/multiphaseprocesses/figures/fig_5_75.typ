// =====================================================================
// 图 5.75 —— 迭代优化过程中温度与一氧化碳摩尔分数的阶梯式变化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_75.png（943×406 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布；
//   * 双纵轴：左轴为温度（蓝色，80~110 °C，y=334~25，每 5 °C 一档），
//     右轴为 CO 摩尔分数（红色，0.2~0.8，y=332~47 附近的刻度）；
//   * 横轴为时间 4~54 h，网格线间隔 5 h；
//   * 蓝色实线为温度阶梯，红色虚线为 CO 摩尔分数阶梯；
//   * ①~⑥ 为六个优化阶段，上方双向箭头标注“Iterative Optimization”。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 943×406，宽 18 cm
#let u = 18 / 943
#set page(width: 18cm, height: 406 * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 10pt, fill: black, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-blue   = rgb("#0EAEE5") // 温度曲线及左轴文字
#let c-red    = rgb("#ED1C24") // CO 摩尔分数曲线及右轴文字
#let c-grid   = rgb("#D9D9D9") // 背景网格
#let c-ink    = rgb("#222222") // 黑框与说明文字

#let frame-stroke = stroke(paint: c-ink, thickness: 1.2pt)
#let grid-stroke  = stroke(paint: c-grid, thickness: 0.7pt)
#let dashed-grey  = stroke(paint: c-ink, thickness: 1pt, dash: (4pt, 2pt))
#let blue-stroke  = stroke(paint: c-blue, thickness: 1.6pt)
#let red-stroke   = stroke(paint: c-red, thickness: 1.6pt, dash: (4.5pt, 2.2pt))

// 绘图区边界（原图像素）
#let L = 90    // 左边框
#let R = 850   // 右边框（红轴）
#let T = 25    // 上边框
#let B = 334   // 下边框

// 横轴：x = 105 + (t - 5) * 15.2  （t 单位 h）
#let TX(t) = 105 + (t - 5) * 15.2

// ---------------------------------------------------------------------
// 阶梯折线绘制工具
// `segs` 为 (x0, x1, y) 数组，按时间顺序排列；相邻段在 x 处用竖线连接
// ---------------------------------------------------------------------
#let staircase(segs, st) = {
  for i in range(0, segs.len()) {
    let (xa, xb, y) = segs.at(i)
    draw.line(P(xa, y), P(xb, y), stroke: st)
    // 与上一段的纵向跳变
    if i > 0 {
      let yprev = segs.at(i - 1).at(2)
      if yprev != y {
        draw.line(P(xa, yprev), P(xa, y), stroke: st)
      }
    }
  }
}

// 阶段编号（细圆圈 + 斜体数字）
#let stage(x, y, n) = {
  draw.circle(P(x, y), radius: 12.5 * u, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.content(P(x, y), text(size: 11pt, weight: "bold", style: "italic", fill: c-ink, n),
    anchor: "center")
}

#canvas({
  // 白色画布底板：固定边界
  draw.rect(P(0, 0), P(943, 406), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 背景网格：竖向每 5 h，横向每 5 °C
  // -------------------------------------------------------------------
  for t in range(5, 51).filter(t => calc.rem(t, 5) == 0) {
    draw.line(P(TX(t), T), P(TX(t), B), stroke: grid-stroke)
  }
  for y in (76.5, 128, 179.5, 231, 282.5) {
    draw.line(P(L, y), P(R, y), stroke: grid-stroke)
  }

  // -------------------------------------------------------------------
  // 2. 阶段分界竖虚线：t = 15、25、33、45 h
  // -------------------------------------------------------------------
  for t in (15, 25, 33, 45) {
    draw.line(P(TX(t), T), P(TX(t), B), stroke: dashed-grey)
  }

  // -------------------------------------------------------------------
  // 3. 坐标框（黑色四边 + 右侧红色纵轴）
  // -------------------------------------------------------------------
  draw.rect(P(L, T), P(R, B), stroke: frame-stroke)
  draw.line(P(R, T), P(R, B), stroke: stroke(paint: c-red, thickness: 1.4pt))

  // -------------------------------------------------------------------
  // 4. 温度阶梯曲线（蓝色实线）
  //    各段温度：95 → 100 → 95 → 102 → 97 → 105 °C
  //    像素纵坐标：180 → 129 → 180 → 108 → 159 → 77
  // -------------------------------------------------------------------
  staircase((
    (L, 257, 180),
    (257, 409, 129),
    (409, 531, 180),
    (531, 653, 108),
    (653, 714, 159),
    (714, R, 77),
  ), blue-stroke)

  // -------------------------------------------------------------------
  // 5. 一氧化碳摩尔分数阶梯曲线（红色虚线）
  //    像素纵坐标：191.5 → 239 → 282 → 272.5 → 196.5 → 151.5
  // -------------------------------------------------------------------
  staircase((
    (L, 409, 191.5),
    (409, 531, 239),
    (531, 653, 282),
    (653, 713, 272.5),
    (713, 789, 196.5),
    (789, R, 151.5),
  ), red-stroke)

  // -------------------------------------------------------------------
  // 6. 六个阶段编号 ①~⑥（圆圈位于 y = 300）
  // -------------------------------------------------------------------
  stage(333, 300, "1")
  stage(469, 300, "2")
  stage(593, 300, "3")
  stage(679, 300, "4")
  stage(750, 300, "5")
  stage(819, 300, "6")

  // -------------------------------------------------------------------
  // 7. “Iterative Optimization” 双向箭头
  // -------------------------------------------------------------------
  draw.line(
    P(TX(15) + 1, 68), P(R - 3, 68),
    stroke: stroke(paint: c-ink, thickness: 1.1pt),
    mark: (start: "straight", end: "straight"),
  )
  draw.content(
    P(561, 47),
    text(size: 14pt, weight: "bold")[Iterative Optimization],
    anchor: "center",
  )

  // -------------------------------------------------------------------
  // 8. 左轴：温度刻度、标题（蓝色）
  // -------------------------------------------------------------------
  for (y, val) in ((24, "110"), (75, "105"), (127, "100"), (178, "95"),
                   (230, "90"), (281, "85"), (332, "80")) {
    draw.line(P(L, y), P(L + 7, y), stroke: stroke(paint: c-blue, thickness: 1.1pt))
    draw.content(P(80, y), text(size: 10pt, fill: c-blue, val), anchor: "east")
  }
  draw.content(
    P(26, 180),
    text(size: 11pt, fill: c-ink)[Temperature [°C]],
    anchor: "center", angle: 90deg,
  )

  // -------------------------------------------------------------------
  // 9. 右轴：CO 摩尔分数刻度、标题（红色）
  // -------------------------------------------------------------------
  for (y, val) in ((47, "0.8"), (95, "0.7"), (142, "0.6"), (190, "0.5"),
                   (237, "0.4"), (285, "0.3"), (332, "0.2")) {
    draw.line(P(R, y), P(R - 7, y), stroke: stroke(paint: c-red, thickness: 1.1pt))
    draw.content(P(860, y), text(size: 10pt, fill: c-red, val), anchor: "west")
  }
  draw.content(
    P(918, 189),
    text(size: 11pt, fill: c-red)[molar fraction of Carbon monoxide],
    anchor: "center", angle: 90deg,
  )

  // -------------------------------------------------------------------
  // 10. 横轴：时间刻度与标题
  // -------------------------------------------------------------------
  for t in range(5, 51).filter(t => calc.rem(t, 5) == 0) {
    draw.content(P(TX(t), 352), text(size: 10pt, str(t)), anchor: "center")
  }
  draw.content(
    P((L + R) / 2, 378),
    text(size: 11.5pt, weight: "bold")[Time [h]],
    anchor: "center",
  )
})
