// =====================================================================
// 图 4.2 —— 三元液液相图：(a) n-十一醛 / n-十二烷 / 甲醇 体系；
//            (b) 水 / n-十二烷 / 甲醇 体系（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_2.png（1055×449 px）
//
// 绘制约定：坐标直接沿用原图像素值（左上原点、y 向下），由 P(x, y)
// 换算到画布坐标（cm，y 向上），便于逐点对照原图核对。
// 两个等边三角形均为 Gibbs 三元相图：顶点、底边两端各代表一个纯组分；
// 刻度 0.25/0.5/0.75 为组合分数，刻度线一律指向三角形外侧（左右边为
// 水平短线、底边为竖直短线；大刻度 6 px、小刻度 3 px）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1055 : 449，宽 20 cm
#let W = 1055
#let H = 449
#let u = 20 / W
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-cyan   = rgb("#0EAEE5") // 青色：菱形标记 + 实线（双结点线）
#let c-orange = rgb("#FDBD29") // 橙色：三角标记 + 虚线（另一组双结点线）
#let c-green  = rgb("#89C763") // 绿色：星形标记 + 实线
#let c-ink    = rgb("#221F20") // 文字、三角形边框、标记描边

#let axis-stroke = stroke(paint: c-ink, thickness: 1.1pt)
#let mark-stroke = stroke(paint: c-ink, thickness: 0.75pt)
#let name-text(body) = text(size: 11.3pt, fill: c-ink, body)
#let tick-text(body) = text(size: 9.8pt, fill: c-ink, body)
#let panel-letter(body) = text(size: 11pt, fill: c-ink, weight: "bold", style: "italic", body)

// ---------------------------------------------------------------------
// 两个三元三角形的几何（由原图边线拟合得到）
//   panel-a：顶点 (268.4, 96.6)，底边 y = 389.5，左端 99.3、右端 437.8
//   panel-b：顶点 (812.8, 96.6)，底边 y = 389.5，左端 643.4、右端 981.5
// ---------------------------------------------------------------------
#let tri-a = (top: (268.4, 96.6), bl: (99.3, 389.5), br: (437.8, 389.5))
#let tri-b = (top: (812.8, 96.6), bl: (643.4, 389.5), br: (981.5, 389.5))

// 两点线性插值：三元图边上按分数 t（0→起点，1→终点）取点
#let lerp(p, q, t) = (p.at(0) + (q.at(0) - p.at(0)) * t, p.at(1) + (q.at(1) - p.at(1)) * t)

// 三角形外框：左斜边、右斜边、底边
#let draw-triangle(tri) = {
  draw.line(P(..tri.top), P(..tri.bl), P(..tri.br), close: true, stroke: axis-stroke)
}

// 刻度线集合：三条边各自的 (起点, 终点, 分数列表)
//   left 边  : t = 分数（底左顶点为 1）
//   right 边 : t = 1 - 分数（顶点为 1）
//   base 边  : t = 分数（底右顶点为 1）
// 大刻度 6 px、小刻度 3 px，均水平/竖直指向外侧。
#let tick-len(t) = if calc.fract(t * 8) == 0 { 6 } else { 3 }
#let draw-ticks(tri) = {
  let steps = range(1, 8).map(i => i / 8) // 0.125 …… 0.875
  for t in steps {
    let len = tick-len(t)
    // 左斜边：水平向左
    let (lx, ly) = lerp(tri.top, tri.bl, t)
    draw.line(P(lx, ly), P(lx - len, ly), stroke: axis-stroke)
    // 右斜边：水平向右
    let (rx, ry) = lerp(tri.top, tri.br, t)
    draw.line(P(rx, ry), P(rx + len, ry), stroke: axis-stroke)
    // 底边：竖直向下
    let (bx, by) = lerp(tri.bl, tri.br, t)
    draw.line(P(bx, by), P(bx, by + len), stroke: axis-stroke)
  }
}

// 三角形三个顶点的 “1” 标签（顶点右侧、底左上方、底右下方）
#let corner-ones(tri) = {
  let (tx, ty) = tri.top
  let (bx, by) = tri.bl
  let (rx, ry) = tri.br
  // 顶点 1：位于顶点右上侧
  draw.content(P(tx + 14, ty - 1), anchor: "west", tick-text[1])
  // 底左 1：位于底左顶点左上方
  draw.content(P(bx - 7, by - 17), anchor: "east", tick-text[1])
  // 底右 1：位于底右顶点右下方（与底边刻度文字同行）
  draw.content(P(rx - 6, by + 16), anchor: "center", tick-text[1])
}

