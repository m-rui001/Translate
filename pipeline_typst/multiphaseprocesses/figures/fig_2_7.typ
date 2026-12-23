// =====================================================================
// 图 2.7 —— 三元体系在不同温度变化下的相行为（三个子图 a / b / c）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_7.png（1040×335 px）
//
// 约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布；
//   * 每个子图为一个等边三角形相图，灰色区域为两相区（Ⅱ），
//     白色区域为单相区（Ⅰ）；虚线表示相界随温度移动的轨迹；
//   * 箭头 ↑ / ↓ 表示升温 / 降温方向。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1040 : 335，宽 19 cm
#let u = 19 / 1040
#set page(width: 19cm, height: 335 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板与线型
#let c-gray = rgb("#BBBDC0") // 两相区填充灰
#let c-ink  = rgb("#222222") // 线条与文字
#let boundary = stroke(paint: c-ink, thickness: 1.1pt) // 相界实线
#let tri-stroke = stroke(paint: c-ink, thickness: 1.1pt) // 三角形边框
#let dash-stroke = stroke(paint: c-ink, thickness: 1pt, dash: (5pt, 3.5pt)) // 虚线

// 文字样式
#let sym(body, size: 10.5pt) = text(size: size, fill: c-ink, body)

// 子图编号圆圈（a / b / c）：斜体加粗字母 + 细圆框
#let panel-tag(cx, cy, letter) = {
  draw.circle(P(cx, cy), radius: 19 * u, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(cx, cy + 1), text(size: 14pt, style: "italic", weight: "bold", fill: c-ink, letter), anchor: "center")
}

// 三角形相图外框：顶点 (ax, ay)，底边左右端点 (lx, by)、(rx, by)
#let triangle(ax, ay, lx, rx, by) = {
  draw.line(P(ax, ay), P(lx, by), P(rx, by), close: true, stroke: tri-stroke)
}

// 三角形顶点的 C / A / B 字母标注
#let vertex-labels(ax, ay, lx, rx, by) = {
  draw.content(P(ax, ay - 12), sym[C], anchor: "center")
  draw.content(P(lx - 14, by + 12), sym[A], anchor: "center")
  draw.content(P(rx + 14, by + 12), sym[B], anchor: "center")
}

