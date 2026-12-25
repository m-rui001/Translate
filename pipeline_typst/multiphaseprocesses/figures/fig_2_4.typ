// =====================================================================
// 图 2.4 —— 二元液体混合物的温度-组成相图：(a) 上临界会溶温度 UCST 以下的
//           两相区与一相区；(b) 相同体系中的两个工作点 WP 1 / WP 2
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_4.png（874×412 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点、y 向下），经 P(x, y) 换算到画布；
//   * 两个面板共用一套绘图函数，仅平移与标注不同；
//   * 灰色拱形区域（II 相 / 两相区）由实测轮廓点插值后闭合填充。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 874 : 412，宽 16 cm
#let u = 16 / 874
#set page(width: 16cm, height: 412 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.37pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色与线型
// ---------------------------------------------------------------------
#let c-ink  = rgb("#1A1A1A") // 文字、坐标框、曲线
#let c-gray = rgb("#BBBFC0") // 两相区灰色填充
#let axis-stroke = stroke(paint: c-ink, thickness: 1pt)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 五角星：中心 (cx, cy)，外接圆半径 r_out，内接圆半径 r_in
#let star(cx, cy, r-out: 12, r-in: 4.6) = {
  let pts = ()
  for i in range(0, 10) {
    let r = if calc.even(i) { r-out } else { r-in }
    let a = (-90 + i * 36) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: c-ink, stroke: none)
}

// 相界拱形曲线（相对于拱心 cx 的右半边轮廓点，单位 px）：
//   (y, 半宽) 从拱顶 y=272 到基线 y=362，左侧取对称点
#let arch-half = (
  (272, 0),
  (275, 37.5),
  (280, 48.5),
  (285, 55.5),
  (290, 61.5),
  (300, 70.5),
  (310, 77.5),
  (320, 83.5),
  (330, 87.5),
  (340, 91.5),
  (350, 95.5),
  (356, 98.5),
  (362, 100.5),
)

// 画两相区（灰色填充 + 黑色轮廓）与相界顶部的临界点（UCST 黑点）
#let dome(cx) = {
  let pts = ()
  // 右半边：自拱顶向下到基线右端
  for (y, hw) in arch-half {
    pts.push((cx + hw, y))
  }
  // 左半边：自基线左端向上回到拱顶（跳过拱顶本身避免重复）
  for (y, hw) in arch-half.rev() {
    if y != 272 {
      pts.push((cx - hw, y))
    }
  }
  let path = pts.map(((x, y)) => P(x, y))
  draw.line(..path, close: true, fill: c-gray, stroke: axis-stroke)
  // 拱顶的黑色实心圆点（UCST 点）
  draw.circle(P(cx, 271), radius: 5.5 * u, fill: c-ink, stroke: none)
}

// 竖直温度轴箭头（x 为箭头所在竖线，自下向上）
#let temp-axis(x) = {
  // 竖线 + 开口箭头
  draw.line(P(x, 133), P(x, 85), stroke: axis-stroke)
  draw.line(P(x, 83), P(x - 11, 101), stroke: axis-stroke)
  draw.line(P(x, 83), P(x + 11, 101), stroke: axis-stroke)
  // 轴名 T（斜体，旋转 -90° 置于箭头下方，不与轴线重叠）
  draw.content(P(x, 154), anchor: "center", text(size: 7.16pt, style: "italic", fill: c-ink)[T], angle: 90deg)
}

// 水平组成轴箭头（y 为箭头所在横线，自左向右）
#let comp-axis(y, dx: 0) = {
  draw.line(P(222 + dx, y), P(270 + dx, y), stroke: axis-stroke)
  draw.line(P(272 + dx, y), P(254 + dx, y - 8), stroke: axis-stroke)
  draw.line(P(272 + dx, y), P(254 + dx, y + 8), stroke: axis-stroke)
}

// 面板编号圆圈（a / b）
#let panel-tag(cx, letter) = {
  draw.circle(P(cx, 30), radius: 18 * u, stroke: axis-stroke, fill: white)
  draw.content(P(cx, 30), anchor: "center", text(size: 7.16pt, style: "italic", weight: "bold", fill: c-ink, letter))
}

// 一个完整面板。`cx` 为拱心横坐标，`dx` 为相对面板 a 的水平平移量
#let panel(cx, dx: 0, tag-x: 30, tag: "a", wp-y: 290, wp-label: "WP 1", wp-x: 246) = {
  // 坐标框
  draw.rect(P(77 + dx, 47), P(415 + dx, 362), stroke: axis-stroke, fill: white)
  // 两相区与 UCST 点
  dome(cx)
  // 面板标签
  panel-tag(tag-x, tag)
  // 温度轴
  temp-axis(44.5 + dx)
  // 组成为 0 / 1 的刻度文字
  draw.content(P(82 + dx, 383), anchor: "center", text(size: 7.16pt, style: "italic", fill: c-ink)[0])
  draw.content(P(411 + dx, 383), anchor: "center", text(size: 7.16pt, fill: c-ink)[1])
  // 组成轴 x_i 与箭头（x 为主体字号，i 为下沉下标）
  draw.content(P(203 + dx, 385), anchor: "east", text(size: 9.71pt, fill: c-ink)[#text(style: "italic")[x]#box(baseline: 6pt, text(size: 6.39pt, style: "italic")[i])])
  comp-axis(384, dx: dx)
  // 相区标注 I（上部一相区）与 II（拱内两相区）
  draw.content(P(cx + 7, 90), anchor: "center", text(size: 7.16pt, fill: c-ink)[I])
  draw.content(P(cx, 346), anchor: "center", text(size: 7.16pt, fill: c-ink)[II])
  // UCST 文字
  draw.content(P(cx + 3, 250), anchor: "center", text(size: 5.37pt, fill: c-ink)[UCST])
  // 工作点文字与五角星
  draw.content(P(wp-x, wp-y), anchor: "center", text(size: 5.37pt, fill: c-ink, wp-label))
  star(cx, wp-y + 26)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整页，固定画布边界
  draw.rect(P(0, 0), P(874, 412), fill: white, stroke: none)

  // --- 面板 a：WP 1 位于两相区内（灰色区域中） ---
  panel(242.5, dx: 0, tag-x: 30, tag: "a", wp-y: 290, wp-label: "WP 1", wp-x: 246)

  // --- 面板 b：WP 2 位于一相区内（UCST 之上） ---
  panel(688.5, dx: 446, tag-x: 479, tag: "b", wp-y: 177, wp-label: "WP 2", wp-x: 691)
})
