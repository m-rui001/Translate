// =====================================================================
// 图 4.1 —— 三元液-液平衡相图：(a) 1-dodecene/DMF/n-decane，
//            (b) n-dodecanal/DMF/n-decane（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_1.png（1056×417 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点，y 向下），由 P(x, y) 换算到画布；
//   * 正三角形顶点与底边位置由原图边线拟合得到：
//       面板 a：顶点 (261, 66)，底边 (93, 358)–(430, 358)
//       面板 b：顶点 (820, 66)，底边 (650, 358)–(989, 358)
//   * 实验点：蓝色菱形、橙色三角、绿色五角星、灰色方块；
//     曲线：蓝色实线（双结点线）、绿色/橙色虚线、灰色点线。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1056 : 417，宽 19 cm
#let u = 19 / 1056
#set page(width: 19cm, height: 417 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#221F20")
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, fill: c-ink, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-blue = rgb("#0EAEE5") // 双结点线、蓝色菱形
#let c-orange = rgb("#FDBD29") // 橙色三角形
#let c-green = rgb("#89C763") // 绿色五角星与虚线
#let c-gray-sq = rgb("#6D6E70") // 灰色方块填充
#let c-gray-dot = rgb("#7A7A7A") // 灰色点线

// 统一的黑色细描边（实验点外轮廓、三角框）
#let frame-stroke = stroke(paint: c-ink, thickness: 0.9pt, join: "round", cap: "round")

// ---------------------------------------------------------------------
// 曲线辅助：Catmull-Rom 样条采样，使折线经过所有给定控制点且平滑
// ---------------------------------------------------------------------
#let catmull(pts, n: 10) = {
  let out = ()
  let m = pts.len()
  for i in range(m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t
        + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2
        + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t
        + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2
        + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push(P(x, y))
    }
  }
  out.push(P(pts.last().at(0), pts.last().at(1)))
  out
}

// 平滑实线/虚线：给出一组像素控制点与描边
#let spline(pts, thickness: 1.2pt, dash: none) = {
  let p = catmull(pts)
  draw.line(..p, stroke: stroke(paint: c-blue, thickness: thickness, dash: dash))
}

// 彩色虚线：控制点 + 颜色 + 虚线样式
#let dash-curve(pts, col, dash) = draw.line(..catmull(pts), stroke: stroke(paint: col, thickness: 1.05pt, dash: dash, cap: "round"))

// ---------------------------------------------------------------------
// 实验点符号（中心在像素坐标 (x, y)）
// ---------------------------------------------------------------------
// 蓝色菱形（半对角线 7 px）
#let diamond(x, y, r: 5.2) = draw.line(
  P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
  close: true, fill: c-blue, stroke: frame-stroke,
)

// 灰色方块（边长 11 px）
#let square(x, y, h: 4.5) = draw.rect(
  P(x - h, y - h), P(x + h, y + h),
  fill: c-gray-sq, stroke: frame-stroke,
)

// 橙色正三角形（高 13 px，半宽 7 px）
#let triangle(x, y, w: 5.5, h: 10.5) = draw.line(
  P(x, y - h * 0.62), P(x + w, y + h * 0.38), P(x - w, y + h * 0.38),
  close: true, fill: c-orange, stroke: frame-stroke,
)

// 绿色五角星（外半径 8 px，内半径 3.6 px，尖角朝上）
#let star(x, y, r-out: 6.2, r-in: 2.7) = {
  let pts = ()
  for i in range(10) {
    let ang = (-90 + i * 36) * 1deg
    let r = if calc.even(i) { r-out } else { r-in }
    pts.push(P(x + r * calc.cos(ang), y + r * calc.sin(ang)))
  }
  draw.line(..pts, close: true, fill: c-green, stroke: frame-stroke)
}

// ---------------------------------------------------------------------
// 三角形坐标系辅助
// ---------------------------------------------------------------------
// 沿三角形某条边绘制刻度：起点 a、终点 b，外法向 (nx, ny)
// 在 t = 0.125, 0.25, …, 0.875 处画短刻度（0.25 的倍数加长）
#let edge-ticks(a, b, nx, ny, len-short: 4.5, len-long: 7.5) = {
  for k in range(1, 8) {
    let t = k / 8
    let px = a.at(0) + (b.at(0) - a.at(0)) * t
    let py = a.at(1) + (b.at(1) - a.at(1)) * t
    let len = if calc.even(k) { len-long } else { len-short }
    draw.line(
      P(px, py),
      P(px + nx * len, py + ny * len),
      stroke: stroke(paint: c-ink, thickness: 1.1pt, cap: "round"),
    )
  }
}

