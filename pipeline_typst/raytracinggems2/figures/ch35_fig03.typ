// ============================================================
// 图 35-3：四个 blobby B1..B4 的中心点与随时间变化的 B_i(t)（849×459 像素）
// 黄色方块为初始/最终中心，蓝色方块为中间时刻，曲线箭头相连，标签 B_i(t)。
// ============================================================
#set page(width: 849pt, height: 459pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(190, 205, 225)
#let yellow = rgb(245, 225, 130)
#let dt = (paint: rgb(120, 120, 120), thickness: 1.2pt, dash: "dashed")

#let sq(x, y, col) = {
  draw.rect(P(x - 22, y - 22), P(x + 22, y + 22), fill: col, stroke: 1.4pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 459), fill: white, stroke: none)
  // 蓝色中间方块
  sq(410, 200, blue); sq(322, 268, blue); sq(590, 268, blue); sq(468, 212, blue)
  // 黄色端点方块
  sq(300, 290, yellow); sq(430, 180, yellow); sq(412, 270, yellow); sq(640, 180, yellow); sq(150, 360, yellow)
  // 标签
  draw.content(P(468, 250), anchor: "west", text(size: 13pt, style: "italic")[$B(t)$])
  draw.content(P(340, 288), anchor: "west", text(size: 13pt, style: "italic")[$B_1(t)$])
  draw.content(P(625, 288), anchor: "west", text(size: 13pt, style: "italic")[$B_(23)(t)$])
  draw.content(P(610, 184), anchor: "west", text(size: 13pt, style: "italic")[$B_(23)(t)$])
  draw.content(P(430, 140), anchor: "center", text(size: 13pt, style: "italic")[$B_2$])
  draw.content(P(420, 222), anchor: "center", text(size: 13pt, style: "italic")[$B_(23)$])
  draw.content(P(620, 140), anchor: "center", text(size: 13pt, style: "italic")[$B_3$])
  draw.content(P(490, 316), anchor: "center", text(size: 13pt, style: "italic")[$B_4$])
  // 箭头与虚线路径
  draw.line(P(150, 360), P(410, 200), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(150, 360), P(300, 290), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(410, 200), P(430, 180), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(590, 268), P(640, 180), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(150, 360), P(430, 180), stroke: dt)
  draw.line(P(300, 290), P(590, 268), stroke: dt)
  draw.line(P(468, 212), P(640, 180), stroke: dt)
  // 时间标注
  draw.content(P(520, 172), anchor: "center", text(size: 12pt, style: "italic")[$t$])
  draw.line(P(570, 220), P(610, 220), stroke: 1pt + black, mark: (end: "stealth", scale: 0.5, fill: black))

  draw.line(P(14, 440), P(836, 440), stroke: 4pt + rgb(0, 71, 49))
})
