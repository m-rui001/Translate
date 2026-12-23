// =====================================================================
// 图 6.15 —— 基于不确定参数的双层鲁棒优化/实验设计迭代流程图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_15.png（1061×759 px）
//
// 流程结构（顺时针闭环）：
//   上层结构（优化，考虑不确定参数）
//     → 最优设计参数 → 灵敏度分析
//     → 成本函数对不确定参数的灵敏度 → 修正的最优实验设计
//     → 最优实验条件 → 新实验性能 → 新测量值
//     → 参数估计 → 模型参数与置信区间 → 回到上层结构
//   左侧输入：可行反应 / 筛选实验；右上输出：最优化的 process。
//
// 绘制约定：全部 CeTZ 手工绘制；坐标沿用原图像素，P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 画布：按原图比例 1061 : 759，宽 20 cm ----------
#let u = 20 / 1061
#set page(width: 20cm, height: 759 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------- 调色板与线型 ----------
#let c-ink   = rgb("#221F20")
#let c-white = rgb("#FFFFFF")
#let box-stroke = stroke(paint: c-ink, thickness: 1.5pt, join: "round")
#let thin-stroke = stroke(paint: c-ink, thickness: 1.2pt, cap: "round", join: "round")

// 圆角文本框
#let flow-box(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 10 * u, fill: c-white, stroke: box-stroke)
}

// 居中文字行
#let cline(x, y, body, size: 11.5pt) = {
  draw.content(P(x, y), anchor: "center", text(size: size, fill: c-ink, body))
}

// 左对齐文字行
#let lline(x, y, body, size: 11.5pt) = {
  draw.content(P(x, y), anchor: "west", text(size: size, fill: c-ink, body))
}

// 粗实心箭头：从 (x0, y) 水平指向右方尖端 x1（箭身半宽 5 px，箭头半宽 14 px，头长 25 px）
#let thick-arrow(x0, x1, y) = {
  let hb = 5   // 箭身半宽
  let hl = 14  // 箭头半宽
  let nh = 25  // 箭头长度
  let pts = (
    (x0, y - hb), (x1 - nh, y - hb), (x1 - nh, y - hl), (x1, y),
    (x1 - nh, y + hl), (x1 - nh, y + hb), (x0, y + hb),
  )
  draw.line(..pts.map(((x, yy)) => P(x, yy)), close: true, fill: c-ink, stroke: none)
}

// 细线开口箭头：从 (x0,y0) 到尖端 (x1,y1)
#let thin-arrow(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: thin-stroke)
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 箭头两翼：沿反方向退回 13 px，再向两侧张开 5 px
  for s in (-1, 1) {
    let wx = x1 - 13 * ux + s * 5 * (-uy)
    let wy = y1 - 13 * uy + s * 5 * ux
    draw.line(P(x1, y1), P(wx, wy), stroke: thin-stroke)
  }
}

// =====================================================================
#canvas({
  // 白色底矩形，固定画布边界
  draw.rect((0pt, 0pt), (20cm, -759 * u * 1cm), fill: c-white, stroke: none)

  // ===================================================================
  // 一、五个圆角流程框
  // ===================================================================
  flow-box(497, 82, 692, 196)    // 上层结构（优化）
  flow-box(315, 321, 508, 434)   // 参数估计
  flow-box(677, 321, 871, 434)   // 灵敏度分析
  flow-box(315, 574, 508, 686)   // 新实验性能
  flow-box(677, 573, 871, 686)   // 修正的最优实验设计

  // ===================================================================
  // 二、箭头
  // ===================================================================
  // 两个粗实心箭头：左侧输入、右上输出
  thick-arrow(180, 283, 380)
  thick-arrow(738, 938, 140)

  // 闭环上的细线箭头
  thin-arrow(411, 292, 480, 224)   // 参数估计 → 上层结构（右上）
  thin-arrow(709, 226, 775, 292)   // 上层结构 → 灵敏度分析（右下）
  thin-arrow(478, 537, 412, 471)   // 新实验性能 → 参数估计（左上）
  thin-arrow(775, 465, 709, 536)   // → 修正的最优实验设计（左下）
  thin-arrow(639, 631, 545, 631)   // 修正设计 → 新实验性能（水平向左）

  // ===================================================================
  // 三、文字
  // ===================================================================
  // 顶部说明文字（两行左对齐）
  lline(529, 31, "为所有人提供相同的最佳设计")
  lline(529, 58, "不确定参数的实现")

  // 上层结构框内文字
  cline(594.5, 113, "上层结构")
  cline(594.5, 143, "优化（在以下情况下）", size: 10.5pt)
  cline(594.5, 173, "uncertainties")

  // 右上输出文字
  cline(1013, 126, "最优化的")
  cline(1013, 158, "process", size: 12pt)

  // 左侧输入文字（三行左对齐）
  lline(14, 350, "Feasible reaction,")
  lline(14, 376, "Screening")
  lline(14, 402, "experiments")

  // 参数估计框
  cline(411.5, 366, "参数")
  cline(411.5, 392, "estimation")

  // 灵敏度分析框
  cline(774, 378, "Sensitivity analysis", size: 11pt)

  // 模型参数与置信区间（两行居中）
  cline(352, 184, "Model parameters,")
  cline(352, 209, "confidence intervals")

  // 最优设计参数
  cline(877, 235, "Optimal design parameters")

  // 新测量值
  cline(307, 503, "New measurements")

  // 成本函数灵敏度（三行左对齐）
  lline(799, 475, "Sensitivities of the cost")
  lline(799, 503, "function with respect to")
  lline(799, 531, "the uncertain parameters")

  // 新实验性能框
  cline(411.5, 617, "Performance of new", size: 11pt)
  cline(411.5, 647, "experiments")

  // 修正的最优实验设计框
  cline(774, 595, "Modified optimal", size: 11pt)
  cline(774, 624, "design of", size: 11pt)
  cline(774, 654, "experiments")

  // 最优实验条件（三行居中）
  cline(583, 646, "Optimal", size: 11pt)
  cline(583, 675, "experimental", size: 11pt)
  cline(583, 703, "conditions", size: 11pt)
})