// 绘制一个完整的正三角形边框（含三条边的刻度）
#let ternary-triangle(apex, bl, br) = {
  // 外框
  draw.line(P(apex.at(0), apex.at(1)), P(bl.at(0), bl.at(1)), P(br.at(0), br.at(1)), close: true, stroke: frame-stroke)
  // 左边：外法向指向左上
  edge-ticks(apex, bl, -0.866, -0.5)
  // 右边：外法向指向右上
  edge-ticks(apex, br, 0.866, -0.5)
  // 底边：外法向指向正下
  edge-ticks(bl, br, 0, 1)
}

// 三角形三个顶点（原图像素坐标）
#let a-apex = (261, 66)
#let a-bl = (93, 358)
#let a-br = (430, 358)
#let b-apex = (820, 66)
#let b-bl = (650, 358)
#let b-br = (989, 358)

// 面板角标：带圆圈的 (a) / (b)
#let panel-tag(x, y, body) = {
  draw.circle(P(x, y), radius: 13 * u, stroke: stroke(paint: c-ink, thickness: 1.1pt), fill: white)
  draw.content(P(x, y + 1), [#text(size: 10pt, body)])
}

#canvas({
  // 白色底板：固定整幅图的画布边界
  draw.rect(P(0, 0), P(1056, 417), fill: white, stroke: none)

  // ===================================================================
  // 面板 (a)：1-dodecene + n-decane + DMF
  // ===================================================================
  ternary-triangle(a-apex, a-bl, a-br)

  // --- 曲线 ---
  // 蓝色实线：双结点线左支（自底边左下顶点向顶点方向上升）
  spline(
    ((109, 358), (138, 303), (179, 238), (200, 205), (213, 183), (228, 158), (241, 138), (257, 114), (273, 90)),
    thickness: 1.2pt,
  )
  // 右支：靠近底边右端的短竖段
  spline(((410.5, 326), (411, 338), (412, 348), (413, 358)), thickness: 1.2pt)
  // 绿色虚线：星形点所在的两条曲线（左上支 + 右侧近竖直支）
  dash-curve(
    ((120, 360), (131, 356), (180, 285), (197, 262), (214, 243), (226, 227), (252, 198), (265, 185), (274, 177), (311, 156), (332, 145)),
    c-green, (5pt, 4pt),
  )
  dash-curve(
    ((365, 250), (367, 258), (367, 290), (368, 310), (372, 325), (378, 345), (383, 360)),
    c-green, (5pt, 4pt),
  )
  // 橙色虚线：三角点所在的“圆顶”曲线，自左下经顶部弧线到右下
  dash-curve(
    ((138, 360), (145, 356), (160, 338), (172, 324), (182, 311), (201, 290), (225, 265), (239, 254),
     (258, 242), (275, 233), (300, 245), (320, 265), (337, 295), (348, 325), (356, 350), (360, 360)),
    c-orange, (5pt, 4pt),
  )

  // --- 实验点 ---
  // 蓝色菱形：左支 8 个 + 右下堆叠 6 个
  for (x, y) in ((273, 90), (241.5, 138), (228.5, 158), (213, 183), (199.5, 205), (179, 237.5), (138.5, 303), (109, 358)) {
    diamond(x, y)
  }
  for (x, y) in ((411.3, 328), (411.5, 337), (411, 346), (410.8, 355), (410.7, 360)) {
    diamond(x, y)
  }
  // 橙色三角形：左支 9 个 + 右下竖直堆叠 6 个
  for (x, y) in ((145, 357), (161, 338), (173, 324), (182, 311), (192.5, 300), (200, 290), (210, 282), (219, 270), (227, 268), (239.4, 254), (265, 235)) {
    triangle(x, y)
  }
  for (x, y) in ((320, 263), (330.5, 290), (339.8, 317), (347.6, 344), (356.4, 317), (358.1, 325), (360.4, 333), (363, 341), (364, 349), (366, 358)) {
    triangle(x, y)
  }
  // 绿色五角星：曲线上一列 9 个 + 右侧近竖直一列 11 个
  for (x, y) in ((128.2, 358), (146.6, 335), (180, 286), (196.6, 262.4), (214.3, 241.2), (225.5, 227), (250, 200), (264.7, 185.5), (275.3, 175.4), (289.5, 164), (311.8, 156.1)) {
    star(x, y)
  }
  for (x, y) in ((359, 244), (369, 255), (362, 266), (367, 284), (367, 291), (367, 301), (370, 314), (372, 323), (374, 331), (379, 342), (375, 355), (384, 358)) {
    star(x, y)
  }

  // --- 坐标轴文字 ---
  draw.content(P(286, 65), [#text(size: 10pt)[1]])
  draw.content(P(192, 123), [#text(size: 10pt)[0.25]])
  draw.content(P(165, 204), [#text(size: 10pt)[0.5]])
  draw.content(P(134, 288), [#text(size: 10pt)[0.75]])
  draw.content(P(85, 340), [#text(size: 10pt)[1]])
  draw.content(P(334, 147), [#text(size: 10pt)[0.75]])
  draw.content(P(378, 219), [#text(size: 10pt)[0.5]])
  draw.content(P(421, 289), [#text(size: 10pt)[0.25]])
  draw.content(P(178, 372), [#text(size: 10pt)[0.25]])
  draw.content(P(260, 372), [#text(size: 10pt)[0.5]])
  draw.content(P(344, 372), [#text(size: 10pt)[0.75]])
  draw.content(P(424, 372), [#text(size: 10pt)[1]])

  // 物种标签与面板角标
  draw.content(P(257, 25), [#text(size: 10pt)[1-十二烯]])
  draw.content(P(58, 391), [#text(size: 10pt)[正癸烷]])
  draw.content(P(474, 387), [#text(size: 10pt)[DMF]])
  draw.content(P(263, 393), [#text(size: 10pt, style: "italic")[w]])
  panel-tag(29.5, 32.5, [a])

  // ===================================================================
  // 面板 (b)：n-dodecanal + n-decane + DMF
  // ===================================================================
  ternary-triangle(b-apex, b-bl, b-br)

  // --- 曲线 ---
  // 蓝色实线：双结点线（圆顶形）
  spline(
    ((672, 358), (680, 345), (700, 325), (720, 308), (740, 292), (760, 279), (780, 269), (800, 264),
     (820, 263), (840, 265), (860, 271), (880, 280), (900, 292), (920, 306), (940, 324), (960, 341),
     (975, 352), (988, 358)),
    thickness: 1.2pt,
  )
  // 灰色点线：位于蓝色双结点线上方的虚线（逐点绘制小圆点）
  let dot-pts = (
    (700.5, 307.5), (709.2, 298.6), (718.8, 290.4), (728, 282), (737.7, 273.7), (747.8, 267.2),
    (758.2, 260.8), (771, 255.5), (784, 250.8), (796, 247.5), (804.2, 244.6), (817, 242.5),
    (829, 240.8), (843, 241.2), (855.5, 243.5), (866.8, 247.6), (877.2, 253.4), (887, 260),
    (896.8, 267.6), (906.7, 275.3), (916.6, 284.8), (924.8, 293.8), (932.8, 303.8), (940.8, 314.3),
    (949.6, 324.8),
  )
  for (x, y) in dot-pts {
    draw.circle(P(x, y), radius: 1.7 * u, fill: c-gray-dot, stroke: none)
  }

  // --- 实验点 ---
  // 蓝色菱形：左支 6 个，右支 6 个
  for (x, y) in ((673, 348), (686.5, 336), (700, 325), (723.5, 313), (741, 305), (755, 297)) {
    diamond(x, y)
  }
  for (x, y) in ((908.5, 317.5), (918.5, 324.5), (930, 331), (941.5, 338), (950, 346), (961.5, 355)) {
    diamond(x, y)
  }
  // 灰色方块：左支 5 个、中部 4 个、右支 6 个（底边无方块）
  for (x, y) in ((674.7, 335.7), (680.6, 331.1), (692, 320), (708.5, 305.5), (731, 288.6)) { square(x, y) }
  for (x, y) in ((793, 275), (823, 278), (865.5, 289.5), (890.6, 296)) { square(x, y) }
  for (x, y) in ((926.9, 319.6), (938.7, 329.9), (948.8, 338.3), (958, 345.5), (967, 352.5), (974, 358.5)) { square(x, y) }

  // --- 坐标轴文字 ---
  draw.content(P(841, 65), [#text(size: 10pt)[1]])
  draw.content(P(748, 123), [#text(size: 10pt)[0.25]])
  draw.content(P(728, 204), [#text(size: 10pt)[0.5]])
  draw.content(P(684, 288), [#text(size: 10pt)[0.75]])
  draw.content(P(640, 340), [#text(size: 10pt)[1]])
  draw.content(P(893, 147), [#text(size: 10pt)[0.75]])
  draw.content(P(936, 219), [#text(size: 10pt)[0.5]])
  draw.content(P(980, 289), [#text(size: 10pt)[0.25]])
  draw.content(P(731, 372), [#text(size: 10pt)[0.25]])
  draw.content(P(815, 372), [#text(size: 10pt)[0.5]])
  draw.content(P(901, 372), [#text(size: 10pt)[0.75]])
  draw.content(P(980, 372), [#text(size: 10pt)[1]])

  // 物种标签与面板角标
  draw.content(P(814, 25), [#text(size: 10pt)[正十二醛]])
  draw.content(P(608, 391), [#text(size: 10pt)[正癸烷]])
  draw.content(P(1024, 387), [#text(size: 10pt)[DMF]])
  draw.content(P(813, 393), [#text(size: 10pt, style: "italic")[w]])
  panel-tag(580, 31.5, [b])
})
