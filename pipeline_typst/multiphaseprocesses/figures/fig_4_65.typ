// =====================================================================
// 图 4.65 —— 工厂操作单元设计与控制回路实现流程图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_65.png（1062×914 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点，y 向下），由 P(x, y) 换算到画布；
//   * 整幅图为浅灰圆角底板，其上排列白色圆角矩形（步骤/回路层级）与
//     深灰圆角“标签块”（可选设备、关键影响参数）；
//   * 步骤 4a 与 4b 之间用横贯全图的长虚线分隔；“Objective”与参数
//     之间、以及“If not successful”框用短虚线；
//   * 所有箭头均为细实线 + V 形箭头，位置与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1062 : 914，宽 20 cm
#let u = 20 / 1062
#set page(width: 20cm, height: 914 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#1F1C1D")
#set text(font: ("Arial", "Noto Sans SC"), size: 10.3pt, fill: c-ink, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-bg = rgb("#BBBDC0") // 底板浅灰
#let c-chip = rgb("#939597") // 标签块深灰

// 描边样式
#let edge-stroke = stroke(paint: c-ink, thickness: 1pt, join: "round")
#let dash-long = stroke(paint: c-ink, thickness: 1.2pt, dash: (8pt, 5pt), cap: "round")
#let dash-short = stroke(paint: c-ink, thickness: 1.1pt, dash: (6pt, 4pt), cap: "round")
#let line-stroke = stroke(paint: c-ink, thickness: 1.05pt, cap: "round", join: "round")

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------
// 白色圆角框（步骤/层级容器）
#let wbox(x0, y0, x1, y1, r: 8) = draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: white, stroke: edge-stroke)

// 深灰标签块（设备选项/关键参数）
#let chip(x0, y0, x1, y1, body, fill: c-chip) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 9 * u, fill: fill, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), [#text(size: 10pt, body)])
}

// 带箭头的直线：自 (x0, y0) 指向 (x1, y1)（仅支持水平/竖直方向）
//   head 为箭头边长（px）
#let arrow(x0, y0, x1, y1, head: 8) = {
  // 单位方向向量
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 垂直法向量
  let nx = -uy
  let ny = ux
  // 箭头两翼端点（位于箭头尖端后方 head 处，向两侧展开 head/2）
  let bx = x1 - ux * head
  let by = y1 - uy * head
  // 杆身止于 V 形箭头根部，保持与原图一致的开放箭头
  draw.line(P(x0, y0), P(bx, by), stroke: line-stroke)
  draw.line(
    P(bx + nx * head * 0.5, by + ny * head * 0.5),
    P(x1, y1),
    P(bx - nx * head * 0.5, by - ny * head * 0.5),
    stroke: line-stroke,
  )
}

// 纯线段（无箭头）
#let seg(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: line-stroke)

// 居中文本
#let ctext(x, y, body, size: 10.3pt) = draw.content(P(x, y), [#text(size: size, body)])

