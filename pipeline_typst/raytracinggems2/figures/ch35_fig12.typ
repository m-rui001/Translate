// ============================================================
// 图 35-9 附带图（与图 35-10 同源）：内部光线的不幸情形（849×405 像素，裁自原图下半幅）
// 光线 r 很快击中等值面，但 blobby 链很长，算法无法先验排除 B2；
// 上界 h 靠近 B1 右侧。
// ============================================================
#set page(width: 849pt, height: 405pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#let blue = rgb(209, 231, 248)
#let yellow = rgb(255, 238, 128)
#let green = rgb(206, 226, 160)
#let pale = rgb(255, 252, 236)
#let cs = ((268, 115), (477, 109), (369, 249), (580, 250))

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 412), fill: white, stroke: none)
  // 包围框 N1、N2
  draw.rect(P(161, 9), P(587, 219), fill: rgb(239, 247, 253), stroke: 1.2pt + rgb(180, 212, 240))
  draw.rect(P(262, 145), P(690, 361), fill: rgb(255, 253, 228), stroke: 1.2pt + rgb(248, 235, 160))
  // 外层融合等值面
  draw.line(..blob-poly(blob-outer-pts, dy: 0), close: true, fill: pale, stroke: 1.4pt + black)
  // 绿色融合带
  draw.line(..blob-poly(blob-green-pts, dy: 0), close: true, fill: green, stroke: 1.0pt + black)
  // 四个内球
  for (c, col, lab, dy) in (
    (cs.at(0), blue, $B_1$, 25), (cs.at(1), blue, $B_2$, 25),
    (cs.at(2), yellow, $B_3$, 0), (cs.at(3), yellow, $B_4$, 0),
  ) {
    draw.circle(P(c.at(0), c.at(1)), radius: 60, fill: col, stroke: 1.6pt + black)
    draw.content(P(c.at(0), c.at(1) + dy), anchor: "center", text(size: 16pt, style: "italic")[#lab])
  }
  // 光线 r、起点与上界 h
  draw.line(P(268, 163), P(690, 163), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.circle(P(271, 163), radius: 3.5, fill: black, stroke: none)
  draw.content(P(262, 163), anchor: "east", text(size: 16pt, style: "italic")[$r$])
  draw.circle(P(358, 163), radius: 6, fill: rgb(150, 200, 50), stroke: 1pt + black)
  draw.content(P(350, 146), anchor: "east", text(size: 16pt, style: "italic")[$h$])
  // 包围框标签
  draw.content(P(593, 14), anchor: "west", text(size: 16pt, style: "italic")[$N_1$])
  draw.content(P(228, 338), anchor: "east", text(size: 16pt, style: "italic")[$N_2$])
  // 底部绿色分隔线
  draw.line(P(14, 398), P(836, 398), stroke: 5pt + rgb(0, 71, 49))
})
