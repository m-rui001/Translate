// =====================================================================
// 图 4.78 —— 表面活性剂浓度对浊点温度的影响（操作区与灵敏度）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_78.png（826×728 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点，y 向下），由 P(x, y) 换算到画布；
//   * 坐标框：x = 98~801 px（对应 0~20 wt%），y = 24~629 px（对应 95~50 °C）；
//     坐标换算：xpx = 98 + 35.15·x，ypx = 629 − 13.422·(T − 50)；
//   * 阴影区为操作区（Operation region），由黑色虚线边界围成；
//     数据曲线/联结线按原图颜色分三类：黑（α=50%,Y=0%）、蓝（α=60%,Y=0%）、
//     红（α=50%,Y=20%）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 826 : 728，宽 17 cm
#let u = 17 / 826
#set page(width: 17cm, height: 728 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#221F20")
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, fill: c-ink, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-blue = rgb("#29ABE2") // 蓝色数据点与联结线
#let c-red = rgb("#ED1C24") // 红色数据点与联结线
#let c-fill = rgb("#DDDEDF") // 操作区浅灰填充
#let c-dot = rgb("#666666") // 引出点线

// 坐标框几何常量（原图像素）
#let x-l = 98
#let x-r = 801
#let y-t = 24
#let y-b = 629

// 数据坐标 → 原图像素坐标
#let X(x) = x-l + (x-r - x-l) / 20 * x
#let Y(t) = y-b - (y-b - y-t) / 45 * (t - 50)

// 描边样式
#let frame-stroke = stroke(paint: c-ink, thickness: 1.1pt, join: "round", cap: "round")
#let dashed-black = stroke(paint: c-ink, thickness: 1.1pt, cap: "round", dash: (7pt, 4pt))
#let dotted-ink = stroke(paint: c-dot, thickness: 0.9pt, dash: (1.2pt, 2.2pt))

// ---------------------------------------------------------------------
// 实验点符号
// ---------------------------------------------------------------------
// 黑色方块（边长 11 px）
#let bsq(x, y, h: 5.5) = draw.rect(P(x - h, y - h), P(x + h, y + h), fill: c-ink, stroke: none)

// 蓝色/红色圆点（半径 6.5 px，带黑色细描边）
#let dot(x, y, col) = draw.circle(P(x, y), radius: 6.5 * u, fill: col, stroke: stroke(paint: c-ink, thickness: 0.6pt))

// 数据点与联结线的统一绘制：点置于线之上
#let tie-line(a, b, col) = draw.line(
  P(X(a.at(0)), Y(a.at(1))),
  P(X(b.at(0)), Y(b.at(1))),
  stroke: stroke(paint: col, thickness: 1.1pt, cap: "round", dash: (6pt, 4pt)),
)

