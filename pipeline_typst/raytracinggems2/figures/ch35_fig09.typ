// ============================================================
// 图 35-8：从内部击中时，只有栈中所有条目都更远于当前上界才能停止
// （849×413 像素，裁自原图下半幅）
// 光线 r 从 B1 内球内出发，上界 h 位于 B1 右侧边界，虚线圆为已处理 blobby。
// ============================================================
#set page(width: 849pt, height: 413pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#let blue = rgb(209, 231, 248)
#let yellow = rgb(255, 238, 128)
#let green = rgb(206, 226, 160)
#let pale = rgb(255, 252, 236)
#let cs = ((268, 118), (477, 121), (369, 250), (579, 251))

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 413), fill: white, stroke: none)
  // 包围框 N1、N2
  draw.rect(P(160, 11), P(581, 228), fill: rgb(239, 247, 253), stroke: 1.2pt + rgb(180, 212, 240))
  draw.rect(P(262, 148), P(690, 360), fill: rgb(255, 253, 228), stroke: 1.2pt + rgb(248, 235, 160))
  // 外层融合等值面
  draw.line(..blob-poly(blob-outer-pts, dy: 5), close: true, fill: pale, stroke: 1.4pt + black)
  // 绿色融合带
  draw.line(..blob-poly(blob-green-pts, dy: 5), close: true, fill: green, stroke: 1.0pt + black)
  // 四个内球
  for (c, col, lab) in (
    (cs.at(0), blue, $B_1$), (cs.at(1), blue, $B_2$),
    (cs.at(2), yellow, $B_3$), (cs.at(3), yellow, $B_4$),
  ) {
    draw.circle(P(c.at(0), c.at(1)), radius: 60, fill: col, stroke: 1.6pt + black)
    draw.content(P(c.at(0), c.at(1) + 30), anchor: "center", text(size: 16pt, style: "italic")[#lab])
  }
  // 已访问节点的虚线外接圆
  draw.circle(P(477, 121), radius: 101, fill: none, stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.circle(P(369, 250), radius: 101, fill: none, stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.circle(P(579, 251), radius: 101, fill: none, stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  // 光线 r（从 B1 内部出发）、起点与上界 h
  draw.line(P(320, 122), P(635, 122), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.circle(P(321, 122), radius: 3.5, fill: black, stroke: none)
  draw.content(P(312, 122), anchor: "east", text(size: 16pt, style: "italic")[$r$])
  draw.circle(P(361, 122), radius: 6, fill: rgb(150, 200, 50), stroke: 1pt + black)
  draw.content(P(356, 104), anchor: "east", text(size: 16pt, style: "italic")[$h$])
  // 包围框标签
  draw.content(P(588, 15), anchor: "west", text(size: 16pt, style: "italic")[$N_1$])
  draw.content(P(230, 340), anchor: "east", text(size: 16pt, style: "italic")[$N_2$])
  // 底部绿色分隔线
  draw.line(P(14, 399), P(836, 399), stroke: 5pt + rgb(0, 71, 49))
})