// 二次贝塞尔（单控制点）辅助
#let qbez(p0, c, p3, st) = draw.bezier(
  P(p0.at(0), p0.at(1)),
  P(p3.at(0), p3.at(1)),
  P(c.at(0), c.at(1)),
  stroke: st,
)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(1040, 335), fill: white, stroke: none)

  // ===================================================================
  // 子图 (a)：单个两相区（穹顶状）占据三角形下部
  // ===================================================================
  {
    let ax = 180
    let ay = 62
    let lx = 43
    let rx = 318
    let by = 303
    panel-tag(27, 30, [a])
    triangle(ax, ay, lx, rx, by)
    vertex-labels(ax, ay, lx, rx, by)

    // 两相区：灰色穹顶（底边贴三角形底边，顶点在中央）
    // 边界：左端点 (52,302) → 二次控制点 (181,105) → 右端点 (310,302)
    let dome = (
      (52, 302), (142, 190), (181, 203.5), (220, 190), (310, 302),
    )
    // 用多段平滑曲线绘制穹顶边界，并填充灰色
    draw.bezier(P(52, 302), P(310, 302), P(181, 105), stroke: none, fill: c-gray)
    // 穹顶上边界（重新描黑边，覆盖填充边缘）
    qbez((52, 302), (181, 105), (310, 302), boundary)

    // 内部虚线：相界随温度移动的轨迹
    qbez((55, 293), (181, 234), (307, 293), dash-stroke)

    // 标注：区域 Ⅰ / Ⅱ 及升降温度箭头
    draw.content(P(182, 135), sym[I], anchor: "center")
    draw.content(P(181, 197), sym[T#h(1pt)↓], anchor: "center")
    draw.content(P(181, 238), sym[II], anchor: "center")
    draw.content(P(181, 283), sym[T#h(1pt)↑], anchor: "center")
  }

  // ===================================================================
  // 子图 (b)：三个两相区（左右沿边的楔形 + 底部穹顶）
  // ===================================================================
  {
    let ax = 530
    let ay = 62
    let lx = 393
    let rx = 668
    let by = 303
    panel-tag(378, 30, [b])
    triangle(ax, ay, lx, rx, by)
    vertex-labels(ax, ay, lx, rx, by)

    // --- 左侧楔形两相区 ---
    // 外边界沿三角形左边（从 (505,106) 到 (416,263)），
    // 内边界为一条向右凸的曲线，两条边界围成叶片形。
    let l-top = (505, 107)
    let l-bot = (416, 263)
    // 填充：沿左边界直线 + 内边界曲线闭合
    draw.bezier(P(505, 106), P(416, 263), P(512, 165), P(478, 240), fill: c-gray, stroke: none)
    draw.line(P(505, 106), P(416, 263), stroke: none, fill: c-gray)
    // 内边界曲线（黑色相界）
    draw.bezier(P(505, 106), P(416, 263), P(512, 165), P(478, 240), stroke: boundary)
    // 内部虚线
    draw.bezier(P(507, 120), P(440, 245), P(506, 170), P(456, 225), stroke: dash-stroke)

    // --- 右侧楔形两相区（与左侧形状相近但更饱满） ---
    draw.bezier(P(556, 106), P(645, 263), P(549, 170), P(590, 238), fill: c-gray, stroke: none)
    draw.line(P(556, 106), P(645, 263), stroke: none, fill: c-gray)
    draw.bezier(P(556, 106), P(645, 263), P(549, 170), P(590, 238), stroke: boundary)
    draw.bezier(P(556, 120), P(622, 245), P(558, 172), P(605, 228), stroke: dash-stroke)

    // --- 底部穹顶两相区 ---
    draw.bezier(P(430, 302), P(630, 302), P(530, 228), fill: c-gray, stroke: none)
    qbez((430, 302), (530, 228), (630, 302), boundary)
    qbez((446, 294), (530, 258), (614, 294), dash-stroke)

    // --- 标注 ---
    draw.content(P(530, 113), sym[I], anchor: "center")
    // 左楔形内
    draw.content(P(480, 190), sym[T#h(1pt)↑], anchor: "center")
    draw.content(P(472, 213), sym[II], anchor: "center")
    // 中部两处降温
    draw.content(P(505, 203), sym[T#h(1pt)↓], anchor: "center")
    draw.content(P(539, 203), sym[T#h(1pt)↓], anchor: "center")
    // 右楔形内
    draw.content(P(595, 190), sym[T#h(1pt)↑], anchor: "center")
    draw.content(P(590, 213), sym[II], anchor: "center")
    // 中央下方降温
    draw.content(P(536, 242), sym[T#h(1pt)↓], anchor: "center")
    // 底部穹顶内
    draw.content(P(530, 271), sym[II], anchor: "center")
    draw.content(P(530, 290), sym[T#h(1pt)↑], anchor: "center")
  }

  // ===================================================================
  // 子图 (c)：大两相区覆盖中部 + 顶部和底部为单相区
  // ===================================================================
  {
    let ax = 870
    let ay = 62
    let lx = 733
    let rx = 1007
    let by = 303
    panel-tag(722, 30, [c])
    triangle(ax, ay, lx, rx, by)
    vertex-labels(ax, ay, lx, rx, by)

    // 灰色区域多边形：
    //   上边界：从左腰 (822,146) 近水平延伸到右腰 (918,150)；
    //   右边界：沿三角形右腰下行到 (984,270)；
    //   下边界：近乎水平的直线返回左腰 (751,275)；
    //   左边界：沿左腰上行回 (822,146)。
    // 先用采样点构造多边形填充（曲线部分留待后面用贝塞尔精确描边）
    let upper = ()
    // 上边界采样（近水平微弧）
    for i in range(0, 16) {
      let t = i / 15
      // 二次曲线：P0=(822,146)，C=(870,154)，P3=(920,149)
      let x = (1 - t) * (1 - t) * 822 + 2 * (1 - t) * t * 870 + t * t * 920
      let y = (1 - t) * (1 - t) * 146 + 2 * (1 - t) * t * 154 + t * t * 149
      upper.push((x, y))
    }
    let poly = upper
    poly.push((984, 270)) // 右下角（右腰上）
    poly.push((751, 275)) // 左下角（左腰上）
    draw.line(..poly.map(p => P(p.at(0), p.at(1))), close: true, fill: c-gray, stroke: none)

    // 描边：上边界曲线（黑实线）
    qbez((822, 146), (870, 154), (920, 149), boundary)
    // 下边界直线
    draw.line(P(751, 275), P(984, 270), stroke: boundary)
    // 右侧与左侧的灰色覆盖已由三角形边框界定

    // 内部两条虚线：从右上角出发的“回环”相界
    // 外支：向左下兜至约 (838,240)，再沿下缘向右下回到右下角
    draw.bezier(P(916, 150), P(838, 240), P(820, 165), P(800, 210), stroke: dash-stroke)
    draw.bezier(P(838, 240), P(960, 268), P(870, 255), P(920, 260), stroke: dash-stroke)
    // 内支：从右上角近竖直下行，再弯向右下并入下缘
    draw.bezier(P(910, 150), P(900, 240), P(895, 180), P(890, 215), stroke: dash-stroke)
    draw.bezier(P(900, 240), P(935, 262), P(905, 250), P(920, 258), stroke: dash-stroke)

    // 标注
    draw.content(P(873, 112), sym[I], anchor: "center")
    draw.content(P(875, 135), sym[↓], anchor: "center")
    draw.content(P(800, 255), sym[II], anchor: "center")
    draw.content(P(816, 219), sym[↑], anchor: "center")
    draw.content(P(937, 219), sym[↑↑], anchor: "center")
    draw.content(P(868, 290), sym[I], anchor: "center")
  }
})