#canvas({
  // 白色底板：固定整幅图的画布边界
  draw.rect(P(0, 0), P(826, 728), fill: white, stroke: none)

  // ===================================================================
  // 1) 操作区（灰色多边形）
  // ===================================================================
  draw.line(
    P(308, 46), P(327, 40), P(379, 191), P(433, 282), P(519, 413),
    P(433, 345), P(379, 283.5), P(308, 175),
    close: true, fill: c-fill, stroke: none,
  )

  // ===================================================================
  // 2) 黑色虚线边界与区域分界
  // ===================================================================
  // 左边界：Tl 点向下延伸到右下方
  draw.line(P(308, 180), P(379, 283.5), P(433, 345), P(519, 413), stroke: dashed-black)
  // 右边界：Tu 点向下延伸到同一交点
  draw.line(P(308, 46), P(379, 191), P(433, 282), P(519, 413), stroke: dashed-black)
  // 下部两条分支：近水平的一支（区域 1 上界）与向右下的一支
  draw.line(P(519, 413), P(590.5, 404), P(660.5, 410), stroke: dashed-black)
  draw.line(P(519, 413), P(590.5, 482), P(660.5, 542), stroke: dashed-black)

  // ===================================================================
  // 3) 数据联结线（红、蓝虚线）
  // ===================================================================
  // 红色：上组 (6,88.5)→(8,80.8)→(9.5,72.1)
  tie-line((6, 88.5), (8, 80.8), c-red)
  tie-line((8, 80.8), (9.5, 72.1), c-red)
  // 红色：下组 (6,78.7)→(8,72.1)→(9.5,67.1)
  tie-line((6, 78.7), (8, 72.1), c-red)
  tie-line((8, 72.1), (9.5, 67.1), c-red)
  // 蓝色：上组 (6.5,93.8)→(8,83.4)→(9.5,78.8)
  tie-line((6.5, 93.8), (8, 83.4), c-blue)
  tie-line((8, 83.4), (9.5, 78.8), c-blue)
  // 蓝色：下组 (6.5,85.8)→(8,78.8)→(9.5,74.8)
  tie-line((6.5, 85.8), (8, 78.8), c-blue)
  tie-line((8, 78.8), (9.5, 74.8), c-blue)

  // ===================================================================
  // 4) 数据点
  // ===================================================================
  // 黑色方块：α = 50 %, Y = 0 %
  for (x, t) in (
    (6, 93.4), (6, 83.4),
    (8, 82.6), (8, 75.7),
    (9.5, 75.8), (9.5, 71.1),
    (12, 66.1),
    (14, 66.7), (14, 60.9),
    (16, 66.3), (16, 56.5),
  ) { bsq(X(x), Y(t)) }
  // 蓝色圆点：α = 60 %, Y = 0 %
  for (x, t) in (
    (6.5, 93.8), (6.5, 85.8),
    (8, 83.4), (8, 78.8),
    (9.5, 78.8), (9.5, 74.8),
  ) { dot(X(x), Y(t), c-blue) }
  // 红色圆点：α = 50 %, Y = 20 %
  for (x, t) in (
    (6, 88.5), (6, 78.7),
    (8, 80.8), (8, 72.1),
    (9.5, 72.1), (9.5, 67.1),
  ) { dot(X(x), Y(t), c-red) }

  // ===================================================================
  // 5) 坐标框与刻度
  // ===================================================================
  draw.rect(P(x-l, y-t), P(x-r, y-b), stroke: frame-stroke)
  // x 轴：主刻度每 2 wt%，次刻度每 0.5 wt%；上下两边刻度均朝框内
  let x-ticks = {
    for k in range(0, 41) {
      let v = k * 0.5
      let xx = X(v)
      let major = calc.rem(k, 4) == 0
      let len = if major { 10 } else { 5 }
      draw.line(P(xx, y-b), P(xx, y-b - len), stroke: frame-stroke)
      draw.line(P(xx, y-t), P(xx, y-t + len), stroke: frame-stroke)
    }
  }
  x-ticks
  // y 轴：主刻度每 5 °C，次刻度每 1 °C；左右两边刻度均朝框内
  for k in range(0, 46) {
    let t = 50 + k
    let yy = Y(t)
    let major = calc.rem(k, 5) == 0
    let len = if major { 10 } else { 5 }
    draw.line(P(x-l, yy), P(x-l + len, yy), stroke: frame-stroke)
    draw.line(P(x-r, yy), P(x-r - len, yy), stroke: frame-stroke)
  }

  // x 轴刻度数字
  for k in range(0, 11) {
    let v = k * 2
    draw.content(P(X(v), 652), [#text(size: 10.5pt, str(v))])
  }
  // y 轴刻度数字
  for k in range(0, 10) {
    let t = 50 + k * 5
    draw.content(P(80, Y(t)), anchor: "east", [#text(size: 10.5pt, str(t))])
  }
  // 坐标轴标题
  draw.content(P(437, 704), [#text(size: 12.5pt)[Surfactant concentration γ [wt%]]])
  draw.content(P(26, 330), rotate(-90deg, reflow: true)[#text(size: 12.5pt)[Temperature [°C]]])

  // ===================================================================
  // 6) 特征温度标注（Tu / Topt / Tl）与点线引出线
  // ===================================================================
  // 三条点线分别指向 Tu 方块、Topt 红点和 Tl 方块
  draw.line(P(268, 46), P(303, 46), stroke: dotted-ink)
  draw.line(P(280, 112), P(302, 112), stroke: dotted-ink)
  draw.line(P(268, 180), P(303, 180), stroke: dotted-ink)
  // 文字（T 带下标）
  draw.content(P(250, 45), [#text(size: 11.5pt)[T#sub[u]]])
  draw.content(P(256, 113), [#text(size: 11.5pt)[T#sub[opt]]])
  draw.content(P(248, 181), [#text(size: 11.5pt)[T#sub[l]]])

  // ===================================================================
  // 7) 区域编号与操作区说明
  // ===================================================================
  // 上方的 2（带上划线）
  draw.content(P(416, 109), [#text(size: 12.5pt)[2]])
  draw.line(P(406, 94.5), P(426, 94.5), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  // 中部的 3
  draw.content(P(380, 195), [#text(size: 12.5pt)[3]])
  // 下方的 2（带下划线）
  draw.content(P(412, 458), [#text(size: 12.5pt)[2]])
  draw.line(P(404, 470), P(420, 470), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  // 右下方的 1
  draw.content(P(594, 404), [#text(size: 12.5pt)[1]])

  // “Operation region” 文字与指向操作区边界的箭头
  draw.content(P(635, 258), [#text(size: 12.5pt)[Operation]])
  draw.content(P(635, 286), [#text(size: 12.5pt)[region]])
  draw.line(P(580, 291), P(468, 369), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(474, 360), P(466, 370), P(479, 373), stroke: stroke(paint: c-ink, thickness: 0.9pt))

  // ===================================================================
  // 8) 右上角图例（圆角矩形）
  // ===================================================================
  draw.rect(P(513, 37), P(788, 150), radius: 12 * u, fill: white, stroke: frame-stroke)
  // 第一行：黑色方块
  bsq(536, 56)
  draw.content(P(558, 57), anchor: "west", [#text(size: 11pt)[α = 50 %, Y = 0 %]])
  // 第二行：蓝色圆点
  dot(536, 95.5, c-blue)
  draw.content(P(558, 96), anchor: "west", [#text(size: 11pt)[α = 60 %, Y = 0 %]])
  // 第三行：红色圆点
  dot(536, 128.8, c-red)
  draw.content(P(558, 129), anchor: "west", [#text(size: 11pt)[α = 50 %, Y = 20 %]])

  // ===================================================================
  // 9) 左下角灵敏度表（圆角矩形 + 表头横线）
  // ===================================================================
  draw.rect(P(109, 502), P(553, 618), radius: 10 * u, fill: white, stroke: frame-stroke)
  draw.line(P(116, 534.5), P(547, 534.5), stroke: frame-stroke)
  // 表头
  draw.content(P(229, 520), [#text(size: 11pt)[Sensitivity T#sub[opt]]])
  draw.content(P(404, 520), [#text(size: 11pt)[Sensitivity T#sub[u]–T#sub[l]]])
  // 三行数据：参数符号 | Topt 灵敏度 | Tu−Tl 灵敏度
  let rows = (
    ("α", "0.1 °C/%", "−0.2 °C/%"),
    ("γ", "−4.4 °C/%", "−1.8 °C/%"),
    ("Y", "−0.2 °C/%", "0.1 °C/%"),
  )
  for (i, row) in rows.enumerate() {
    let yy = 549 + i * 22.5
    draw.content(P(137, yy), [#text(size: 11pt, row.at(0))])
    draw.content(P(274, yy), [#text(size: 11pt, row.at(1))])
    draw.content(P(471, yy), [#text(size: 11pt, row.at(2))])
  }
})
