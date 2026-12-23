// =====================================================================
// 图 3.1 —— 水的分配系数与分子间相互作用示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_1.png（906×598 px）
//
// 画面元素：
//   * 上方蓝色水分子（水 + O/H 原子 + 四条键线 + 4 个黑点）；
//   * 左侧表面活性剂分子：4 个黄色“尾基”球 + 1 个绿色“头基”球（NH₂）；
//   * 右侧红色“组分 i”分子：H₂N—(红球链)—CH₃；
//   * 下方灰色“正构烷烃”分子：H₃C—(灰球链)—CH₃；
//   * 四组双向虚线箭头标注分配/相互作用系数 k_TW=k_AW、k_HW、k_IW、k_IA。
//
// 绘制约定：像素坐标（左上原点，y 向下）经 P(x, y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 906×598，宽 18 cm
#let u = 18 / 906
#set page(width: 18cm, height: 598 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（逐项取自原图）
// ---------------------------------------------------------------------
#let c-blue   = rgb("#0EAEE5") // 水分子
#let c-yellow = rgb("#FDBD29") // 尾基球
#let c-green  = rgb("#89C763") // 头基球
#let c-red    = rgb("#ED1C24") // 组分 i 的球
#let c-gray   = rgb("#BBBEC1") // 正构烷烃的球
#let c-ink    = rgb("#222222") // 文字、键线、箭头、黑点

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 实心圆（分子中的球）
#let ball(cx, cy, r, col) = draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)

// 黑点（水分子周围的 4 个黑色小球）
#let dot(cx, cy, r: 7.5) = draw.circle(P(cx, cy), radius: r * u, fill: c-ink, stroke: none)

// 化学键折线（黑色，线宽 2pt）
#let bond(pts) = {
  let p = ()
  for (x, y) in pts { p.push(P(x, y)) }
  draw.line(..p, stroke: stroke(paint: c-ink, thickness: 2pt))
}

// 双向虚线箭头：两端各一个开放 V 形箭头
//   p0、p1：两端点（像素坐标）；头长 hl、半宽 hw
#let double-dashed-arrow(p0, p1, hl: 13, hw: 8.5) = {
  let (x0, y0) = p0
  let (x1, y1) = p1
  // 虚线主体（长划线）
  draw.line(
    P(x0, y0),
    P(x1, y1),
    stroke: stroke(paint: c-ink, thickness: 1.7pt, dash: (6.5pt, 4.5pt)),
  )
  // 单位方向向量（原图像素坐标系，y 向下）
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 起点箭头：尖端在 p0，两翼朝 p1 方向后退 hl 并向两侧张开 hw
  draw.line(
    P(x0, y0),
    P(x0 + ux * hl + uy * hw, y0 + uy * hl - ux * hw),
    stroke: stroke(paint: c-ink, thickness: 1.7pt),
  )
  draw.line(
    P(x0, y0),
    P(x0 + ux * hl - uy * hw, y0 + uy * hl + ux * hw),
    stroke: stroke(paint: c-ink, thickness: 1.7pt),
  )
  // 终点箭头
  draw.line(
    P(x1, y1),
    P(x1 - ux * hl + uy * hw, y1 - uy * hl - ux * hw),
    stroke: stroke(paint: c-ink, thickness: 1.7pt),
  )
  draw.line(
    P(x1, y1),
    P(x1 - ux * hl - uy * hw, y1 - uy * hl + ux * hw),
    stroke: stroke(paint: c-ink, thickness: 1.7pt),
  )
}

