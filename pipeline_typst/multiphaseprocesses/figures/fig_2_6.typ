// =====================================================================
// 图 2.6 —— 一维/二维与混合自由能曲线的示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_6.png（507×361 px）
//
// 内容：以组分 x1 为横轴的摩尔自由能 g 曲线
//   * 黑色曲线：两相混合（∑n g）的非凸自由能曲线；
//   * 青色曲线：保持相均匀的 g_1D（左端）/ g_2D（右端）；
//   * 红色直线：α、β 两相间的公切线（切点即 x1^α、x1^β）；
//   * 黑点：公切线与曲线的切点/混合态 g_m；
//   * 灰色虚线：x1^α、x1、x1^β 的横向位置。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 507
#let H = 361
// 画布宽 12 cm，按原图比例定高
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.31pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（取自原图） -------------------------
#let c-ink   = rgb("#221F20") // 坐标框、刻度、文字
#let c-cyan  = rgb("#0EAEE5") // g_1D / g_2D 曲线
#let c-red   = rgb("#ED1C24") // 公切线
#let c-grey  = rgb("#8C8C8C") // 虚线辅助线

// 绘图区边界（原图像素）：x: 54→452 对应 x1: 0→1；y: 307（底）→13（顶）
#let x0 = 54
#let x1 = 452
#let yb = 307
#let yt = 13

// 浓度坐标 → 原图像素 x
#let X(xv) = x0 + xv * (x1 - x0)
// 归一化自由能 v（0 = 底边，1 = 顶边）→ 原图像素 y
#let Y(v) = yb - v * (yb - yt)

// 关键横坐标：x1^α = 106、x1 = 243、x1^β = 409（原图像素）
#let xa = 106
#let xm = 243
#let xb = 409

// 线性插值辅助：采样点 (像素 x, 像素 y)，取自原图逐列提取
#let interp(pts, x) = {
  let py = pts.first().at(1)
  for i in range(0, pts.len() - 1) {
    let (xa, ya) = pts.at(i)
    let (xb2, yb2) = pts.at(i + 1)
    if x >= xa and x <= xb2 {
      let t = (x - xa) / (xb2 - xa)
      py = ya + t * (yb2 - ya)
      break
    }
  }
  py
}

// 黑线：两相混合自由能曲线（按原图采样点）
#let g-mix-pts = (
  (54, 76), (62, 100), (70, 120), (78, 138), (86, 153.5), (94, 167.5),
  (102, 180.5), (110, 192), (118, 202.5), (126, 212.5), (134, 221.5),
  (142, 230), (150, 237.5), (158, 244.5), (166, 251), (174, 256.5),
  (182, 262), (190, 266.5), (198, 271), (206, 275), (214, 278), (222, 281),
  (230, 283.5), (238, 286), (246, 287), (254, 288), (262, 288), (270, 288),
  (278, 287), (286, 286), (294, 284), (302, 282), (310, 279), (318, 275.5),
  (326, 272), (334, 267.5), (342, 262.5), (350, 257), (358, 250.5),
  (366, 243.5), (374, 236.5), (382, 228.5), (390, 219.5), (398, 209.5),
  (406, 198.5), (414, 187), (422, 174), (430, 160), (438, 144), (446, 125),
  (452, 102),
)
#let g-mix(x) = interp(g-mix-pts, x)

// 青线：g_1D（左端陡降后几乎水平）/ g_2D（右端下凹），按原图采样点
#let g-1d-pts = (
  (54, 75), (62, 86), (70, 94), (78, 99), (86, 102), (94, 103),
  (102, 104), (142, 104), (190, 104), (198, 103), (270, 103),
  (278, 104), (286, 105), (294, 107), (302, 108), (310, 110),
  (318, 111), (326, 113), (334, 114), (342, 115), (350, 117),
  (358, 118), (366, 119), (374, 120), (382, 121), (390, 121.6),
  (398, 122), (406, 122), (414, 122), (422, 120), (430, 117),
  (438, 113), (446, 106), (452, 98),
)
#let g-1d(x) = interp(g-1d-pts, x)

// ------------------------- 基本绘图函数 -------------------------

// 曲线：按像素采样、用折线密集连接（视觉上平滑）
#let curve(fn, step: 3, col: c-ink, thick: 1.4pt) = {
  let pts = ()
  let x = x0
  while x <= x1 {
    pts.push(P(x, fn(x)))
    x += step
  }
  draw.line(..pts, stroke: stroke(paint: col, thickness: thick, join: "round"))
}

// 灰色长虚线
#let dashed(x, ya, yb2) = {
  draw.line(P(x, ya), P(x, yb2),
    stroke: stroke(paint: c-grey, thickness: 1pt, dash: (4pt, 4pt)))
}

// 带下标的数学标签
#let lbl(x, y, body, size: 4.7pt, anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: c-ink, body), anchor: anchor)
}

// =====================================================================
#canvas({
  // 白色底板固定画布边界为 507×361 px 对应的整页
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // --- 辅助虚线（x1^α、x1、x1^β），从公切线/曲线画到底边 ---
  dashed(xa, 105, yb)
  dashed(xm, 114, yb)
  dashed(xb, 122, yb)

  // --- 三条曲线 ---
  curve(g-mix) // 黑色混合自由能曲线
  curve(g-1d, col: c-cyan) // 青色 g_1D / g_2D 曲线

  // --- 公切线（红线）与切点（黑点） ---
  draw.line(P(107, 105), P(405, 123), stroke: stroke(paint: c-red, thickness: 1.4pt))
  draw.circle(P(243, 114), radius: 3.2 * u, fill: c-ink, stroke: none)

  // --- 坐标框 ---
  draw.rect(P(x0, yt), P(x1, yb), stroke: stroke(paint: c-ink, thickness: 1.1pt))

  // --- 刻度（左轴 2 个内向短刻度位于原图 y≈131 / y≈248，底轴 4 个短刻度） ---
  for yy in (131, 248) {
    draw.line(P(x0, yy), P(x0 + 9, yy), stroke: stroke(paint: c-ink, thickness: 1pt))
  }
  for xv in (0, 0.25, 0.5, 0.75, 1) {
    let px = x0 + xv * (x1 - x0)
    draw.line(P(px, yb), P(px, yb - 8), stroke: stroke(paint: c-ink, thickness: 1pt))
  }

  // --- 坐标轴数字与符号 ---
  lbl(51, 330, $0$, size: 6.26pt)
  lbl(456, 330, $1$, size: 6.26pt)
  // 轴标题 x1（原图为粗体正体 x + 下标 1，中心 x≈253、y≈342）
  draw.content(P(253, 342), text(size: 7.44pt, fill: c-ink, $bold("x"_1)$))

  // 关键组成标注（原图 x≈108 / 406，y≈333）
  lbl(108, 333, $x_1^alpha$, size: 7.05pt)
  lbl(406, 333, $x_1^beta$, size: 7.05pt)

  // 曲线端部标注：g_1D（左上）、g_2D（右上）
  lbl(30, 55, $g_("1D")$, size: 7.05pt)
  lbl(480, 70, $g_("2D")$, size: 7.05pt)

  // 纵轴标题 g（逆时针旋转 90°，原图字形较大，中心 x≈21、y≈144）
  draw.content(P(21, 144), text(size: 8.61pt, fill: c-ink, $bold(g)$), anchor: "center",
    angle: 90deg)

  // 切点标注 g_m（位于黑点右下方）
  lbl(258, 148, $g_m$, size: 7.05pt)
})
