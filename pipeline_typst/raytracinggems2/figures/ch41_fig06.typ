// ============================================================
// 图 41-6：变更请求与更新线程的映射（849×322 像素）
// Headers、Payloads（灰）、Change List（prev_i）与 Update Threads；
// 线程用 atomicExch 写入 lastChange 槽，prev_i 由线程填充。
// ============================================================
#set page(width: 849pt, height: 322pt, margin: 0pt)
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
  draw.rect(P(0, 0), P(849, 322), fill: white, stroke: none)
  // Headers
  slots(24, 34, 46.2, 22, 16)
  draw.line(P(763, 34), P(826, 34), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.line(P(763, 56), P(826, 56), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.content(P(730, 22), anchor: "west", text(size: 13pt)[头部])
  draw.content(P(276, 45), anchor: "center", text(size: 11pt)[lastChange])
  // Payloads
  slots(24, 100, 46.2, 22, 16, fill: rgb(245, 245, 245))
  draw.line(P(763, 100), P(826, 100), stroke: (paint: rgb(120, 120, 120), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.line(P(763, 122), P(826, 122), stroke: (paint: rgb(120, 120, 120), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.content(P(706, 90), anchor: "west", text(size: 13pt, fill: rgb(130, 130, 130))[有效载荷])
  // Change List
  slots(24, 160, 46.2, 24, 16)
  draw.content(P(530, 150), anchor: "west", text(size: 14pt)[变更列表])
  // Update Threads
  slots(24, 225, 46.2, 25, 12)
  draw.content(P(472, 258), anchor: "west", text(size: 14pt)[更新线程])
  // prev 标签
  for (cx, lab) in ((139, $"prev"_0$), (278, $"prev"_1$), (324, $"prev"_2$), (487, $"prev"_3$)) {
    draw.content(P(cx, 172), anchor: "center", text(size: 13pt)[#lab])
  }
  // 线程到 prev 的竖直蓝箭头
  for cx in (139, 231, 324, 487) {
    draw.line(P(cx, 225), P(cx, 188), stroke: 1.3pt + blue, mark: (end: "stealth", scale: 0.55, fill: blue))
  }
  // prev 到 lastChange 的蓝箭头
  let top = (276, 58)
  for (cx, cy) in ((160, 158), (255, 158), (350, 158), (460, 158)) {
    draw.line(P(cx, cy), P(top.at(0), top.at(1) + 2), stroke: 1.2pt + blue, mark: (end: "stealth", scale: 0.55, fill: blue))
  }
  draw.content(P(170, 148), anchor: "center", text(size: 11pt)[atomicExch])
  draw.content(P(230, 146), anchor: "center", text(size: 11pt)[atomicExch])
  draw.content(P(330, 146), anchor: "center", text(size: 11pt)[atomicExch])
  draw.content(P(420, 146), anchor: "center", text(size: 11pt)[atomicExch])
  // 底部绿色分隔线
  draw.line(P(16, 305), P(832, 305), stroke: 5pt + rgb(0, 71, 49))
})
