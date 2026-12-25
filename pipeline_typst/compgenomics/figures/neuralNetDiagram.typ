// 简单神经网络示意：左侧单个神经元（输入、权重、求和与激活函数），右侧为多层网络全貌。原图 1358×826。
#set page(width: 14cm, height: 8.517cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 14.0 / 1358
#let P(x, y) = (x * u, -y * u)

#let peach = rgb("#f7c69c")
#let orange = rgb("#e8551a")
#let green = rgb("#3fae3f")

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1358, 826), fill: white, stroke: none)
  // 外层左侧虚线框（局部放大区）
  draw.line(P(130, 34), P(968, 34), P(968, 202), P(652, 202), P(614, 692), P(132, 692), close: true,
    stroke: (paint: black, thickness: 2.0pt, dash: "dashed"))
  // 激活函数标题与公式
  draw.content(P(720, 92), text(size: 8.2pt)[激活函数], anchor: "center")
  draw.content(P(750, 162), text(size: 7.6pt)[f( Σ( x#sub[i] w#sub[i] + b) )], anchor: "center")
  // 输入标签
  draw.content(P(240, 190), text(size: 8.2pt)[Input], anchor: "center")
  // 三个输入节点
  for (i, y) in ((0, 300), (1, 462), (2, 624)) {
    draw.circle(P(242, y), radius: 72 * u, fill: peach, stroke: 2.0pt + black)
    draw.content(P(242, y), text(size: 8.2pt)[X#sub[#(i + 1)]], anchor: "center")
  }
  // 输出神经元（橙）
  draw.circle(P(580, 232), radius: 72 * u, fill: orange, stroke: 2.0pt + black)
  // 三条带箭头的连线与权重标签
  draw.line(P(300, 270), P(520, 232), stroke: 2.2pt + black, mark: (end: "stealth"))
  draw.line(P(306, 430), P(520, 248), stroke: 2.2pt + black, mark: (end: "stealth"))
  draw.line(P(312, 590), P(530, 268), stroke: 2.2pt + black, mark: (end: "stealth"))
  draw.content(P(382, 258), text(size: 7.6pt)[w#sub[1]], anchor: "center")
  draw.content(P(370, 358), text(size: 7.6pt)[w#sub[2]], anchor: "center")
  draw.content(P(424, 470), text(size: 7.6pt)[w#sub[3]], anchor: "center")
  draw.content(P(406, 598), text(size: 7.6pt)[权重], anchor: "center")
  // 灰色大箭头（局部 → 网络全貌）
  draw.line(P(648, 382), P(770, 432), P(770, 400), P(800, 444), P(770, 488), P(770, 458), P(648, 408), close: true,
    fill: rgb("#a0a0a0"), stroke: none)
  // 右侧网络虚线框
  draw.line(P(800, 276), P(1144, 276), P(1144, 690), P(1149, 690), P(1149, 700), P(794, 700), P(794, 690), P(800, 690), close: true,
    stroke: (paint: black, thickness: 2.0pt, dash: "dashed"))
  // 输入层 3 个节点
  draw.content(P(866, 330), text(size: 4.7pt)[Input], anchor: "center")
  for (i, y) in ((0, 420), (1, 512), (2, 604)) {
    draw.circle(P(866, y), radius: 42 * u, fill: peach, stroke: 2.0pt + black)
  }
  // 隐藏层 4 个节点
  draw.content(P(1076, 308), text(size: 4.7pt)[Hidden], anchor: "center")
  draw.line(P(1036, 326), P(1114, 326), stroke: 1.6pt + black, dash: "dashed")
  draw.line(P(1022, 348), P(1022, 448), stroke: 1.6pt + black, dash: "dashed")
  for (i, y) in ((0, 404), (1, 484), (2, 564), (3, 644)) {
    draw.circle(P(1076, y), radius: 42 * u, fill: orange, stroke: 2.0pt + black)
  }
  // 隐藏层与输入层的全连接箭头
  for ey in (404, 484, 564, 644) {
    for iy in (420, 512, 604) {
      draw.line(P(908, iy), P(1034, ey), stroke: 1.4pt + black, mark: (end: "stealth"))
    }
  }
  // 输出层 1 个绿色节点
  draw.content(P(1272, 414), text(size: 5.3pt)[Output], anchor: "center")
  draw.circle(P(1272, 536), radius: 42 * u, fill: green, stroke: 2.0pt + black)
  for ey in (404, 484, 564, 644) {
    draw.line(P(1118, ey), P(1232, 536), stroke: 1.6pt + black, mark: (end: "stealth"))
  }
})
