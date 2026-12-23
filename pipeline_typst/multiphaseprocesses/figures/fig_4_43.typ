// =====================================================================
// 图 4.43 —— 从均相催化到工业应用的技术进展漏斗图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_43.png（964×429 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点，y 向下），由 P(x, y) 换算到
//     画布坐标（单位 cm，y 向上），便于逐点与原图核对；
//   * 绿色漏斗分四段：前三段为逐渐收窄的梯形，第四段在“//”断轴
//     之后缩成一条细带，表示数量趋近于零；
//   * 每段上方有一根竖线，末端圆点落在绿色梯形内部，对应示例数量。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 964 : 429，宽 18 cm
#let u = 18 / 964
#set page(width: 18cm, height: 429 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#221F20") // 原图文字/线条的近黑色
#let c-green = rgb("#89C763") // 漏斗的绿色
#let c-gray = rgb("#555555") // 轴线的深灰
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, fill: c-ink, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 漏斗底边高度与顶点（原图 px）
#let funnel-bottom = 270

// 绘制一段梯形：上边左、上边右、以及统一底边
#let funnel(x0, y0, x1, y1) = draw.line(
  P(x0, y0), P(x1, y1), P(x1, funnel-bottom), P(x0, funnel-bottom),
  close: true, fill: c-green, stroke: none,
)

#canvas({
  // 固定画布边界的白色底板
  draw.rect(P(0, 0), P(964, 429), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1) 绿色漏斗（四段）
  // -------------------------------------------------------------------
  // 第一段：均相催化，顶边由左端 (93, 93) 下降至 (316, 151)
  funnel(93, 93, 316, 151)
  // 第二段：催化剂回收，顶边 (325, 153) → (546, 210)
  funnel(325, 153, 546, 210)
  // 第三段：连续操作，顶边 (556, 213) → (756, 266)
  funnel(556, 213, 756, 266)
  // 第四段：断轴之后的细带，高度仅 3 px（y 267~270）
  draw.line(P(799, 267), P(879, 267), P(879, 270), P(799, 270), close: true, fill: c-green, stroke: none)

  // -------------------------------------------------------------------
  // 2) 断轴符号“//”：两条平行斜线，自左下 (781, 287) 斜向右上 (795, 250)
  // -------------------------------------------------------------------
  let slash-stroke = stroke(paint: c-ink, thickness: 1.4pt)
  draw.line(P(781, 287), P(795, 250), stroke: slash-stroke)
  draw.line(P(789, 287), P(803, 250), stroke: slash-stroke)

  // -------------------------------------------------------------------
  // 3) 坐标轴：左侧竖轴（向上箭头）+ 底部横轴（向右箭头）
  // -------------------------------------------------------------------
  let axis-stroke = stroke(paint: c-ink, thickness: 2.2pt)
  // 竖轴：自底 (70, 367) 到顶 (70, 58)，顶端箭头
  draw.line(P(70, 367), P(70, 66), stroke: axis-stroke)
  draw.line(P(61, 77), P(70, 57), P(79, 77), stroke: axis-stroke)
  // 横轴：自左 (94, 367) 到右 (943, 367)，右端箭头
  draw.line(P(94, 367), P(935, 367), stroke: axis-stroke)
  draw.line(P(924, 357), P(944, 367), P(924, 377), stroke: axis-stroke)

  // -------------------------------------------------------------------
  // 4) 四根竖直引线 + 末端圆点（圆点落在对应色带内）
  // -------------------------------------------------------------------
  let stem-stroke = stroke(paint: c-ink, thickness: 2.1pt)
  let stems = (
    (209, 196, "15"),
    (434, 231, "11"),
    (662, 253, "4"),
    (887, 267, "0"),
  )
  for (x, y, label) in stems {
    draw.line(P(x, 58), P(x, y), stroke: stem-stroke)
    draw.circle(P(x, y), radius: 6.2 * u, fill: c-ink, stroke: none)
    // 竖线上方的示例数量（加粗）
    draw.content(P(x, 34), [ #text(weight: "bold", size: 10pt, label) ])
  }

  // -------------------------------------------------------------------
  // 5) 文本标签
  // -------------------------------------------------------------------
  // 各阶段的名称（居中对齐，位于横轴上方）
  draw.content(P(209, 316), align(center, [#text(size: 12pt)[Homogeneous #linebreak() Catalysis in #linebreak() TMS]]))
  draw.content(P(434, 304), align(center, [#text(size: 12pt)[Catalyst #linebreak() Recycling]]))
  draw.content(P(662, 304), align(center, [#text(size: 12pt)[Continuous #linebreak() Operation]]))
  draw.content(P(886, 304), align(center, [#text(size: 12pt)[Industrial #linebreak() Application]]))

  // 横轴标题
  draw.content(P(522, 403), [#text(weight: "bold", size: 14.5pt)[Technological Progress in TMS]])
  // 纵轴标题（逆时针旋转 90°）
  draw.content(P(28, 206), rotate(-90deg, reflow: true)[#text(weight: "bold", size: 14.5pt)[Number of examples]])
})
