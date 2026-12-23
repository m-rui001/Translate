// =====================================================================
// 图 5.73 —— RTO 与监管控制系统的集成结构（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_73.png（807×632 px）
//
// 画面结构：
//   * 虚线圆角大框 RTO（顶部），内部包含两个灰底模块：
//       - “数据 / 对账”（右上） → “优化 / by 自定义项调整”（左中）
//       - “数据 / 对账” → “稳态 / 标识”（右下，输入“稳态 / 筛选后的数据”）
//   * 框外下方为闭环控制回路：
//       “监管 / 控制系统” → “操纵器” → “TMS 小型工厂” → “传感器” → “监管 / 控制系统”
//       另有“气相色谱法”分析仪与 RTO 相连。
//   * 所有连线均为黑色细线 + 开口 V 形箭头；模块为浅灰圆角矩形（#BBBDC0）。
//
// 绘制约定：
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为画布坐标；
//   * 文字与原图逐字一致（含换行错位排布），全部为 CeTZ 矢量代码。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 807×632，宽 15 cm（保持原图宽高比）
#let u = 15 / 807
#set page(width: 15cm, height: 632 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-gray = rgb("#BBBDC0") // 模块灰底
#let c-ink  = rgb("#222222") // 文字、连线与虚线框

// 普通实线
#let ln = stroke(paint: c-ink, thickness: 0.9pt)
// RTO 虚线外框：约 14 px 实段 / 8 px 空段
#let dash-stroke = stroke(paint: c-ink, thickness: 1pt, dash: (6pt, 3.6pt))

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 灰底圆角矩形（无描边，圆角约 12 px）
#let gray-box(x0, y0, x1, y1, r: 12) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  radius: r * u,
  fill: c-gray,
  stroke: none,
)

// 开口 V 形箭头（与原图一致，不填充）：在 (x1, y1) 处收尖
#let v-arrow(x0, y0, x1, y1, head: 13, gap: 6.5) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len // 单位方向
  let uy = dy / len
  let px = -uy // 单位法向
  let py = ux
  draw.line(P(x0, y0), P(x1, y1), stroke: ln)
  let bx = x1 - ux * head
  let by = y1 - uy * head
  draw.line(P(bx + px * gap, by + py * gap), P(x1, y1), P(bx - px * gap, by - py * gap), stroke: ln)
}

// 文本标签（未指定字号时继承 10pt）
#let label(cx, cy, body, size: 10pt) = draw.content(
  P(cx, cy),
  text(fill: c-ink, size: size, body),
  anchor: "center",
)

// ---------------------------------------------------------------------
// 版式几何常量（原图像素）
// ---------------------------------------------------------------------
// RTO 虚线外框
#let rto-box = (12, 13, 793, 289)
// 灰底模块框：(x0, y0, x1, y1)
#let box-data  = (472, 32, 759, 107)   // 数据 / 对账
#let box-opt   = (52, 118, 338, 230)   // 优化 / by 自定义项调整
#let box-state = (472, 181, 759, 256)  // 稳态 / 标识
#let box-sup   = (52, 318, 338, 393)   // 监管 / 控制系统
#let box-man   = (52, 440, 202, 484)   // 操纵器
#let box-sen   = (233, 440, 338, 484)  // 传感器
#let box-gc    = (472, 440, 740, 484)  // 气相色谱法
#let box-plant = (52, 543, 338, 618)   // TMS 小型工厂

// 关键管线坐标
#let y-data = 64.5   // 数据对账 → 优化 的上部水平段
#let x-data-down = 194 // 数据对账 → 优化 的下行竖线 x
#let x-state-in = 619 // 数据对账 → 稳态标识 的竖线 x
#let x-opt-down = 195 // 优化 → 监管 的竖线 x
#let y-link = 421    // 监管 ↔ 稳态标识 的水平联系线 y
#let x-state-out = 591 // 稳态标识 → 联系线 的竖线 x
#let x-man = 127     // 操纵器 竖线 x
#let x-sen = 285     // 传感器 竖线 x
#let x-gc = 606      // 气相色谱法 竖线 x
#let y-gc = 578      // TMS → 气相色谱法 的底部横线 y

