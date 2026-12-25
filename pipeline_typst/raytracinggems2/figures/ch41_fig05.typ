// ============================================================
// 图 41-5：原始空间哈希的原子更新（884×443 像素，含顶部正文残句）
// 上方 Headers/Payloads 数组、下方 Update Threads；多个线程用
// atomicAdd 并发写入同一 Data 槽，造成原子压力。
// ============================================================
#set page(width: 884pt, height: 443pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let arrow-blue(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 1.4pt + rgb(40, 90, 190), mark: (end: "stealth", scale: 0.6, fill: rgb(40, 90, 190)))
}

#let slots(x, y, w, h, n, fill: white, stroke: 1.1pt + rgb(60, 60, 60)) = {
  for j in range(n) {
    draw.rect(P(x + j * w, y), P(x + (j + 1) * w, y + h), fill: fill, stroke: stroke)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 443), fill: white, stroke: none)
  // 顶部正文残句
  draw.content(P(18, 32), anchor: "west", text(size: 18pt)[……等人 #text(fill: rgb(40, 90, 190))[[2]] 与 Gautron #text(fill: rgb(40, 90, 190))[[4]]。])
  // Headers 行（13 槽 + 虚线延伸）
  slots(60, 160, 44, 22, 13, stroke: 1pt + rgb(120, 120, 120))
  draw.line(P(632, 160), P(862, 160), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: (5pt, 4pt)))
  draw.line(P(632, 182), P(862, 182), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: (5pt, 4pt)))
  draw.content(P(740, 152), anchor: "west", text(size: 14pt, fill: rgb(130, 130, 130))[头部])
  // Payloads 行
  slots(60, 226, 44, 26, 13)
  draw.line(P(632, 226), P(862, 226), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.line(P(632, 252), P(862, 252), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: (5pt, 4pt)))
  draw.content(P(706, 216), anchor: "west", text(size: 14pt)[有效载荷])
  draw.content(P(308, 239), anchor: "center", text(size: 16pt)[数据])
  // Update Threads 行
  slots(60, 348, 44, 26, 14)
  draw.content(P(545, 386), anchor: "west", text(size: 16pt)[更新线程])
  // 原子加箭头（从线程指向 Data 槽）
  let center = (308, 226)
  for (sx, sy, lx, ly) in ((166, 348, 185, 328), (254, 348, 253, 300), (330, 348, 344, 330), (410, 348, 398, 296), (510, 348, 400, 300)) {
    draw.line(P(sx, sy), P(center.at(0), center.at(1) + 4), stroke: 1.2pt + rgb(40, 90, 190), mark: (end: "stealth", scale: 0.55, fill: rgb(40, 90, 190)))
  }
  draw.content(P(180, 326), anchor: "center", text(size: 12pt)[atomicAdd])
  draw.content(P(254, 300), anchor: "center", text(size: 12pt)[atomicAdd])
  draw.content(P(340, 330), anchor: "center", text(size: 12pt)[atomicAdd])
  draw.content(P(405, 294), anchor: "center", text(size: 12pt)[atomicAdd])
  // 底部绿色分隔线
  draw.line(P(16, 426), P(866, 426), stroke: 5pt + rgb(0, 71, 49))
})