// 小数点刻度文字：
//   left/right 边的 0.25、0.5、0.75 放在边外侧；
//   底边 0.25、0.5、0.75 放在底边下方。
#let draw-tick-labels(tri, right-x: 0, left-x: 0) = {
  // 左斜边：标签在边左侧，右对齐于边外 11 px
  for v in (0.25, 0.5, 0.75) {
    let (x, y) = lerp(tri.top, tri.bl, v)
    draw.content(P(x - 11, y), anchor: "east", tick-text(str(v)))
  }
  // 右斜边：标签在边右侧，左对齐于边外 10 px
  for v in (0.75, 0.5, 0.25) {
    let (x, y) = lerp(tri.top, tri.br, 1 - v)
    draw.content(P(x + 10, y), anchor: "west", tick-text(str(v)))
  }
  // 底边：标签在底边下方居中
  for v in (0.25, 0.5, 0.75) {
    let (x, y) = lerp(tri.bl, tri.br, v)
    draw.content(P(x, y + 16), anchor: "center", tick-text(str(v)))
  }
}

// 带圈的面板编号 (a) / (b)：圆半径 15 px，衬线斜体字母
#let panel-badge(cx, cy, letter) = {
  draw.circle(P(cx, cy), radius: 15 * u, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.content(P(cx, cy - 0.5), anchor: "center", panel-letter[#letter])
}

// ---------------------------------------------------------------------
// 数据标记
// ---------------------------------------------------------------------

// 青色菱形：半对角线 6.5 px
#let diamond(x, y, fill-color: c-cyan) = {
  let r = 6.5
  draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: fill-color, stroke: mark-stroke)
}

// 橙色正三角形：底边宽 13 px、高 12 px（尖角朝上）
#let triangle-mk(x, y) = {
  let hw = 6.5
  let hh = 6
  draw.line(P(x, y - hh), P(x + hw, y + hh), P(x - hw, y + hh), close: true, fill: c-orange, stroke: mark-stroke)
}

// 绿色五角星：外接圆半径 6.6 px，内半径 2.7 px
#let star(x, y) = {
  let ro = 6.6
  let ri = 2.7
  let pts = ()
  for k in range(0, 10) {
    let ang = (-90 + k * 36) * 1deg
    let r = if calc.even(k) { ro } else { ri }
    pts.push(P(x + r * calc.cos(ang), y + r * calc.sin(ang)))
  }
  draw.line(..pts, close: true, fill: c-green, stroke: stroke(paint: c-ink, thickness: 0.7pt))
}

// 采样点折线（数据曲线以原图逐 x 采样点连线，已足够平滑）
#let polyline(pts, stroke-style) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke-style)
}

// ---------------------------------------------------------------------
// 数据曲线（原图像素坐标，逐点采样）
// 均为连接底左、底右顶点的穹顶状双结点线；两组标记体系各一条。
// ---------------------------------------------------------------------

// 面板 (a) 青色实线：峰值约 (256, 276.5)
#let cyan-curve-a = (
  (99.3, 389.5), (106, 381), (112, 373.5), (124, 358.5), (136, 345), (148, 332.5),
  (160, 321.5), (172, 311.5), (184, 302.5), (196, 295), (208, 288.5), (220, 283),
  (232, 279.5), (244, 277), (256, 276.5), (268, 277.5), (280, 279.5), (292, 283.5),
  (304, 289), (316, 295.5), (328, 303.5), (340, 313.5), (352, 323), (364, 335),
  (376, 347.5), (388, 361), (400, 374.5), (412, 389.5),
)

// 面板 (a) 橙色虚线：峰值约 (252, 300.5)，整体位于青色线内侧
#let orange-curve-a = (
  (99.8, 389.5), (110, 380), (124, 366), (136, 354.5), (152, 340), (160, 334.5),
  (172, 326), (186, 318), (200, 311), (220, 304.5), (240, 301), (252, 300.5),
  (260, 301), (280, 305), (295, 309.5), (310, 316), (325, 325), (340, 335),
  (352, 344), (364, 352), (376, 359), (386, 366), (396, 374), (405, 381), (412, 389.5),
)

