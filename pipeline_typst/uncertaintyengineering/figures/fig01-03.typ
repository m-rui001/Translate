// =====================================================================
// 图 1.3 —— 产品生命周期循环：资源 → 工艺生产 → 产品或系统 → 使用 → 再利用
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-03.png（931×397 px）
// 画面：主干为带箭头形工序框的生命周期链；上方为“工艺品或系统设计”框；
// 黑色圆徽 A/B/C 标出设计、生产、使用阶段；虚线为“决策”界面；
// 上下成对竖直箭头表示信息、能源与材料/物理产品的交换。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 931
#set page(width: 14cm + 0.50 * 1cm, height: 397 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 单向竖直箭头
#let v-arrow(x, yfrom, ytip) = {
  draw.line(P(x, yfrom), P(x, ytip), stroke: 1.0pt + ink)
  let s = if ytip < yfrom { 1 } else { -1 }
  draw.line(P(x, ytip), P(x - 4.5, ytip + 9 * s), P(x + 4.5, ytip + 9 * s), close: true, fill: ink, stroke: none)
}
// 成对上下行箭头
#let pair-v(x, y0, y1) = {
  v-arrow(x - 5, y0, y1)
  v-arrow(x + 5, y1, y0)
}
// 水平向右箭头
#let h-arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1 - 8, y), stroke: 1.0pt + ink)
  draw.line(P(x1, y), P(x1 - 10, y - 4.5), P(x1 - 10, y + 4.5), close: true, fill: ink, stroke: none)
}
// 箭头形工序框
#let chevron-box(x0, xr, xt, y0, y1) = {
  let pts = ((x0, y0), (xr, y0), (xt, (y0 + y1) / 2), (xr, y1), (x0, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.3pt + ink)
}
// 黑色圆徽
#let badge(x, y, letter) = {
  draw.circle(P(x, y), radius: 26 * u, fill: ink, stroke: none)
  draw.content(P(x, y), text(size: 12.5pt, style: "italic", fill: white)[#letter], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(931, 397), fill: white, stroke: none)

  // 顶部设计框
  draw.rect(P(340, 70), P(490, 176), fill: white, stroke: 1.3pt + ink)
  draw.content(P(415, 100), text(size: 10pt)[工艺品或], anchor: "center")
  draw.content(P(415, 132), text(size: 10pt)[系统], anchor: "center")
  draw.content(P(415, 163), text(size: 10pt)[设计], anchor: "center")
  draw.content(P(410, 10), text(size: 10pt)[市场 &], anchor: "center")
  draw.content(P(422, 37), text(size: 10pt)[标准], anchor: "center")

  // 决策虚线
  draw.line(P(0, 202), P(931, 202), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.content(P(695, 190), text(size: 10pt)[决策=f(数据、信息、资金)], anchor: "center")

  // 主链工序
  draw.rect(P(30, 252), P(175, 311), fill: white, stroke: 1.3pt + ink)
  draw.content(P(102, 282), text(size: 10pt)[资源], anchor: "center")
  chevron-box(190, 302, 322, 252, 311)
  draw.content(P(237, 282), text(size: 10pt)[工艺生产], anchor: "center")
  draw.rect(P(346, 252), P(492, 311), fill: white, stroke: 1.3pt + ink)
  draw.content(P(419, 270), text(size: 10pt)[产品 或], anchor: "center")
  draw.content(P(419, 297), text(size: 10pt)[系统], anchor: "center")
  chevron-box(514, 625, 645, 252, 311)
  draw.content(P(558, 282), text(size: 10pt)[使用], anchor: "center")
  chevron-box(656, 790, 810, 252, 311)
  draw.content(P(703, 282), text(size: 10pt)[再利用], anchor: "center")

  // 出口空心箭头
  let arrow-pts = ((810, 268), (846, 268), (846, 257), (870, 282), (846, 307), (846, 296), (810, 296))
  draw.line(..arrow-pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.2pt + ink)

  // 资源左侧输入箭头
  h-arrow(5, 30, 268)
  h-arrow(5, 30, 291)

  // 圆徽
  badge(338, 76, "A")
  badge(194, 241, "B")
  badge(514, 241, "C")

  // 竖直双向箭头
  pair-v(418, 178, 200)
  for x in (94, 254, 418, 572, 712) {
    pair-v(x, 214, 248)
  }
  // 底部交换箭头
  v-arrow(242, 313, 342)
  v-arrow(306, 342, 313)
  draw.content(P(247, 363), text(size: 10pt)[能源], anchor: "center")
  v-arrow(572, 342, 313)
  v-arrow(588, 313, 342)
  v-arrow(716, 342, 313)
  v-arrow(733, 313, 342)

  // 右侧材料/物理产品文字
  draw.content(P(830, 322), text(size: 10pt)[材料、], anchor: "center")
  draw.content(P(827, 350), text(size: 10pt)[物理], anchor: "center")
  draw.content(P(827, 377), text(size: 10pt)[产品], anchor: "center")
})
