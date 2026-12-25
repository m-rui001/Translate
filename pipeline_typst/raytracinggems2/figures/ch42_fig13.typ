// ============================================================
// 图 42-13：线性 B 样条基函数与采样点 λ_n^ξ（849×322 像素）
// 黑色实线为 B_n，灰色虚线为相邻 B_{n-1}/B_{n+1}；
// 红色箭头 ξ 与蓝色箭头 λ_n^ξ 标出采样位置。
// ============================================================
#set page(width: 849pt, height: 322pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(170, 170, 170)
#let blue = rgb(40, 100, 170)
#let red = rgb(200, 30, 40)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 322), fill: white, stroke: none)
  // 基线
  draw.line(P(20, 177), P(830, 177), stroke: 0.8pt + rgb(150, 150, 150))
  // 两侧灰色虚线帽子 B_{n-1} 与 B_{n+1}
  draw.line(..(P(10, 177), P(123, 63), P(216, 177)), stroke: (paint: gray, thickness: 1.2pt, dash: (7pt, 4pt)))
  draw.line(..(P(640, 177), P(732, 63), P(845, 177)), stroke: (paint: gray, thickness: 1.2pt, dash: (7pt, 4pt)))
  // 灰色竖线
  draw.line(P(123, 54), P(123, 177), stroke: 1.6pt + gray)
  draw.line(P(732, 54), P(732, 177), stroke: 1.6pt + gray)
  // 中央黑色 B_n 帽子
  draw.line(..(P(216, 177), P(325, 52), P(433, 177)), stroke: 1.8pt + black)
  // 黑色竖线
  draw.line(P(325, 52), P(325, 220), stroke: 1.8pt + black)
  draw.line(P(528, 52), P(528, 220), stroke: 1.8pt + black)
  // 虚线竖段
  draw.line(P(325, 220), P(325, 232), stroke: (paint: black, thickness: 1.6pt, dash: (5pt, 4pt)))
  draw.line(P(528, 220), P(528, 232), stroke: (paint: black, thickness: 1.6pt, dash: (5pt, 4pt)))
  // 基函数名
  draw.content(P(150, 30), anchor: "center", text(fill: gray, size: 14pt)[$B_(n-1)$])
  draw.content(P(338, 34), anchor: "center", text(size: 14pt)[$B_n$])
  draw.content(P(700, 30), anchor: "center", text(fill: gray, size: 14pt)[$B_(n+1)$])
  // 0 与 1
  draw.content(P(318, 42), anchor: "east", text(size: 15pt)[1])
  draw.content(P(318, 163), anchor: "east", text(size: 15pt)[0])
  // 红箭头 ξ 与蓝箭头 λ_n^ξ
  draw.line(P(328, 195), P(496, 195), stroke: 1.4pt + red, mark: (end: "stealth", scale: 0.7, fill: red))
  draw.content(P(430, 215), anchor: "center", text(fill: red, size: 15pt)[$xi$])
  draw.line(P(494, 210), P(494, 184), stroke: 1.4pt + blue, mark: (end: "stealth", scale: 0.7, fill: blue))
  // 标签
  draw.content(P(325, 240), anchor: "north", text(size: 14pt)[$lambda_n^-$])
  draw.content(P(494, 240), anchor: "north", text(fill: blue, size: 14pt)[$lambda_n^xi$])
  draw.content(P(530, 240), anchor: "north", text(size: 14pt)[$lambda_n^+$])
  // 底部绿色分隔线
  draw.line(P(16, 296), P(836, 296), stroke: 4pt + rgb(0, 71, 49))
})
