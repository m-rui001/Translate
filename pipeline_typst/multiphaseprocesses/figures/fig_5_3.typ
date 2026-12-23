// =====================================================================
// 图 5.3 —— 建模阶段的通用方程组与仿真阶段的实例化方程（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_3.png（1668×714 px）
//
// 画面结构：
//   * 左侧圆角框：建模阶段（Modeling stage）的通用方程组 (15)–(21)；
//   * 右侧圆角框：仿真阶段（Simulation stage）的实例化方程组 (245)–(251)；
//   * 两框之间用两条斜线连接，表示"由通用方程实例化得到具体方程"的放大关系；
//   * 左下与右上分别标注阶段名称与说明。
// 说明：公式全部用 Typst 数学排版，字号按原图比例缩小，以保证长公式完整落在框内。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图比例 1668 : 714，宽 18 cm
#let u = 18 / 1668
#set page(width: 18cm, height: 714 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#111111")
#let box-stroke = stroke(paint: c-ink, thickness: 1.1pt)

// 圆角矩形框（原图为细黑线、约 14 px 圆角）
#let frame(x0, y0, x1, y1) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  radius: 14 * u * 1cm,
  stroke: box-stroke,
  fill: white,
)

// 标题文字（粗斜体阶段名 / 粗体说明）
#let title-bold-italic(x, y, body, size: 12.5pt) = draw.content(
  P(x, y),
  text(size: size, weight: "bold", style: "italic", fill: c-ink, body),
  anchor: "west",
)
#let title-bold(x, y, body, size: 12pt) = draw.content(
  P(x, y),
  text(size: size, weight: "bold", fill: c-ink, body),
  anchor: "west",
)

// 公式行：编号右对齐于 x-num，公式主体左对齐于 x-math，垂直中心位于 y
#let eq(num-x, math-x, y, num, body) = {
  draw.content(P(num-x, y), text(size: 5.2pt, fill: c-ink, "(" + str(num) + ")"), anchor: "east")
  draw.content(P(math-x, y), text(size: 5.2pt, fill: c-ink, body), anchor: "west")
}

