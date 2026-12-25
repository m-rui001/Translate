// ============================================================
// 图 39-3：从连续分布到分层采样的四个阶段（849×258 像素）
// (1) P(x)=∫p(x)； (2) 直方图与分段常数 PDF（30/15/10/15/30%）；
// (3) 反函数 BinarySearch(P, .75)； (4) TraceRay(P, .75) 的网格剖分。
// ============================================================
#set page(width: 849pt, height: 258pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 10pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(150, 150, 150)
#let lgray = rgb(185, 185, 185)
#let green-l = rgb(187, 225, 176)
#let green-d = rgb(116, 184, 0)
#let green-a = rgb(40, 200, 70)
#let black-arrow(x1, y1, x2, y2, thick: 3pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: thick + black, mark: (end: "triangle", scale: 0.85, fill: black))
}
#let s-curve(x0, y0, x1, y1, col: black, th: 2.2pt) = {
  draw.bezier(P(x0, y0), P(x1, y1), P(x0 + (x1 - x0) * 0.62, y0), P(x1 - (x1 - x0) * 0.62, y1), stroke: th + col)
}
#let tick-tri(x, y) = {
  draw.line(..(P(x, y - 3.5), P(x + 9, y), P(x, y + 3.5)), close: true, fill: black, stroke: none)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 258), fill: white, stroke: none)

  // ============ 面板 1：PDF / CDF ============
  black-arrow(57, 168, 57, 48)
  black-arrow(57, 168, 193, 168)
  // CDF S 曲线
  s-curve(61, 160, 177, 76, col: rgb(35, 35, 35), th: 2.2pt)
  // 灰色 PDF 尖峰
  draw.bezier(P(94, 160), P(128, 96), P(112, 160), P(120, 96), stroke: 2.2pt + lgray)
  draw.bezier(P(128, 96), P(152, 160), P(136, 96), P(142, 160), stroke: 2.2pt + lgray)
  draw.content(P(82, 190), anchor: "center", text(size: 14pt)[$P (x) = integral p (x)$])

  // ============ 面板 2：直方图 + 分段常数 PDF ============
  draw.rect(P(272, 68), P(372, 160), fill: rgb(238, 238, 238), stroke: none)
  // 绿色分块（浅绿底、深绿与竖条）
  draw.rect(P(276, 91), P(348, 145), fill: green-l, stroke: none)
  draw.rect(P(276, 109), P(336, 126), fill: green-d, stroke: none)
  draw.rect(P(328, 126), P(337, 160), fill: green-d, stroke: none)
  draw.rect(P(316, 132), P(326, 160), fill: green-l, stroke: none)
  draw.rect(P(338, 106), P(348, 160), fill: green-l, stroke: none)
  // 5 个 20% 虚线刻度与三角形
  for y in (78, 97, 117, 136, 155) {
    draw.line(P(256, y), P(370, y), stroke: (paint: black, thickness: 1.4pt, dash: (4pt, 3pt)))
    draw.content(P(250, y), anchor: "east", text(size: 9pt)[20%])
    tick-tri(254, y)
  }
  // 坐标轴
  black-arrow(271, 160, 271, 40)
  black-arrow(271, 160, 400, 160)
  // 灰色 PDF 尖峰 + 黑色 CDF
  draw.bezier(P(306, 158), P(329, 92), P(320, 158), P(322, 92), stroke: 2.2pt + lgray)
  draw.bezier(P(329, 92), P(350, 158), P(336, 92), P(337, 158), stroke: 2.2pt + lgray)
  s-curve(275, 158, 367, 70, col: rgb(35, 35, 35), th: 2.2pt)
  // 底部 5 个分层标签（旋转 90°）
  let labels = ((297, "30%"), (321, "15%"), (331, "10%"), (343, "15%"), (362, "30%"))
  for (x, lab) in labels {
    draw.line(P(x, 168), P(x, 182), stroke: 1.4pt + black)
    draw.line(..(P(x - 4, 177), P(x, 185), P(x + 4, 177)), close: true, fill: black, stroke: none)
    draw.content(P(x, 188), anchor: "north", rotate(-90deg, reflow: true, text(size: 9pt)[#lab]))
  }

  // ============ 面板 3：反函数 BinarySearch ============
  black-arrow(489, 168, 489, 42)
  black-arrow(489, 168, 612, 168)
  s-curve(497, 168, 590, 76, col: rgb(35, 35, 35), th: 2.2pt)
  // 两枚灰色 PDF 小峰
  draw.bezier(P(504, 165), P(528, 138), P(520, 165), P(520, 138), stroke: 2.2pt + lgray)
  draw.bezier(P(528, 138), P(548, 165), P(536, 138), P(538, 165), stroke: 2.2pt + lgray)
  draw.bezier(P(548, 165), P(570, 142), P(560, 165), P(562, 142), stroke: 2.2pt + lgray)
  draw.bezier(P(570, 142), P(588, 165), P(578, 142), P(580, 165), stroke: 2.2pt + lgray)
  // 水平/垂直虚线
  draw.line(P(489, 92), P(573, 92), stroke: (paint: black, thickness: 2pt, dash: (6pt, 5pt)))
  draw.line(P(573, 92), P(573, 168), stroke: (paint: black, thickness: 2pt, dash: (6pt, 5pt)))
  // 两枚指向 x 轴的黑色小箭头
  draw.line(P(538, 142), P(529, 166), stroke: 2.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(585, 130), P(576, 166), stroke: 2.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(484, 80), anchor: "east", text(size: 12pt)[$P^(-1) (.75)$])
  draw.content(P(545, 190), anchor: "center", text(size: 11pt)[BinarySearch(P, .75)])

  // ============ 面板 4：TraceRay 网格剖分 ============
  draw.rect(P(684, 72), P(792, 168), fill: rgb(190, 232, 182), stroke: 2.4pt + black)
  // 内部剖分线
  draw.line(P(721, 72), P(721, 132), stroke: 1.8pt + black)
  draw.line(P(731, 132), P(731, 168), stroke: 1.8pt + black)
  draw.line(P(752, 98), P(752, 146), stroke: 1.8pt + black)
  draw.line(P(770, 72), P(770, 168), stroke: 1.8pt + black)
  draw.line(P(721, 98), P(790, 98), stroke: 1.8pt + black)
  draw.line(P(684, 112), P(770, 112), stroke: 1.8pt + black)
  draw.line(P(721, 132), P(790, 132), stroke: 1.8pt + black)
  draw.line(P(684, 146), P(790, 146), stroke: 1.8pt + black)
  // 黑色 CDF 与坐标轴
  black-arrow(676, 168, 676, 42)
  black-arrow(676, 168, 812, 168)
  s-curve(688, 167, 783, 79, col: rgb(35, 35, 35), th: 2.2pt)
  // 绿色虚线 + 绿色水平箭头
  draw.line(P(674, 190), P(674, 108), stroke: (paint: green-a, thickness: 3pt, dash: (8pt, 5pt)))
  draw.line(P(674, 108), P(744, 108), stroke: 3pt + green-a, mark: (end: "stealth", scale: 0.8, fill: green-a))
  draw.content(P(721, 190), anchor: "center", text(size: 11pt)[TraceRay(P, .75)])

  // 底部绿色分隔线
  draw.line(P(14, 238), P(836, 238), stroke: 5pt + rgb(0, 71, 49))
})
