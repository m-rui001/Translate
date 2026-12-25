// =====================================================================
// 图 11.x —— 循环之后的流敏感指向图（原图 ch11_points_graph.png，933×330 px）
// 左簇：p、x 指向 alloc-3 / alloc-1；alloc-3 自环并指向 alloc-1；alloc-1 自环。
// 右簇：q、y 指向 alloc-4 / alloc-2；alloc-4 自环并指向 alloc-2；alloc-2 自环。
// 分配单元用两端半圆的圆角矩形表示。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let PW = 933
#let PH = 330
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 变量方框（斜体数学字母）
#let vbox(x0, y0, x1, y1, name) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.4pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 15pt)[$#name$], anchor: "center")
}

// 分配单元：圆角矩形（radius=高度一半）
#let alloc(x0, y0, x1, y1, name) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: ((y1 - y0) / 2) * u * 1cm,
    fill: white, stroke: 1.4pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(font: ("Consolas", "DejaVu Sans Mono"), size: 11.5pt, name), anchor: "center")
}

// 带箭头的连线
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.2pt,
  mark: (end: "stealth", fill: black, scale: 1.6))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 变量方框 ----
  vbox(55, 15, 125, 51, "p")
  vbox(55, 134, 125, 170, "x")
  vbox(535, 15, 605, 51, "q")
  vbox(535, 134, 605, 170, "y")

  // ---- 分配单元（圆角矩形）----
  alloc(216, 52, 383, 93, [alloc-3])
  alloc(218, 215, 382, 256, [alloc-1])
  alloc(700, 52, 864, 93, [alloc-4])
  alloc(706, 216, 866, 257, [alloc-2])

  // ---- 左簇普通边 ----
  arr((125, 33), (216, 63))       // p → alloc-3
  arr((125, 151), (216, 82))      // x → alloc-3
  arr((125, 160), (218, 228))     // x → alloc-1
  arr((300, 93), (300, 215))      // alloc-3 → alloc-1

  // ---- 右簇普通边 ----
  arr((605, 33), (700, 63))       // q → alloc-4
  arr((605, 151), (700, 82))      // y → alloc-4
  arr((605, 160), (706, 228))     // y → alloc-2
  arr((784, 93), (784, 216))      // alloc-4 → alloc-2

  // ---- 左簇自环 ----
  // alloc-3：右侧出、下方回入
  draw.line(P(383, 66), P(410, 66), stroke: 1.2pt)
  draw.line(P(410, 66), P(410, 142), stroke: 1.2pt)
  draw.line(P(410, 142), P(345, 142), stroke: 1.2pt)
  draw.line(P(345, 142), P(345, 96), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 1.6))

  // ---- 右簇自环 ----
  // alloc-4
  draw.line(P(864, 66), P(895, 66), stroke: 1.2pt)
  draw.line(P(895, 66), P(895, 142), stroke: 1.2pt)
  draw.line(P(895, 142), P(805, 142), stroke: 1.2pt)
  draw.line(P(805, 142), P(805, 96), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 1.6))
  // alloc-2
  draw.line(P(866, 236), P(895, 236), stroke: 1.2pt)
  draw.line(P(895, 236), P(895, 310), stroke: 1.2pt)
  draw.line(P(895, 310), P(795, 310), stroke: 1.2pt)
  draw.line(P(795, 310), P(795, 260), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 1.6))
})
