// 图 22.5：访问控制/门限策略布尔电路（AND、OR、2-of-3 门与五个输入变量）
#set page(width: 12cm, height: 12 * 325 / 596 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.0
#let u = W / 596.0
#let P(x, y) = (x * u, -y * u)
#let blue = rgb(60, 110, 180)
#let arr(x1, y1, x2, y2, dashed: false) = draw.line(
  P(x1, y1), P(x2, y2),
  stroke: (paint: blue, thickness: 1.3pt, dash: if dashed { "dashed" } else { none }),
  mark: (end: "stealth", fill: blue, scale: 0.8),
)
// 圆形输入结点 x_i
#let var(cx, cy, idx) = {
  draw.circle(P(cx, cy), radius: 15.5 * u, fill: white, stroke: (paint: blue, thickness: 1.5pt))
  draw.content(P(cx, cy), text(size: 12pt, fill: black)[$x_#idx$], anchor: "center")
}
// 圆角门方框
#let gate(x1, y1, x2, y2, label) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1.4pt), radius: 0.1)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(font: "Arial", size: 10pt, weight: "bold", label), anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(596, 325), fill: white, stroke: none)
  // 标签（右对齐）
  draw.content(P(105, 32.5), text(size: 8pt)[首席执行官], anchor: "east")
  draw.content(P(95, 110.5), text(size: 8pt)[首席财务官], anchor: "east")
  draw.content(P(105, 190.5), text(size: 8pt)[会计 #1], anchor: "east")
  draw.content(P(105, 243.5), text(size: 8pt)[会计 #2], anchor: "east")
  draw.content(P(105, 299.5), text(size: 8pt)[律师], anchor: "east")
  // 六个输入圆圈（x2 出现两次）
  var(156, 32, 1)
  var(156, 84.5, 2)
  var(156, 137.5, 2)
  var(156, 190.5, 3)
  var(156, 243, 4)
  var(156, 295.5, 5)
  // 门
  gate(209, 42, 270, 72, [AND])
  gate(291, 109, 351, 140, [OR])
  gate(209, 177, 270, 207, [2-of-3])
  gate(361.5, 165, 423, 196, [AND])
  // 连线与箭头
  arr(171.5, 36, 207, 57)
  arr(171.5, 89, 207, 58)
  arr(171.5, 142, 207, 182)
  arr(171.5, 190.5, 207, 190.5)
  arr(171.5, 243, 207, 198)
  arr(170, 291, 359.5, 190)
  arr(270, 57, 303, 108)
  arr(270, 192, 304, 141)
  arr(351, 125, 372, 164)
  arr(423, 181, 464, 181)
  // CFO 的虚线连接（两个 x2 共享 CFO）
  arr(120, 103, 143, 92, dashed: true)
  arr(120, 117, 143, 128, dashed: true)
  // 输出公式
  draw.content(P(472, 182), text(size: 13pt)[$phi (x_1, dots.h, x_5)$], anchor: "west")
})
