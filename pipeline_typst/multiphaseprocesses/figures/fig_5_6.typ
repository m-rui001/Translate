// =====================================================================
// 图 5.6 —— 基于平台的模型驱动过程系统工程方法示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_6.png（1040×420 px）
//
// 画面元素：
//   * 7 个圆角框：高级平台独立模型、低位平台独立模型、译者/代码发电机、
//     平台专用模型（自动生成课程代码）、元模型/语言指定器（粗边框）、
//     抽象模型、目标平台（虚线框，手动实施课程代码）；
//   * 实线箭头：模型转换、代码生成、抽象模型 → 高级平台模型；
//   * 虚线箭头：等效实施（双向，连接平台专用模型与目标平台）、
//     传统路径 Conventional Path（抽象模型 → 目标平台）。
//
// 坐标约定：沿用原图像素值（左上角原点，y 向下），经 P(x, y) 换算为 cm 画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：1040 : 420，宽 18 cm
#let u = 18 / 1040
#set page(width: 18cm, height: 420 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 颜色与线型（原图为纯黑白线稿）
#let c-ink = rgb("#231F20")
#let box-stroke = stroke(paint: c-ink, thickness: 1.1pt)
#let thick-stroke = stroke(paint: c-ink, thickness: 1.8pt)
#let dash-stroke = stroke(paint: c-ink, thickness: 1.1pt, dash: (7pt, 3.6pt))

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 圆角矩形框（像素坐标）
#let rounded-box(x0, y0, x1, y1, r: 10, stroke: box-stroke) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: stroke, radius: r * u)
}

// 实心箭头（自 a 指向 b，像素坐标）；hl 箭头长度、hw 半宽（像素）
#let arrow(a, b, lw: 1.1pt, hl: 12, hw: 9) = {
  let (ax, ay) = (a.at(0), a.at(1))
  let (bx, by) = (b.at(0), b.at(1))
  let dx = bx - ax
  let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / d, dy / d)
  let (px, py) = (-uy, ux)
  // 杆（直达箭头尖）
  draw.line(P(a.at(0), a.at(1)), P(bx, by), stroke: stroke(paint: c-ink, thickness: lw))
  // 开口 V 形箭头（原图为两笔折线，非实心三角）
  draw.line(
    P(bx - ux * hl + px * hw, by - uy * hl + py * hw),
    P(bx, by),
    P(bx - ux * hl - px * hw, by - uy * hl - py * hw),
    stroke: stroke(paint: c-ink, thickness: lw, join: "round", cap: "round"),
  )
}

// 文字标注：左上角对齐于原图像素点 (x, y)
#let lbl(x, y, body, size: 10pt) = draw.content(P(x, y), text(size: size, fill: c-ink, body), anchor: "north-west")

// 虚线段（手工绘制，保证与原图长短一致）：自 (x0,y) 到 (x1,y) 的水平虚线
#let dashed-h(x0, x1, y, on: 16, off: 9, lw: 1.1pt) = {
  let pos = x0
  while pos < x1 {
    let e = calc.min(x1, pos + on)
    draw.line(P(pos, y), P(e, y), stroke: stroke(paint: c-ink, thickness: lw))
    pos += on + off
  }
}
// 自 (x,y0) 到 (x,y1) 的竖直虚线
#let dashed-v(x, y0, y1, on: 16, off: 9, lw: 1.1pt) = {
  let pos = y0
  while pos < y1 {
    let e = calc.min(y1, pos + on)
    draw.line(P(x, pos), P(x, e), stroke: stroke(paint: c-ink, thickness: lw))
    pos += on + off
  }
}

// ---------------------------------------------------------------------
// 框内文字与框体
// ---------------------------------------------------------------------
#let draw-boxes() = {
  // 1. 高级平台独立模型（左上）
  rounded-box(12, 13, 231, 152)
  // 2. 低位平台独立模型（中上）
  rounded-box(278, 13, 497, 152)
  // 3. 译者/代码发电机（中）
  rounded-box(544, 48, 730, 116)
  // 4. 平台专用模型（右上）
  rounded-box(779, 25, 1026, 144)
  // 5. 元模型/语言指定器（中，粗边框）
  rounded-box(278, 178, 497, 272, stroke: thick-stroke)
  // 6. 抽象模型（左下）
  rounded-box(12, 276, 231, 394)
  // 7. 目标平台（右下，虚线框）
  rounded-box(787, 272, 1035, 407, r: 12, stroke: dash-stroke)
}

