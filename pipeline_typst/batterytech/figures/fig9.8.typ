// =====================================================================
// 图 9.8 —— 通用直接回收工艺流程图（CeTZ 手工重绘）
// 原图：figures/fig9.8.png（1200×1161 px）
// 主流程（蓝色圆角框）：穿孔 → 超临界 CO2 萃取 → 破碎 → 密度分离 →
// 泡沫浮选 → 补锂；右侧为电解液回收、固废、废水等支路。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 1161
#let u = 11.89 / W
#set page(width: 11.89cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-blue = rgb("#5795c8")
#let c-lblue = rgb("#bfd8ec")
#let c-green = rgb("#2eb536")
#let c-grey = rgb("#767171")

// 圆角流程框 + 居中文字
#let box(x0, y0, x1, y1, fill, body) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 42 * u, fill: fill, stroke: 0.8pt + rgb("#3d6f9e"))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(weight: "bold", size: 7pt, body), anchor: "center")
}

// 箭头：color 指定颜色，粗 1.4pt
#let arr(x0, y0, x1, y1, color: black) = draw.line(P(x0, y0), P(x1, y1), stroke: 1.4pt + color, mark: (end: (symbol: ">", fill: color, scale: 1.15)))

// 折线（无箭头）
#let poly(..pts, color: black) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + color)

// 外侧标签
#let tag(x, y, body, color: black, anchor: "west") = draw.content(P(x, y), text(size: 7pt, fill: color, body), anchor: anchor)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 主流程框
  box(327, 4, 562, 95, c-blue, [穿孔])
  box(327, 193, 562, 335, c-blue, [超临界 \ CO₂ 萃取])
  box(704, 198, 950, 330, c-blue, [闪蒸])
  box(327, 427, 562, 520, c-blue, [破碎])
  box(327, 605, 562, 755, c-blue, [密度 \ 分离])
  box(325, 848, 560, 950, c-blue, [泡沫浮选])
  box(710, 940, 950, 1065, c-lblue, [废水 \ 处理])
  box(327, 1070, 562, 1157, c-blue, [补锂])

  // 入口与主竖线
  draw.content(P(143, 54), text(size: 7pt, align(center)[废旧 \ 电池]), anchor: "center")
  arr(226, 50, 327, 50)
  arr(445, 95, 445, 193)
  arr(445, 335, 445, 427)
  arr(445, 520, 445, 605)
  arr(445, 755, 445, 848)
  arr(443, 950, 443, 1070)

  // 超临界萃取 → 闪蒸 → 电解液
  arr(562, 258, 704, 258)
  arr(950, 258, 1038, 258, color: c-green)
  tag(1070, 258, [电解液], color: c-green)

  // 密度分离 → 钢/铝/铜/塑料
  arr(562, 680, 695, 680, color: c-green)
  tag(715, 680, [钢、铝、铜、塑料], color: c-green)

  // 密度分离 → 固废（左）
  arr(327, 672, 175, 672)
  tag(145, 672, [固体废物], color: c-grey, anchor: "east")

  // 破碎与泡沫浮选 → 固废（左上的两条折线）
  poly((327, 465), (78, 465), (78, 635))
  arr(78, 635, 78, 660)
  poly((325, 895), (78, 895), (78, 700))
  arr(78, 700, 78, 688)

  // 泡沫浮选 → 负极材料
  arr(560, 885, 688, 885, color: c-green)
  tag(715, 885, [负极材料], color: c-green)

  // 补锂前的废水支路
  arr(443, 992, 710, 992)
  arr(950, 997, 1048, 997, color: c-grey)
  tag(1068, 997, [废水], color: c-grey)

  // 补锂 → 再生正极材料
  arr(562, 1114, 700, 1114, color: c-green)
  tag(715, 1114, [再生正极材料], color: c-green)
})