#canvas({
  // 白色底，固定画布边界
  draw.rect((0pt, 0pt), (18cm, -714 * u * 1cm), fill: white, stroke: none)

  // ===================================================================
  // 一、两个圆角框与框间连线（先画框，再画连线和文字）
  // ===================================================================
  frame(30, 52, 720, 515)   // 左框：建模阶段
  frame(834, 129, 1644, 689) // 右框：仿真阶段
  // 放大关系的两条斜线：左框右角 → 右框左角
  draw.line(P(720, 52), P(834, 129), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(720, 515), P(834, 689), stroke: stroke(paint: c-ink, thickness: 1.2pt))

  // ===================================================================
  // 二、左框：建模阶段通用方程组 (15)–(21)
  //     编号列右对齐于 x=82；公式列自 x=108 起左对齐。
  // ===================================================================
  let nx = 86
  let mx = 104
  // 压力差定义
  eq(nx, mx, 134, 15, $Delta p_(t r) = p_(t r + 1) - p_(t r)$)
  eq(nx, mx, 184, 16, $Delta p_(t r = 0) = p_(t r = 1) - p_(t r = 0)$)
  // 摩尔分数归一化
  eq(nx, mx, 234, 17, $1 = display(sum_(i = 1)^(N C) x_(t r,i))$)
  eq(nx, mx, 286, 18, $1 = display(sum_(i = 1)^(N C) y_(t r,i))$)
  // 再沸器总物料衡算
  eq(nx, mx, 339, 19, $0 = F_(t r = N T R)^(L,n) - F_(t r = N T R + 1)^(L,n) - F^(L,n,"Reboiler,in")$)
  // 焓衡算（含热损失项）与组分衡算（含反应源项）
  eq(nx, mx, 393, 20, $0 = F_(t r)^(F,n) dot h^(F,n) + F_(t r - 1)^(L,n) dot h_(t r - 1)^(L,n) + F_(t r + 1)^(V,n) dot h_(t r + 1)^(V,n) - F_(t r)^(L,n) dot h_(t r)^(L,n) - F_(t r)^(V,n) dot h_(t r)^(V,n) + Q_(t r)^"Loss"$)
  eq(nx, mx, 446, 21, $0 = F_(t r)^(F,n) dot x_i^F + F_(t r - 1)^(L,n) dot x_(t r - 1,i) + F_(t r + 1)^(V,n) dot y_(t r + 1,i) - F_(t r)^(L,n) dot x_(t r,i) - F_(t r)^(V,n) dot y_(t r,i) + r_(t r,i)^n$)

  // ===================================================================
  // 三、右框：仿真阶段实例化方程 (245)–(251)
  //     这些方程是左框式 (21) 在具体塔板与组分上的展开（含回流股项）。
  //     编号列右对齐于 x=880；公式列自 x=905 起左对齐。
  // ===================================================================
  let nx2 = 882
  let mx2 = 900
  // (245)：第一块塔板（进料 + 回流液 + 上升气相 - 下降液相 - 侧线气相 + 反应项）
  eq(nx2, mx2, 237, 245, $0 = F_(t r = 1)^(F,n) dot x_(i = 1)^F + F^(D,L,"Reflux,n") dot x_(i = 1)^D + F_(t r = 2)^(V,n) dot y_(t r = 2,i = 1) - F_(t r = 1)^(L,n) dot x_(t r = 1,i = 1) - F^(D,V,n) dot y_(i = 1)^d + r_(t r = 1,i = 1)^n$)
  // (246)–(251)：塔板 tr = 2 … 7 的通用展开式，邻板指标逐行递增
  eq(nx2, mx2, 291.5, 246, $0 = F_(t r = 2)^(F,n) dot x_(i = 1)^F + F_(t r = 1)^(L,n) dot x_(t r = 1,i = 1) + F_(t r = 3)^(V,n) dot y_(t r = 3,i = 1) - F_(t r = 2)^(L,n) dot x_(t r = 2,i = 1) - F_(t r = 2)^(V,n) dot y_(t r = 2,i = 1) + r_(t r = 2,i = 1)^n$)
  eq(nx2, mx2, 346.5, 247, $0 = F_(t r = 3)^(F,n) dot x_(i = 1)^F + F_(t r = 2)^(L,n) dot x_(t r = 2,i = 1) + F_(t r = 4)^(V,n) dot y_(t r = 4,i = 1) - F_(t r = 3)^(L,n) dot x_(t r = 3,i = 1) - F_(t r = 3)^(V,n) dot y_(t r = 3,i = 1) + r_(t r = 3,i = 1)^n$)
  eq(nx2, mx2, 401, 248, $0 = F_(t r = 4)^(F,n) dot x_(i = 1)^F + F_(t r = 3)^(L,n) dot x_(t r = 3,i = 1) + F_(t r = 5)^(V,n) dot y_(t r = 5,i = 1) - F_(t r = 4)^(L,n) dot x_(t r = 4,i = 1) - F_(t r = 4)^(V,n) dot y_(t r = 4,i = 1) + r_(t r = 4,i = 1)^n$)
  eq(nx2, mx2, 456, 249, $0 = F_(t r = 5)^(F,n) dot x_(i = 1)^F + F_(t r = 4)^(L,n) dot x_(t r = 4,i = 1) + F_(t r = 6)^(V,n) dot y_(t r = 6,i = 1) - F_(t r = 5)^(L,n) dot x_(t r = 5,i = 1) - F_(t r = 5)^(V,n) dot y_(t r = 5,i = 1) + r_(t r = 5,i = 1)^n$)
  eq(nx2, mx2, 511, 250, $0 = F_(t r = 6)^(F,n) dot x_(i = 1)^F + F_(t r = 5)^(L,n) dot x_(t r = 5,i = 1) + F_(t r = 7)^(V,n) dot y_(t r = 7,i = 1) - F_(t r = 6)^(L,n) dot x_(t r = 6,i = 1) - F_(t r = 6)^(V,n) dot y_(t r = 6,i = 1) + r_(t r = 6,i = 1)^n$)
  eq(nx2, mx2, 566, 251, $0 = F_(t r = 7)^(F,n) dot x_(i = 1)^F + F_(t r = 6)^(L,n) dot x_(t r = 6,i = 1) + F_(t r = 8)^(V,n) dot y_(t r = 8,i = 1) - F_(t r = 7)^(L,n) dot x_(t r = 7,i = 1) - F_(t r = 7)^(V,n) dot y_(t r = 7,i = 1) + r_(t r = 7,i = 1)^n$)

  // ===================================================================
  // 四、阶段标题
  // ===================================================================
  // 左下：建模阶段
  title-bold-italic(78, 561, [Modeling stage:], size: 10.5pt)
  title-bold(78, 608, [Excerpt of a generic], size: 10.1pt)
  title-bold(78, 655, [equation system], size: 10.6pt)
  // 右上：仿真阶段
  title-bold-italic(894, 41, [Simulation stage:], size: 10.5pt)
  title-bold(894, 88, [Excerpt of an instantiated equation], size: 10.8pt)
})