// 面板 (b) 绿色实线：自顶点沿右斜边内侧下行，至 (952, 342) 后向左微弯落到底边
#let green-curve-b = (
  (815, 98), (824, 114), (834, 132), (848, 151), (861, 175), (875, 200),
  (886, 225), (891, 232), (901, 250), (908, 263), (920, 282), (932, 301),
  (944, 323), (952, 342), (957, 357), (960, 371), (961, 380), (960, 389.5),
)

// 面板 (b) 橙色虚线：沿右斜边下行，绕到 (952, 347) 后向左下弯折，
// 在 (880, 389.5) 处回到水平底边，再沿底边一直延伸到左顶点。
#let orange-curve-b = (
  (815, 99), (834, 132), (861, 175), (886, 225), (897, 245), (920, 285),
  (933, 307), (945, 329), (952, 347), (950, 362), (941, 374), (925, 380),
  (902, 387.5), (880, 389.5), (645, 389.5),
)

// 面板 (b) 橙色虚线中紧跟右斜边的那一段需单独画成虚线（与底部折线同线型）
#let dash-orange = (paint: c-orange, thickness: 1.6pt, dash: (array: (7pt, 4pt), phase: 0pt))
#let solid-cyan = (paint: c-cyan, thickness: 1.5pt)
#let solid-green = (paint: c-green, thickness: 1.5pt)

// ---------------------------------------------------------------------
// 画布
// ---------------------------------------------------------------------
#canvas({
  // 白底铺满整页（固定画布边界）
  draw.rect((0cm, 0cm), (20cm, -H * u * 1cm), fill: white, stroke: none)

  // ============ 面板 (a) ============
  panel-badge(105, 30, "a")
  draw.content(P(267, 53), anchor: "center", name-text("正十一醛"))
  draw-triangle(tri-a)
  draw-ticks(tri-a)
  corner-ones(tri-a)
  draw-tick-labels(tri-a)

  // 曲线：先橙色虚线（内圈），后青色实线（外圈）
  polyline(orange-curve-a, dash-orange)
  polyline(cyan-curve-a, solid-cyan)

  // 标记：左端（底左顶点附近）3 组，右端 3 组；橙三角与青菱形交替出现
  // 原图中橙三角绘制在青菱形之上，故先画菱形再画三角形
  // 左簇
  diamond(105, 382.5)
  diamond(116.5, 374.5)
  diamond(137, 368)
  triangle-mk(112, 383)
  triangle-mk(122, 378)
  triangle-mk(122, 369)
  triangle-mk(151, 363)
  // 右簇
  diamond(359, 342)
  diamond(384, 356)
  diamond(396, 363)
  diamond(411, 375)
  triangle-mk(342, 346)
  triangle-mk(384, 365)
  triangle-mk(397, 377)
  triangle-mk(400, 372)

  // 轴名称
  draw.content(P(67, 426), anchor: "center", name-text("正十二烷"))
  draw.content(P(268.5, 427), anchor: "center", name-text("w"))
  draw.content(P(494, 426), anchor: "center", name-text("甲醇"))

  // ============ 面板 (b) ============
  panel-badge(645, 30, "b")
  draw.content(P(813.5, 53), anchor: "center", name-text("水"))
  draw-triangle(tri-b)
  draw-ticks(tri-b)
  corner-ones(tri-b)
  draw-tick-labels(tri-b)

  // 曲线：橙色虚线在下，绿色实线叠在上面（与原图一致：绿线覆盖橙线）
  polyline(orange-curve-b, dash-orange)
  polyline(green-curve-b, solid-green)

  // 绿色星形标记：底左顶点 2 个重叠星，沿右斜边分布的若干星，底右上方落点 1 个
  for (x, y) in (
    (645, 389), (650, 389), // 底左顶点处的重叠星
    (835, 133), (858, 176), // 右斜边上段
    (887, 225), (892, 233), // 中段紧邻的两颗
    (908, 261), (919, 281), // 中段
    (945, 345), (955, 353), // 右下角弯折处两颗
    (960, 389), // 落到底边上的星
  ) {
    star(x, y)
  }

  // 轴名称
  draw.content(P(641, 426), anchor: "center", name-text("正十二烷"))
  draw.content(P(810, 427), anchor: "center", name-text("w"))
  draw.content(P(999, 426), anchor: "center", name-text("甲醇"))
})