#let draw-texts() = {
  // 框 1：高级平台独立模型
  lbl(33, 28, "高级平台")
  lbl(33, 50, "独立模型")
  lbl(116, 72, "–", size: 11pt)
  lbl(27, 99, "文档级别")
  lbl(92, 124, "模型")
  // 框 2：低位平台独立模型
  lbl(302, 27, "低位平台")
  lbl(299, 50, "独立模型")
  lbl(382, 72, "–", size: 11pt)
  lbl(291, 99, "实施级别")
  lbl(358, 124, "模型")
  // 框 3：译者/代码发电机
  lbl(559, 63, "译者/代码")
  lbl(591, 88, "发电机")
  // 框 4：平台专用模型
  lbl(793, 40, "平台专用模型")
  lbl(901, 68, "–", size: 11pt)
  lbl(791, 85, "Automatically Generated")
  lbl(838, 112, "课程代码")
  // 框 5：元模型/语言指定器
  lbl(336, 192, "元模型")
  lbl(382, 221, "–", size: 11pt)
  lbl(290, 242, "语言指定器")
  // 框 6：抽象模型
  lbl(53, 291, "抽象模型")
  lbl(116, 319, "–", size: 11pt)
  lbl(36, 339, "目标、假设、")
  lbl(56, 363, "方程等。")
  // 框 7：目标平台
  draw.content(P(903, 291), text(size: 7.6pt, fill: c-ink, "目标平台[Target Platform]"), anchor: "north")
  lbl(842, 308, "具体型号")
  lbl(905, 336, "–", size: 11pt)
  lbl(807, 356, "手动实施")
  lbl(847, 380, "课程代码")
  // 虚线旁的标注
  lbl(783, 204, "等效实施")
  draw.content(P(520, 337), text(size: 10.5pt, fill: c-ink, "Conventional Path"), anchor: "center")
}

// ---------------------------------------------------------------------
// 连接线
// ---------------------------------------------------------------------
#let draw-links() = {
  // 三条水平模型转换/代码生成箭头（y = 83）
  arrow((231, 83), (278, 83))
  arrow((497, 83), (544, 83))
  arrow((730, 83), (779, 83))
  // 抽象模型 → 高级平台独立模型（竖直向上）
  arrow((120.5, 276), (120.5, 152))
  // 元模型/语言指定器 → 译者/代码发电机（折线：右行再上行）
  draw.line(P(497, 223.5), P(637.5, 223.5), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  arrow((637.5, 223.5), (637.5, 116))

  // 等效实施：平台专用模型 ↔ 目标平台（竖直双向虚线箭头）
  dashed-v(899, 155, 252)
  // 上端箭头（向上去 box4，开口 V 形）
  draw.line(P(889, 157), P(899, 144), P(909, 157), stroke: stroke(paint: c-ink, thickness: 1.1pt, join: "round", cap: "round"))
  // 下端箭头（向下去 box7，开口 V 形）
  draw.line(P(889, 259), P(899, 272), P(909, 259), stroke: stroke(paint: c-ink, thickness: 1.1pt, join: "round", cap: "round"))

  // 传统路径：抽象模型 → 目标平台（水平虚线，文字处断开）
  dashed-h(231, 412, 337)
  dashed-h(625, 783, 337)
  arrow((783, 337), (792, 337), hl: 14, hw: 9)
}

// ---------------------------------------------------------------------
// 绘制入口
// ---------------------------------------------------------------------
#canvas({
  // 白色底：固定画布边界为整页
  draw.rect((0cm, 0cm), (18cm, -420 * u * 1cm), fill: white, stroke: none)

  draw-boxes()
  draw-links()
  draw-texts()
})
