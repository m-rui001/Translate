// ============================================================
// 图 35-6：与 B1 相交但未与内球相交时的光线遍历（849×395 像素，裁自原图下半幅）
// 四个 blobby B1–B4（蓝/黄）、绿色融合区、包围框 N1/N2；
// 光线 r 从左侧射入，上界 h 位于 B1 与 B3 之间。
// ============================================================
#set page(width: 849pt, height: 395pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#let blue = rgb(209, 231, 248)
#let yellow = rgb(255, 238, 128)
#let green = rgb(206, 226, 160)
#let pale = rgb(255, 252, 236)
#let cs = ((277, 114), (475, 117), (372, 244), (573, 244))

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 395), fill: white, stroke: none)
  // 包围框 N1（浅蓝）与 N2（浅黄）
  draw.rect(P(176, 14), P(565, 224), fill: rgb(239, 247, 253), stroke: 1.2pt + rgb(180, 212, 240))
  draw.rect(P(278, 140), P(678, 350), fill: rgb(255, 253, 228), stroke: 1.2pt + rgb(248, 235, 160))
  // 外层融合等值面
  draw.line(..blob-poly(blob-outer-pts, dy: 0), close: true, fill: pale, stroke: 1.4pt + black)
  // 绿色融合带
  draw.line(..blob-poly(blob-green-pts, dy: 0), close: true, fill: green, stroke: 1.0pt + black)
  // 四个内球
  for (c, col, lab) in (
    (cs.at(0), blue, $B_1$), (cs.at(1), blue, $B_2$),
    (cs.at(2), yellow, $B_3$), (cs.at(3), yellow, $B_4$),
  ) {
    draw.circle(P(c.at(0), c.at(1)), radius: 60, fill: col, stroke: 1.6pt + black)
    draw.content(P(c.at(0), c.at(1)), anchor: "center", text(size: 16pt, style: "italic")[#lab])
  }
  // 光线 r、起点与上界 h
  draw.line(P(184, 196), P(700, 196), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.circle(P(186, 196), radius: 3, fill: black, stroke: none)
  draw.content(P(180, 193), anchor: "east", text(size: 16pt, style: "italic")[$r$])
  draw.circle(P(301, 196), radius: 6, fill: rgb(150, 200, 50), stroke: 1pt + black)
  draw.content(P(306, 184), anchor: "west", text(size: 16pt, style: "italic")[$h$])
  // 包围框标签
  draw.content(P(572, 18), anchor: "west", text(size: 16pt, style: "italic")[$N_1$])
  draw.content(P(235, 330), anchor: "east", text(size: 16pt, style: "italic")[$N_2$])
  // 底部绿色分隔线
  draw.line(P(14, 382), P(836, 382), stroke: 5pt + rgb(0, 71, 49))
})
