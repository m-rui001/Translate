// =====================================================================
// 图 9.6 —— 火法冶金回收工艺流程图（CeTZ 手工重绘）
// 原图：figures/fig9.6.png（1382×1323 px）
// 主流程（蓝色圆角框）：熔炼 → 浸出 → 沉淀 → 溶剂萃取 → 沉淀；
// 上方为烟气处理，右侧为锂回收、废水处理，绿色箭头为产品流。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 1323
#let u = 12.01 / W
#set page(width: 12.01cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-blue = rgb("#5795c8")
#let c-lblue = rgb("#bfd8ec")
#let c-green = rgb("#2eb536")
#let c-orange = rgb("#e69138")
#let c-grey = rgb("#767171")

// 圆角流程框 + 居中文字
#let box(x0, y0, x1, y1, fill, body) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 42 * u, fill: fill, stroke: 0.8pt + rgb("#3d6f9e"))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(weight: "bold", size: 7pt, body), anchor: "center")
}

// 带箭头直线
#let arr(x0, y0, x1, y1, color: black) = draw.line(P(x0, y0), P(x1, y1), stroke: 1.4pt + color, mark: (end: (symbol: ">", fill: color, scale: 1.15)))
// 无箭头折线
#let poly(..pts, color: black) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + color)
// 标签
#let tag(x, y, body, color: black, anchor: "west", size: 7pt) = draw.content(P(x, y), text(size: size, fill: color, body), anchor: anchor)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 主流程框
  box(258, 248, 524, 342, c-blue, [冶炼])
  box(258, 455, 524, 562, c-blue, [浸出])
  box(258, 660, 524, 760, c-blue, [沉淀])
  box(258, 875, 524, 1012, c-blue, [溶剂 \ 萃取])
  box(258, 1115, 524, 1232, c-blue, [沉淀])
  // 辅助回收框
  box(772, 8, 1042, 102, c-blue, [气体处理])
  box(820, 880, 1085, 1012, c-lblue, [废水 \ 处理])
  box(1108, 262, 1380, 352, c-lblue, [锂 \ 回收])

  // 入口
  tag(0, 268, [废旧 \ 电池], anchor: "north-west")
  arr(145, 295, 258, 295)

  // 主流程竖向箭头
  arr(392, 342, 392, 455)
  arr(392, 562, 392, 660)
  arr(392, 760, 392, 875)
  arr(392, 1012, 392, 1115)
  tag(430, 390, [锍], color: c-orange)

  // 熔炼烟气 → 烟气处理 → 烟道气/烟尘
  poly((392, 248), (392, 55), (772, 55))
  arr(392, 55, 770, 55)
  tag(430, 148, [气体], color: c-orange)
  arr(1042, 55, 1150, 55)
  tag(1180, 28, [烟气、\ 烟尘], color: c-grey, anchor: "north-west", size: 6.5pt)

  // 熔炼炉渣
  arr(524, 295, 665, 295)
  tag(700, 295, [炉渣], color: c-grey)

  // 锂回收
  arr(940, 295, 1108, 295)

  // 沉淀 1：铁/铜化合物产品
  arr(524, 715, 795, 715, color: c-green)
  tag(835, 712, [铁、铜化合物], color: c-green)

  // 沉淀 2：钴/镍化合物产品
  arr(524, 1170, 795, 1170, color: c-green)
  tag(835, 1165, [钴、镍化合物], color: c-green)

  // 浸出液循环线：右侧下行 → 底部 → 回到第二个沉淀
  poly((524, 508), (670, 508), (670, 1318), (392, 1318))
  arr(392, 1318, 392, 1235)

  // 沉淀 1 → 废水处理（上支路）
  poly((392, 760), (392, 808), (955, 808))
  arr(955, 808, 955, 878)

  // 循环线 → 废水处理（左支路）
  arr(670, 928, 818, 928)

  // 废水外排
  arr(1085, 942, 1210, 942)
  tag(1225, 942, [废水], color: c-grey)
})
