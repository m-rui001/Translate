// ============================================================
// 图 41-7：提交阶段的依赖关系（849×317 像素）
// lastChange 指向 Change List 中的 prev_i；各 prev_i 由 Update
// Threads 填入，prev_i 之间用虚线箭头表示依赖链。
// ============================================================
#set page(width: 849pt, height: 317pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(40, 90, 190)
#let slots(x, y, w, h, n, fill: white, stroke: 1.1pt + rgb(60, 60, 60)) = {
  for j in range(n) {
    draw.rect(P(x + j * w, y), P(x + (j + 1) * w, y + h), fill: fill, stroke: stroke)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 317), fill: white, stroke: none)
  // Headers
  slots(24, 30, 46.2, 22, 16)
  draw.line(P(763, 30), P(826, 30), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.line(P(763, 52), P(826, 52), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.content(P(730, 18), anchor: "west", text(size: 13pt)[头部])
  draw.content(P(276, 41), anchor: "center", text(size: 11pt)[lastChange])
  // Payloads（灰）
  slots(24, 98, 46.2, 24, 16, fill: rgb(245, 245, 245))
  draw.line(P(763, 98), P(826, 98), stroke: (paint: rgb(120, 120, 120), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.line(P(763, 122), P(826, 122), stroke: (paint: rgb(120, 120, 120), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.content(P(706, 88), anchor: "west", text(size: 13pt)[有效载荷])
  // Change List
  slots(24, 160, 46.2, 24, 12)
  draw.content(P(530, 150), anchor: "west", text(size: 14pt)[变更列表])
  // Commit Threads
  slots(24, 225, 46.2, 25, 12)
  draw.content(P(472, 260), anchor: "west", text(size: 14pt)[提交线程])
  // prev 标签
  for (cx, lab) in ((139, $"prev"_0$), (300, $"prev"_1$), (348, $"prev"_2$), (487, $"prev"_3$)) {
    draw.content(P(cx, 172), anchor: "center", text(size: 13pt)[#lab])
  }
  // 依赖虚线箭头（prev 之间）
  draw.line(P(139, 186), P(139, 196), stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.line(P(139, 196), P(231, 196), stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.line(P(231, 196), P(231, 188), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(300, 186), P(300, 204), stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.line(P(300, 204), P(348, 204), stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.line(P(348, 204), P(348, 188), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(348, 200), P(487, 200), stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.line(P(487, 200), P(487, 188), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  // 蓝箭头：prev -> lastChange 与 Payloads，线程 -> prev
  draw.line(P(160, 160), P(276, 55), stroke: 1.3pt + blue, mark: (end: "stealth", scale: 0.55, fill: blue))
  draw.content(P(145, 160), anchor: "east", text(size: 11pt)[commit])
  draw.line(P(276, 56), P(276, 98), stroke: 1.3pt + blue)
  draw.line(P(276, 122), P(276, 225), stroke: 1.3pt + blue, mark: (end: "stealth", scale: 0.55, fill: blue))
  for cx in (182, 276, 370, 464) {
    draw.line(P(cx, 225), P(cx, 188), stroke: 1.3pt + blue, mark: (end: "stealth", scale: 0.55, fill: blue))
  }
  // 底部绿色分隔线
  draw.line(P(16, 298), P(832, 298), stroke: 5pt + rgb(0, 71, 49))
})
