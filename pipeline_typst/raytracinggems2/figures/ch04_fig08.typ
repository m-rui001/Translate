// ============================================================
// 图 4-8：一维插值示意（A 与 P′；A、P、B 与参数 u、v）
// 原图为 849×78 像素的细长条图，底部为绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 78pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 20pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 78), fill: white, stroke: none)

  // 左：A 到 P′ 的虚线，端点带箭头
  draw.content(P(22, 22), anchor: "center", text(size: 20pt, style: "italic")[A])
  draw.line(P(38, 16), P(405, 16), stroke: 2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(74, 16), P(370, 16), stroke: (paint: black, thickness: 1.3pt, dash: "dashed"))
  draw.content(P(408, 18), anchor: "west", text(size: 20pt, style: "italic")[P′])

  // 右：A — P — B，u、v 标注
  draw.content(P(470, 22), anchor: "center", text(size: 20pt, style: "italic")[A])
  draw.line(P(486, 16), P(560, 40), stroke: 1.6pt + black)
  draw.line(P(560, 40), P(790, 16), stroke: 1.6pt + black)
  draw.line(P(486, 40), P(760, 40), stroke: (paint: black, thickness: 1.3pt, dash: "dashed"))
  draw.circle(P(560, 40), radius: 5, fill: white, stroke: 1.6pt + black)
  draw.content(P(582, 30), anchor: "west", text(size: 20pt, style: "italic")[P])
  draw.content(P(515, 22), anchor: "center", text(size: 20pt, style: "italic")[v])
  draw.content(P(672, 22), anchor: "center", text(size: 20pt, style: "italic")[u])
  draw.content(P(800, 22), anchor: "center", text(size: 20pt, style: "italic")[B])
  // P 指向 B 方向的箭头小翼
  draw.line(P(770, 16), P(790, 16), stroke: 1.6pt + black)

  draw.line(P(14, 65), P(836, 65), stroke: 4pt + rgb(0, 71, 49))
})