// 旋转文字（数学标注）
#let rot-label(cx, cy, angle, body) = {
  draw.content(P(cx, cy), rotate(angle, text(size: 15pt, fill: c-ink, body)), anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布为原图范围 (0,0)~(906,598)
  draw.rect(P(0, 0), P(906, 598), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 水分子（蓝色大圆 + 内部 O/H 与键线 + 4 个黑点）
  // -------------------------------------------------------------------
  {
    let cx = 448
    let cy = 114.5
    ball(cx, cy, 60, c-blue)
    // 内部原子符号：O 居中偏上，左右各一个 H
    draw.content(P(452, 88), text(size: 15pt, fill: c-ink)[O], anchor: "center")
    draw.content(P(409, 127), text(size: 15pt, fill: c-ink)[H], anchor: "center")
    draw.content(P(488, 127), text(size: 15pt, fill: c-ink)[H], anchor: "center")
    // 四条短键线（左上、右上、左下、右下，呈“X”式排布在 O 周围）
    bond(((426, 71), (439, 82)))
    bond(((456, 67), (471, 82)))
    bond(((417, 113), (430, 104)))
    bond(((462, 100), (477, 112)))
    // 四个黑点（圆外缘的上下各两个）
    dot(423.5, 58)
    dot(470.5, 58)
    dot(402, 153.5)
    dot(496.5, 153.5)
    // 分子名“水”
    draw.content(P(448, 29), text(size: 12.5pt, fill: c-ink)[水], anchor: "center")
  }

  // -------------------------------------------------------------------
  // 2. 表面活性剂分子：黄色尾基（4 球）+ 绿色头基（1 球）
  // -------------------------------------------------------------------
  // 4 个黄色球：圆心等距 x = 48/121/194/268，y = 330.5，半径 36.5
  for xc in (48, 121, 194, 268) {
    ball(xc, 330.5, 36.5, c-yellow)
  }
  // 绿色头基球：圆心 (351, 322)，半径 46
  ball(351, 322, 46, c-green)
  // 疏水尾链的锯齿键线（画在黄球之上、绿球之下）
  bond(((78, 337), (100, 304), (151, 339), (201, 304), (255, 339), (305, 304), (325, 315)))
  // 球内文字
  draw.content(P(49, 331), text(size: 13pt, weight: "bold", fill: c-ink)[H#sub[3]C], anchor: "center")
  draw.content(P(365, 320), text(size: 13pt, weight: "bold", fill: c-ink)[NH#sub[2]], anchor: "center")
  // 头基上的两个黑点（位于绿色球上下外缘）
  dot(377.5, 283.5)
  dot(343.5, 368.5)
  // 尾基 / 头基标注
  draw.content(P(67, 271), text(size: 11.5pt, fill: c-ink)[尾基], anchor: "center")
  draw.content(P(315, 259), text(size: 11.5pt, fill: c-ink)[头基], anchor: "center")

  // -------------------------------------------------------------------
  // 3. 红色分子“组分 i”：5 个红球 + 锯齿链 + H₂N / CH₃ 端基
  // -------------------------------------------------------------------
  for xc in (533, 614, 692, 773, 852) {
    ball(xc, 322.5, 40, c-red)
  }
  bond(((555, 318), (593, 305), (650, 337), (692, 305), (750, 337), (795, 305), (825, 312)))
  draw.content(P(526, 320), text(size: 13pt, weight: "bold", fill: c-ink)[H#sub[2]N], anchor: "center")
  draw.content(P(857, 320), text(size: 13pt, weight: "bold", fill: c-ink)[CH#sub[3]], anchor: "center")
  // 黑点（第一、第二个红球下方）
  dot(528, 283.5)
  dot(528, 363.5)
  dot(656.5, 369.5)
  // 标注“组分 i”
  draw.content(P(750, 261), text(size: 11.5pt, fill: c-ink)[组分 i], anchor: "center")

  // -------------------------------------------------------------------
  // 4. 灰色正构烷烃：9 个灰球 + 锯齿链 + H₃C / CH₃
  // -------------------------------------------------------------------
  // 各球圆心（x, y）：首尾随链端略作高低错位，中间 7 个基本位于 y≈510
  let gray-circles = (
    (145, 527), (221, 501), (298, 510), (377, 510), (454, 505),
    (532, 510), (608, 510), (687, 505), (763, 497),
  )
  for (cx, cy) in gray-circles {
    ball(cx, cy, 38, c-gray)
  }
  // 锯齿键线（覆盖在灰球之上）
  bond(((182, 527), (220, 491), (270, 524), (320, 492), (370, 522), (425, 493),
        (480, 524), (530, 491), (580, 525), (632, 492), (680, 522), (722, 501), (742, 510)))
  draw.content(P(145, 528), text(size: 13pt, weight: "bold", fill: c-ink)[H#sub[3]C], anchor: "center")
  draw.content(P(768, 498), text(size: 13pt, weight: "bold", fill: c-ink)[CH#sub[3]], anchor: "center")
  // 分子名
  draw.content(P(444, 577), text(size: 10pt, fill: c-ink)[正构烷烃], anchor: "center")

  // -------------------------------------------------------------------
  // 5. 四组分配/相互作用系数虚线箭头与标注
  // -------------------------------------------------------------------
  // k_TW = k_AW：水 ↔ 尾基（长虚线，斜向左下）
  double-dashed-arrow((170, 258), (369, 158))
  rot-label(263, 191, -27deg, [k#sub[TW] = k#sub[AW]])
  // k_HW：水 ↔ 头基（短虚线，斜向左下）
  double-dashed-arrow((359, 257), (420, 190), hl: 11, hw: 7)
  rot-label(421, 226, -43deg, [k#sub[HW]])
  // k_IW：水 ↔ 组分 i（斜向右下）
  double-dashed-arrow((516, 160), (656, 261))
  rot-label(592, 185, 33deg, [k#sub[IW]])
  // k_IA：组分 i ↔ 正构烷烃（斜向右上）
  double-dashed-arrow((516, 443), (681, 362))
  rot-label(566, 392, -26deg, [k#sub[IA]])
})