#canvas({
  // 白色底板 + 灰色圆角大底板
  draw.rect(P(0, 0), P(1062, 914), fill: white, stroke: none)
  draw.rect(P(13, 13), P(1049, 901), radius: 18 * u, fill: c-bg, stroke: none)

  // ===================================================================
  // 1) 步骤标题与步骤间分隔
  // ===================================================================
  draw.content(P(22, 28), anchor: "west", [#text(size: 10.5pt)[Step 4a: Unit design for plant operation]])
  draw.content(P(22, 370), anchor: "west", [#text(size: 10.5pt)[Step 4b: Implementation of Control Loops / Controllability Analysis]])
  // 全宽长虚线（步骤 4a / 4b 的分界）
  draw.line(P(22, 349.5), P(1048, 349.5), stroke: dash-long)

  // ===================================================================
  // 2) 步骤 4a：三级设计行
  // ===================================================================
  // --- Design Stage 1 ---
  wbox(151, 64, 971, 116)
  draw.content(P(166, 90), anchor: "west", [#text(size: 10.3pt)[Unit type selection]])
  chip(339, 77, 537, 106, [2 phase gravity settler])
  chip(550, 77, 749, 107, [3 phase gravity settler])
  chip(763, 77, 961, 106, [Centrifugal extractor])
  // 左侧阶段标签（两行）
  draw.content(P(84, 80), [#text(size: 10.3pt)[Design Stage]])
  draw.content(P(84, 101), [#text(size: 10.3pt)[1]])

  // --- Design Stage 2 ---
  wbox(151, 157, 971, 208)
  draw.content(P(166, 182), anchor: "west", [#text(size: 10.3pt)[Additional #linebreak() equipment]])
  chip(338, 170, 537, 200, [Knitted wire meshes])
  chip(551, 170, 749, 200, [Multiple heating zones])
  chip(763, 170, 961, 200, [External fields])
  draw.content(P(84, 173), [#text(size: 10.3pt)[Design Stage]])
  draw.content(P(84, 194), [#text(size: 10.3pt)[2]])

  // --- Investigation ---
  wbox(151, 251, 971, 324)
  draw.content(P(166, 288), anchor: "west", [#text(size: 10.3pt)[Feasibility Analysis / Fluid Dynamics]])
  draw.content(P(84, 288), [#text(size: 10.3pt)[Investigation]])
  // 右侧三条带方块符号的问题
  for (i, line) in (
    "Separation dynamics significantly changed?",
    "Phase composition altered?",
    "Accumulation phenomena?",
  ).enumerate() {
    let yy = 270 + i * 22
    draw.rect(P(570, yy - 3.5), P(576, yy + 2.5), fill: c-ink, stroke: none)
    draw.content(P(588, yy), anchor: "west", [#text(size: 10.3pt, line)])
  }

  // 步骤 4a 内部竖向箭头（Stage1 → Stage2 → Investigation）
  arrow(561, 118, 561, 155)
  arrow(561, 210, 561, 249)

  // ===================================================================
  // 3) 步骤 4b：Objective 与关键影响参数
  // ===================================================================
  wbox(151, 393, 971, 538, r: 10)
  ctext(561, 412, [Stable Operation / Separation Efficiency], size: 10.3pt)
  draw.content(P(82, 411), [#text(size: 10.3pt)[Objective]])
  // 框内短虚线分隔
  draw.line(P(158, 430.5), P(964, 430.5), stroke: dash-long)
  // 左侧参数说明
  draw.content(P(87, 468), align(center)[#text(size: 10.3pt)[Key Influence #linebreak() Parameters #linebreak() from Step 3]])
  // 四个关键参数标签块
  chip(227, 452, 373, 521, [Temperature], fill: c-bg)
  chip(399, 452, 545, 521, [Concentration A], fill: c-bg)
  chip(571, 452, 717, 521, [Concentration B], fill: c-bg)
  chip(743, 452, 889, 521, [Residence Time], fill: c-bg)

  // 四条向下的箭头（Objective → 传感器行）
  for x in (301.5, 471.5, 643.5, 814) {
    arrow(x, 540, x, 558)
  }

  // ===================================================================
  // 4) 可测性与传感器、控制元件两行方框
  // ===================================================================
  // 第一行：现成传感器 / 不可用
  wbox(227, 560, 375, 611)
  ctext(301, 576, [Pt100])
  ctext(301, 595, [fast])
  wbox(398, 560, 546, 611)
  ctext(472, 585.5, [! not available])
  wbox(571, 560, 718, 611)
  ctext(644.5, 585.5, [! not available])
  wbox(742, 560, 890, 611)
  ctext(816, 576, [MFC])
  ctext(816, 595, [fast])
  draw.content(P(90, 619), align(center)[#text(size: 10.3pt)[Measurability #linebreak() and Sensors]])

  // 第二行：软测量/状态估计（仅第 2、3 列）
  wbox(398, 637, 546, 688)
  ctext(472, 653, [Soft-Sensor])
  ctext(472, 672, [development])
  wbox(571, 637, 718, 688)
  ctext(644.5, 653, [Apply state])
  ctext(644.5, 672, [estimation])
  // 传感器 → 软测量/状态估计的连接线（无箭头）
  seg(471.5, 613, 471.5, 636)
  seg(643.5, 613, 643.5, 636)

  // 第三行：执行/控制元件
  wbox(227, 714, 375, 765)
  ctext(301, 730, [Heating])
  ctext(301, 749, [element])
  wbox(398, 714, 545, 765)
  ctext(471.5, 739.5, [Feed pump A])
  wbox(570, 714, 718, 765)
  ctext(644, 739.5, [Feed pump B])
  wbox(742, 714, 889, 765)
  ctext(815.5, 739.5, [Recycle])
  draw.content(P(85, 739), [#text(size: 10.3pt)[Control Element]])

  // 传感器/软测量 → 控制元件的竖向箭头
  arrow(301, 613, 301, 712)
  arrow(471.5, 690, 471.5, 712)
  arrow(644, 690, 644, 712)
  arrow(814, 613, 814, 712)

  // 控制元件 → 底部总结框
  for x in (301, 471.5, 644, 814) {
    arrow(x, 767, x, 799)
  }

  // ===================================================================
  // 5) 底部总结框
  // ===================================================================
  wbox(151, 801, 971, 892, r: 10)
  draw.content(P(216, 825.5), anchor: "west", [#text(size: 10.3pt)[Preliminary control scheme – successful if all loops closed]])
  draw.content(P(216, 847.5), anchor: "west", [#text(size: 10.3pt)[Additional modeling tasks and implementation of APC methods possible]])
  draw.content(P(216, 869.5), anchor: "west", [#text(size: 10.3pt)[Information on additional necessary measurements to be recorded in Step 5]])

  // ===================================================================
  // 6) 右侧反馈回路与“If not successful”虚线框
  // ===================================================================
  // 上部反馈：Investigation 右端 → 右折 → 向上 → 分别指向 Stage 1 与 Stage 2
  seg(971, 288, 1012.5, 288)
  seg(1012.5, 288, 1012.5, 91)
  arrow(1012.5, 91, 973, 91)
  arrow(1012.5, 183, 973, 183)
  // “If not successful” 虚线圆角框（文字竖排，自下而上阅读）
  draw.rect(P(983, 675), P(1034, 803), radius: 14 * u, fill: white, stroke: dash-short)
  draw.content(P(1008.5, 739), rotate(-90deg, reflow: true)[#text(size: 10.3pt)[If not #linebreak() successful]])
  // 底部总结框 → 虚线框（无箭头）
  seg(971, 855, 1012.5, 855)
  seg(1012.5, 855, 1012.5, 803)
  // 虚线框顶端 → 向上指向步骤 4b 分界线（箭头朝上）
  arrow(1012.5, 675, 1012.5, 352)
})
