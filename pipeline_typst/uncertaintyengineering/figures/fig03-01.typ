// =====================================================================
// 图 3.1 —— 产品生命周期循环：资源 → 工艺生产 → 产品或系统 → 使用 → 再利用
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-01.png（967×391 px）
// 画面：
//   * 主干（y=252..311）：资源（矩形）→ 工艺生产（箭头形）→ 产品或系统（矩形）
//     → 使用（箭头形）→ 再利用（箭头形）→ 空心出口箭头；
//   * 上方：工艺品或系统设计（矩形），经双向箭头与主干相连；
//   * 黑色圆徽 A/B/C 标出设计、工艺生产、使用三个阶段；
//   * 一条贯穿全图的虚线表示“决策=f(数据、信息、资金)”界面，
//     各工序与上方/下方通过成对的竖直双向箭头交换信息与能源/材料。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 967
#set page(width: 14cm + 0.50 * 1cm, height: 391 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 单向竖直箭头：x 位置，从 (x,yfrom) 指向 (x,ytip)
#let v-arrow(x, yfrom, ytip) = {
  draw.line(P(x, yfrom), P(x, ytip), stroke: 1.0pt + c-ink)
  let s = if ytip < yfrom { 1 } else { -1 } // 尖端向上时箭头翼在下
  draw.line(P(x, ytip), P(x - 4.5, ytip + 9 * s), P(x + 4.5, ytip + 9 * s), close: true, fill: c-ink, stroke: none)
}
// 成对的上下行箭头（左向下、右向上）
#let pair-v(x, y0, y1) = {
  v-arrow(x - 5, y0, y1)
  v-arrow(x + 5, y1, y0)
}

// 水平箭头（指向右）：从 x0 到 x1，y 固定
#let h-arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1 - 8, y), stroke: 1.0pt + c-ink)
  draw.line(P(x1, y), P(x1 - 10, y - 4.5), P(x1 - 10, y + 4.5), close: true, fill: c-ink, stroke: none)
}

// 箭头形方框：从 x0 到 xr 为矩形，尖端到 xt，y0..y1
#let chevron-box(x0, xr, xt, y0, y1) = {
  let pts = ((x0, y0), (xr, y0), (xt, (y0 + y1) / 2), (xr, y1), (x0, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.3pt + c-ink)
}

// 黑色圆徽 + 白色斜体字母
#let badge(x, y, letter) = {
  draw.circle(P(x, y), radius: 27 * u, fill: c-ink, stroke: none)
  draw.content(P(x, y), text(size: 13pt, style: "italic", fill: white)[#letter], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(967, 391), fill: white, stroke: none)

  // --- 1. 顶部的“工艺品或系统设计”框及其文字 ---
  draw.rect(P(352, 72), P(503, 176), fill: white, stroke: 1.3pt + c-ink)
  draw.content(P(428, 100), text(size: 10.5pt)[工艺品或], anchor: "center")
  draw.content(P(428, 132), text(size: 10.5pt)[系统], anchor: "center")
  draw.content(P(428, 163), text(size: 10.5pt)[设计], anchor: "center")
  draw.content(P(424, 10), text(size: 10.5pt)[市场 &], anchor: "center")
  draw.content(P(436, 37), text(size: 10.5pt)[标准], anchor: "center")

  // --- 2. 贯穿全图的决策虚线 ---
  draw.line(P(0, 202), P(967, 202), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))
  draw.content(P(720, 190), text(size: 10.5pt)[决策=f(数据、信息、资金)], anchor: "center")

  // --- 3. 主干方框 ---
  // 资源（矩形）
  draw.rect(P(32, 252), P(180, 311), fill: white, stroke: 1.3pt + c-ink)
  draw.content(P(106, 282), text(size: 10.5pt)[资源], anchor: "center")
  // 工艺生产（箭头形）
  chevron-box(196, 312, 332, 252, 311)
  draw.content(P(245, 282), text(size: 10.5pt)[工艺生产], anchor: "center")
  // 产品或系统（矩形，两行）
  draw.rect(P(356, 252), P(507, 311), fill: white, stroke: 1.3pt + c-ink)
  draw.content(P(432, 270), text(size: 10.5pt)[产品 或], anchor: "center")
  draw.content(P(432, 297), text(size: 10.5pt)[系统], anchor: "center")
  // 使用（箭头形）
  chevron-box(530, 645, 665, 252, 311)
  draw.content(P(575, 282), text(size: 10.5pt)[使用], anchor: "center")
  // 再利用（箭头形）
  chevron-box(676, 815, 835, 252, 311)
  draw.content(P(725, 282), text(size: 10.5pt)[再利用], anchor: "center")

  // 出口空心箭头
  let arrow-pts = ((835, 268), (872, 268), (872, 257), (896, 282), (872, 307), (872, 296), (835, 296))
  draw.line(..arrow-pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.2pt + c-ink)

  // 资源左侧的两个输入箭头
  h-arrow(5, 32, 268)
  h-arrow(5, 32, 291)

  // --- 4. 圆徽 A/B/C ---
  badge(351, 76, "A")
  badge(200, 241, "B")
  badge(530, 241, "C")

  // --- 5. 穿越虚线/连接上下的竖直双向箭头 ---
  // 顶部设计框与虚线之间
  pair-v(431, 178, 200)
  // 虚线与主干之间
  pair-v(96, 214, 248)
  pair-v(263, 214, 248)
  pair-v(431, 214, 248)
  pair-v(590, 214, 248)
  pair-v(735, 214, 248)
  // --- 6. 底部交换箭头 ---
  // 工艺生产下方（能源）：左向下、右向上
  v-arrow(250, 313, 342)
  v-arrow(316, 342, 313)
  draw.content(P(255, 363), text(size: 10.5pt)[能源], anchor: "center")
  // 使用下方
  v-arrow(590, 342, 313)
  v-arrow(606, 313, 342)
  // 再利用下方
  v-arrow(740, 342, 313)
  v-arrow(757, 313, 342)

  // --- 7. 右侧材料/物理产品文字 ---
  draw.content(P(855, 322), text(size: 10.5pt)[材料、], anchor: "center")
  draw.content(P(852, 350), text(size: 10.5pt)[物理], anchor: "center")
  draw.content(P(852, 377), text(size: 10.5pt)[产品], anchor: "center")
})