// ---------------------------------------------------------------------
// 画布绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(807, 632), fill: white, stroke: none)

  // ---------------- RTO 虚线圆角外框 ----------------
  draw.rect(
    P(rto-box.at(0), rto-box.at(1)),
    P(rto-box.at(2), rto-box.at(3)),
    radius: 14 * u,
    stroke: dash-stroke,
  )

  // ---------------- 灰底模块 ----------------
  gray-box(..box-data)
  gray-box(..box-opt)
  gray-box(..box-state)
  gray-box(..box-sup)
  gray-box(..box-man)
  gray-box(..box-sen)
  gray-box(..box-gc)
  gray-box(..box-plant)

  // ---------------- 连线与箭头 ----------------
  // 数据对账 → 优化：左行后向下
  draw.line(P(472, y-data), P(x-data-down, y-data), stroke: ln)
  v-arrow(x-data-down, y-data, x-data-down, 113)

  // 稳态标识 → 数据对账（向上，旁注“稳态 筛选后的数据”）
  v-arrow(x-state-in, 172, x-state-in, 112)

  // 优化 → 监管控制系统（向下，旁注“设定点”）
  v-arrow(x-opt-down, 230, x-opt-down, 314)

  // 稳态标识 → 监管控制系统：
  //   左侧竖线向下 → 水平联系线 → 左侧竖线向上，两端均有指向目标的箭头
  v-arrow(x-state-out, y-link, x-state-out, 262) // 向上进入稳态标识底部
  draw.line(P(x-state-out, y-link), P(x-sen, y-link), stroke: ln)
  v-arrow(x-sen, y-link, x-sen, 397) // 向上进入监管控制系统底部

  // 色谱/行数据 → 稳态标识（右侧竖线，向上进入稳态标识底部）
  v-arrow(x-state-in, 432, x-state-in, 260)

  // 监管控制系统 → 操纵器（向下）
  v-arrow(x-man, 393, x-man, 436)

  // 传感器 → 监管控制系统（向上）
  v-arrow(x-sen, 440, x-sen, 397)

  // 操纵器 → TMS 小型工厂（向下）
  v-arrow(x-man, 484, x-man, 539)

  // TMS 小型工厂 → 传感器（向上）
  v-arrow(x-sen, 543, x-sen, 488)

  // TMS 小型工厂 → 气相色谱法：向右沿底部横线，再向上进入色谱仪
  draw.line(P(338, y-gc), P(x-gc, y-gc), stroke: ln)
  v-arrow(x-gc, y-gc, x-gc, 488)

  // ---------------- 文字标签 ----------------
  // 外框标题
  label(71, 63, [RTO])

  // 数据对账模块（两行错位排布，与原图一致）
  label(610, 55, [数据])
  label(569, 82, [对账])

  // 优化模块
  label(158, 147, [优化])
  label(194, 171, [by])
  label(172, 202, [自定义项调整])

  // 稳态标识模块
  label(576, 205, [稳态])
  label(576, 232, [标识])

  // 标注文字
  label(319, 54, [已对账数据])
  label(505, 142, [稳态])
  label(536, 166, [筛选后的数据])
  label(246, 276, text(weight: "bold")[设定点], size: 13pt)

  // 行数据标注（位于竖向联系线左侧）
  label(543, 339, [行])
  label(553, 367, [数据])

  // 监管控制系统模块
  label(165, 343, [监管])
  label(164, 371, [控制系统])

  // 现场层三个模块
  label(96, 467, [操纵器])
  label(276, 465, [传感器])
  label(560, 466, [气相色谱法])

  // TMS 小型工厂模块
  label(194, 568, [TMS])
  label(192, 594, [小型工厂])
})
