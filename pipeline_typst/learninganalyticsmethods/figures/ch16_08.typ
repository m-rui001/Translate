// 原图：figures/ch16_08.png（936×996px）。networkD3 交互式可视化截图：
// 白色画布、左中部 group 图例（10–19）、右下角的力导向网络（中心白/蓝节点，放射到 19 个浅色社区簇）、
// 右下角缩放按钮；右下留白与左上大留白与原图一致。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 936
#let H = 996
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 996 / 936 * 1cm, margin: 0pt, fill: white)

// 图例颜色（group 10..19，柔和浅色）
#let leg = ("#bca8d8", "#8a5a3a", "#c58a9a", "#d06aa8", "#f08ab8", "#5a5a6a",
  "#8aa0b0", "#b0c040", "#c8c86a", "#20a8b8")
// 社区簇：(中心 x, y, 颜色, 半径px)
#let clusters = (
  (480, 600, "#f0a040", 22), (555, 630, "#40b8c8", 20), (610, 610, "#a87050", 22),
  (675, 665, "#e8e070", 20), (720, 650, "#f0a8c0", 20), (790, 705, "#e070b0", 22),
  (850, 770, "#e8a8c8", 18), (790, 780, "#d8c8e8", 18), (740, 640, "#a8a8b8", 22),
  (655, 730, "#787888", 20), (600, 690, "#c8a8a8", 18), (565, 700, "#e8c8a0", 18),
  (560, 820, "#a8c8e8", 22), (455, 880, "#c8d8f0", 20), (620, 900, "#f0d0a8", 20),
  (655, 900, "#b0a0b0", 18), (690, 930, "#d8d8d8", 20), (720, 920, "#e8d858", 18),
  (720, 960, "#c8c858", 16), (855, 895, "#f0b0b8", 18), (700, 790, "#70c060", 22),
  (660, 760, "#b0b0b0", 18), (630, 770, "#a8a8a8", 16),
)
#let hub = (695, 710)

#context canvas({
  BG(P, W, H)
  // 左上角极小的说明文字（截图残留页面文字）
  draw.content(P(8, 8), text(font: "Arial", size: 5.4pt, fill: rgb("#444444"), align(left)[Network visualization with networkD3#linebreak()Nodes are coloured by community (group).#linebreak()Select a group in the legend to highlight nodes.]), anchor: "north-west", padding: 0pt)
  // 图例：group 10–19
  draw.content(P(318, 556), text(font: "Arial", size: 5.4pt, fill: rgb("#333333"))[group], anchor: "north-west", padding: 0pt)
  for k in range(10) {
    let yy = 576 + k * 15
    draw.rect(P(308, yy + 9), P(330, yy - 2), fill: rgb(leg.at(k)), stroke: none)
    draw.content(P(334, yy + 3), text(font: "Arial", size: 5.2pt, fill: rgb("#333333"))[#(10 + k)], anchor: "west", padding: 0pt)
  }
  // 各社区簇内部的浅灰连线（团簇骨架）与外放射线
  for c in clusters {
    let (x, y, col, r) = c
    for j in range(6) {
      let a = (j * 60 + 20) * 1deg
      let px = x + (r + 8) * calc.cos(a)
      let py = y + (r + 8) * calc.sin(a)
      draw.line(P(x, y), P(px, py), stroke: 0.45pt + rgb("#c8c8c8"))
      draw.circle(P(px, py), radius: 3.6 * u * 1cm, fill: rgb(col).lighten(15%), stroke: none)
    }
    draw.circle(P(x, y), radius: (r * 0.45) * u * 1cm, fill: rgb(col).darken(5%), stroke: none)
    draw.line(P(hub.at(0), hub.at(1)), P(x, y), stroke: 0.45pt + rgb("#d0d0d0"))
  }
  draw.circle(P(hub.at(0), hub.at(1)), radius: 4.5 * u * 1cm, fill: rgb("#2b6fb5"), stroke: 0.5pt + rgb("#ffffff"))
  // 右下角 networkD3 缩放按钮（+ / − 小方框）
  for (bx, by, sym) in ((884, 906, "+"), (884, 932, "−")) {
    draw.rect(P(bx - 9, by + 9), P(bx + 9, by - 9), fill: rgb("#ffffff"), stroke: 0.6pt + rgb("#bbbbbb"), radius: 2 * u * 1cm)
    draw.content(P(bx, by), text(font: "Arial", size: 5.4pt, fill: rgb("#333333"))[#sym], padding: 0pt)
  }
})
