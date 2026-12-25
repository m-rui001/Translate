// 图 23.12：MPC 执行中 Z、敌手 A、协议参与方与挑战者 C 之间的通信结构
#set page(width: 14cm, height: 14 * 311 / 688 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 688.0
#let P(x, y) = (x * u, -y * u)
#let box(x1, y1, x2, y2, label: none, fill: white, fs: 13pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: (paint: black, thickness: 1.2pt))
  if label != none {
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs)[$#label$], anchor: "center")
  }
}
// 双向开口箭头（竖直）
#let darrow(x, y1, y2, hl: 8, hw: 4) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x - hw, y1 + hl), P(x, y1), P(x + hw, y1 + hl), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x - hw, y2 - hl), P(x, y2), P(x + hw, y2 - hl), stroke: (paint: black, thickness: 0.9pt))
}
// 大开口箭头（指向左方，用于 C/A 右侧接口）
#let bigleft(tipx, tipy) = {
  draw.line(P(tipx + 19, tipy - 12), P(tipx, tipy), P(tipx + 19, tipy + 12), stroke: (paint: black, thickness: 0.9pt))
}

#canvas({
  draw.rect(P(0, 0), P(688, 311), fill: white, stroke: none)
  box(19, 18, 668, 62, label: $Z$, fs: 14pt)

  // ---- 左半边执行 ----
  darrow(44, 62, 162)
  darrow(112, 62, 162)
  darrow(44, 208, 252)
  darrow(112, 208, 252)
  darrow(182, 135, 252)
  darrow(240, 135, 252)
  // 右侧接口：从 C 缺口到 A 底部
  bigleft(253, 274)
  draw.line(P(272, 274), P(288, 274), P(288, 135), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(282, 143), P(288, 135), P(294, 143), stroke: (paint: black, thickness: 0.9pt))
  box(19, 162, 69, 208, label: $P_1$, fs: 11pt)
  box(88, 162, 137, 208, label: $P_2$, fs: 11pt)
  box(19, 252, 272, 296, label: $cal(C)$, fs: 11pt)
  draw.content(P(44, 260), text(size: 9pt)[1], anchor: "center")
  draw.content(P(112, 260), text(size: 9pt)[2], anchor: "center")
  draw.content(P(182, 260), text(size: 9pt)[3], anchor: "center")
  draw.content(P(240, 260), text(size: 9pt)[4], anchor: "center")

  // ---- 右半边执行 ----
  darrow(345, 62, 162)
  darrow(414, 62, 162)
  darrow(345, 208, 252)
  darrow(414, 208, 252)
  darrow(482, 135, 252)
  darrow(542, 135, 252)
  bigleft(554, 274)
  draw.line(P(573, 274), P(584, 274), P(584, 135), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(578, 143), P(584, 135), P(590, 143), stroke: (paint: black, thickness: 0.9pt))
  // 右上角：Z 经折线接入 A 右侧
  draw.line(P(648, 62), P(648, 115), P(629, 115), stroke: (paint: black, thickness: 0.9pt))
  bigleft(610, 115)
  box(320, 162, 370, 208, label: $P_1$, fs: 11pt)
  box(389, 162, 438, 208, label: $P_2$, fs: 11pt)
  box(320, 252, 573, 296, label: $cal(C)$, fs: 11pt)
  draw.content(P(345, 260), text(size: 9pt)[1], anchor: "center")
  draw.content(P(414, 260), text(size: 9pt)[2], anchor: "center")
  draw.content(P(482, 260), text(size: 9pt)[3], anchor: "center")
  draw.content(P(542, 260), text(size: 9pt)[4], anchor: "center")

  // ---- 中间的灰底敌手 A（覆盖被遮挡的连线） ----
  box(163, 92, 610, 135, label: $cal(A)$, fill: luma(190), fs: 14pt)
})
