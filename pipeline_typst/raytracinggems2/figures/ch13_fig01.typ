// ============================================================
// 图 13-1：两条长度为 ℓ 的一维时间轴示意 (a)、(b)
// 原图为 948×116 像素的细长条图，底部为绿色分隔线。
// ============================================================
#set page(width: 948pt, height: 116pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 17pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(948, 116), fill: white, stroke: none)

  // (a) 轴：0 → ℓ
  draw.line(P(44, 24), P(446, 24), stroke: 2pt + black, mark: (end: "stealth", scale: 0.8, fill: black))
  draw.line(P(44, 12), P(44, 36), stroke: 2pt + black)
  draw.content(P(44, 56), anchor: "center", text(size: 17pt)[0])
  draw.content(P(244, 20), anchor: "center", text(size: 17pt, style: "italic")[ℓ])
  draw.content(P(44, 86), anchor: "center", text(size: 17pt)[(a)])

  // (b) 轴：0 → ℓ
  draw.line(P(514, 24), P(904, 24), stroke: 2pt + black, mark: (end: "stealth", scale: 0.8, fill: black))
  draw.line(P(514, 12), P(514, 36), stroke: 2pt + black)
  draw.content(P(514, 56), anchor: "center", text(size: 17pt)[0])
  draw.content(P(704, 20), anchor: "center", text(size: 17pt, style: "italic")[ℓ])
  draw.content(P(514, 86), anchor: "center", text(size: 17pt)[(b)])

  draw.line(P(14, 100), P(934, 100), stroke: 4pt + rgb(0, 71, 49))
})
