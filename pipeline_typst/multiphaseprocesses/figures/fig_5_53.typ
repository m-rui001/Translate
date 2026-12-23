// =====================================================================
// 图 5.53 —— 精馏塔内组分分布曲线及线性变换 x̄ = A x 示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_53.png（745×459 px）
//
// 画面结构：
//   * 左、右两座精馏塔示意（灰色塔体外壳 + 黑色矩形塔内区域，塔顶/塔底为弧形封头）；
//   * 每座塔内画有 4 条组分沿塔高的分布曲线（红、蓝、绿、浅灰）；
//   * 塔顶标注 0、x_i（右塔为 x̄_i）、1；塔顶右侧箭头标注 x_A^Dist（右塔 x^Dist）；
//   * 两塔之间水平箭头标注 x̄ = Ax，表示右塔分布由左塔分布经线性变换 A 得到。
// 曲线坐标自原图逐条采样（每 20 px 一个采样点），以折线平滑连接。
//
// 绘制约定：
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为画布坐标；
//   * 全部为 CeTZ 矢量代码，不引用位图。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 745×459，宽 14 cm
#let u = 14 / 745
#set page(width: 14cm, height: 459 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-ink   = rgb("#221F20") // 塔内矩形、箭头、文字
#let c-shell = rgb("#808080") // 塔体外壳（灰）
#let c-red   = rgb("#ED1C24")
#let c-blue  = rgb("#0EAEE5")
#let c-green = rgb("#89C763")
#let c-gray  = rgb("#BBBDC0")

#let shell = stroke(paint: c-shell, thickness: 1.8pt)
#let frame = stroke(paint: c-ink, thickness: 2.0pt)
#let axis  = stroke(paint: c-ink, thickness: 1.4pt)

// 曲线绘制：点列 ((x, y), ...) → Catmull-Rom 平滑曲线（与原图光滑曲线一致）
#let curve(pts, col) = draw.catmull(
  ..pts.map(((x, y)) => P(x, y)),
  stroke: stroke(paint: col, thickness: 2.0pt),
)

// 塔体外壳（左右各一）：矩形内框 + 弧形上下封头外壳
#let column-shell(xl, xr, il, ir) = {
  // 内框（黑色矩形）
  draw.rect(P(il, 63), P(ir, 415), stroke: frame)
  // 外壳：左侧竖线、右侧竖线
  draw.line(P(xl, 45), P(xl, 432), stroke: shell)
  draw.line(P(xr, 45), P(xr, 432), stroke: shell)
  // 顶部弧形封头（自左端经顶点到右端）
  let cx = (xl + xr) / 2
  let rx = (xr - xl) / 2
  draw.arc(P(xr, 45), start: 0deg, stop: 180deg, radius: (rx * u, 32 * u), stroke: shell)
  // 底部弧形封头（向下凸出）
  draw.arc(P(xl, 432), start: 180deg, stop: 360deg, radius: (rx * u, 8 * u), stroke: shell)
}

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(745, 459), fill: white, stroke: none)

  // ---------------- 两座精馏塔 ----------------
  // 左塔：外壳 13..245，内框 30..228；右塔：外壳 420..651，内框 437..635
  column-shell(13, 245, 30, 228)
  column-shell(420, 651, 437, 635)

  // ---------------- 左塔四条分布曲线 ----------------
  // 浅灰曲线（置于底层）
  curve(((28, 62), (48, 76), (62, 96), (70, 130), (68, 180), (64, 240), (60, 290), (43, 315),
         (79, 330), (147, 345), (187, 360), (197, 375), (199, 390), (199, 405)), c-gray)
  // 红色曲线
  curve(((31, 72), (46, 98), (72, 122), (102, 142), (124, 162), (139, 182), (148, 202),
         (153, 222), (155, 242), (156, 262), (157, 282), (156, 302), (142, 322), (82, 342),
         (40, 362), (34, 382), (33, 402)), c-red)
  // 绿色曲线
  curve(((31, 64), (60, 95), (84, 122), (78, 142), (63, 162), (52, 182), (45, 202),
         (41, 222), (39, 242), (38, 262), (38, 282), (38, 302), (37, 322), (35, 342),
         (34, 362)), c-green)
  // 蓝色曲线
  curve(((228, 64), (212, 82), (177, 102), (134, 122), (112, 142), (104, 162), (100, 182), (98, 202),
         (97, 222), (97, 242), (96, 262), (96, 282), (96, 302), (92, 322), (72, 342),
         (60, 362), (58, 382), (58, 402)), c-blue)

  // ---------------- 右塔三条分布曲线（原图右塔无浅灰曲线） ----------------
  // 红色曲线（仅下半段可见，自右侧边界向下延伸）
  curve(((635, 300), (610, 322), (532, 342), (476, 362), (467, 382), (466, 402)), c-red)
  // 绿色曲线
  curve(((635, 64), (624, 90), (618, 102), (592, 122), (563, 142), (540, 162), (526, 182), (517, 202),
         (513, 222), (510, 242), (509, 262), (508, 282), (508, 302), (502, 322), (484, 342),
         (470, 362), (467, 382), (466, 402)), c-green)
  // 蓝色曲线
  curve(((634, 65), (610, 92), (582, 102), (541, 122), (519, 142), (511, 162), (507, 182), (505, 202),
         (504, 222), (504, 242), (503, 262), (504, 282), (503, 302), (498, 322), (480, 342),
         (468, 362), (465, 382), (464, 402)), c-blue)

  // ---------------- 塔顶标注 ----------------
  draw.content(P(36, 49), text(fill: c-ink, size: 10.5pt)[0], anchor: "center")
  draw.content(P(131, 47), text(fill: c-ink, size: 10.5pt, style: "italic")[x#sub[i]], anchor: "center")
  draw.content(P(220, 49), text(fill: c-ink, size: 10.5pt)[1], anchor: "center")

  draw.content(P(444, 49), text(fill: c-ink, size: 10.5pt)[0], anchor: "center")
  draw.content(P(536, 47), text(fill: c-ink, size: 10.5pt, style: "italic")[x̄#sub[i]], anchor: "center")
  draw.content(P(628, 49), text(fill: c-ink, size: 10.5pt)[1], anchor: "center")

  // ---------------- 顶部出口箭头及标注 ----------------
  // 左塔：x_A^Dist
  draw.line(P(252, 55), P(322, 55), stroke: axis)
  draw.line(P(308, 47), P(322, 55), P(308, 63), stroke: axis)
  draw.content(P(282, 32), text(fill: c-ink, size: 11pt, style: "italic")[x#sub[A]#super[Dist]], anchor: "center")
  // 右塔：x^Dist
  draw.line(P(650, 55), P(722, 55), stroke: axis)
  draw.line(P(708, 47), P(722, 55), P(708, 63), stroke: axis)
  draw.content(P(692, 31), text(fill: c-ink, size: 11pt, style: "italic")[x#super[Dist]], anchor: "center")

  // ---------------- 中间变换箭头 x̄ = Ax ----------------
  draw.line(P(294, 242), P(366, 242), stroke: axis)
  draw.line(P(352, 234), P(366, 242), P(352, 250), stroke: axis)
  draw.content(P(331, 212), text(fill: c-ink, size: 11pt)[x̄=Ax], anchor: "center")
})
