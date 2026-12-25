// 图 13.30：周期主声源与数字滤波器系统（抗混叠/重建滤波器、ADC/DAC、G(z)）方框图
#set page(width: 14cm, height: 11.38cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 952
#let H = 774
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)

// 低通滤波器曲线符号
#let lp(x0, y0, w, h) = {
  draw.line(P(x0 + 4, y0 + 22), P(x0 + w * 0.45, y0 + 22), stroke: 1.8pt + ink)
  draw.line(P(x0 + w * 0.45, y0 + 22), P(x0 + w * 0.70, y0 + 44), P(x0 + w * 0.80, y0 + 88), stroke: 1.8pt + ink)
}
#let arrow-down(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 2pt + ink)
  draw.line(P(x, y1), P(x - 7, y1 - 14), stroke: 2pt + ink)
  draw.line(P(x, y1), P(x + 7, y1 - 14), stroke: 2pt + ink)
}
#let arrow-up(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 2pt + ink)
  draw.line(P(x, y1), P(x - 7, y1 + 14), stroke: 2pt + ink)
  draw.line(P(x, y1), P(x + 7, y1 + 14), stroke: 2pt + ink)
}
#let arrow-right(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 2pt + ink)
  draw.line(P(x1, y), P(x1 - 14, y - 7), stroke: 2pt + ink)
  draw.line(P(x1, y), P(x1 - 14, y + 7), stroke: 2pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 周期主声源方框
  draw.rect(P(24, 48), P(228, 220), stroke: 2pt + ink)
  draw.content(P(126, 78), anchor: "center", text(size: 11pt, fill: ink)[周期])
  draw.content(P(126, 118), anchor: "center", text(size: 11pt, fill: ink)[主])
  draw.content(P(126, 158), anchor: "center", text(size: 11pt, fill: ink)[声源])

  // 声学传播路径（上方水平线 + 中间缩颈管 + 传声器）
  draw.line(P(228, 100), P(830, 100), stroke: 1.8pt + ink)
  draw.line(P(228, 195), P(590, 195), P(605, 205), P(625, 205), P(640, 195), P(830, 195), stroke: 1.8pt + ink)
  // 传声器符号
  draw.circle(P(760, 160), radius: 10 * u, stroke: 1.8pt + ink)
  draw.line(P(748, 154), P(760, 146), P(772, 154), stroke: 1.8pt + ink)

  // 左支路：x(t) → 抗混叠滤波器 → ADC → x(n)
  arrow-down(126, 220, 305)
  draw.content(P(96, 268), anchor: "center", text(size: 11pt, fill: ink)[x(t)])
  draw.content(P(160, 312), anchor: "west", text(size: 10pt, fill: ink)[抗混叠])
  draw.content(P(230, 340), anchor: "west", text(size: 10pt, fill: ink)[滤波器])
  draw.rect(P(78, 312), P(204, 412), stroke: 2pt + ink)
  lp(86, 322, 108, 82)
  arrow-down(140, 412, 485)
  draw.rect(P(78, 490), P(204, 543), stroke: 2pt + ink)
  draw.content(P(141, 520), anchor: "center", text(size: 11pt, fill: ink)[ADC])
  arrow-down(140, 543, 648)
  draw.line(P(140, 652), P(288, 652), stroke: 2pt + ink)
  draw.line(P(288, 652), P(274, 645), stroke: 2pt + ink)
  draw.line(P(288, 652), P(274, 659), stroke: 2pt + ink)
  draw.content(P(158, 692), anchor: "center", text(size: 11pt, fill: ink)[x(n)])

  // 数字滤波器 G(z)
  draw.rect(P(292, 622), P(426, 680), stroke: 2pt + ink)
  draw.content(P(359, 651), anchor: "center", text(size: 11pt, fill: ink)[$G(z)$])
  draw.content(P(360, 716), anchor: "center", text(size: 11pt, fill: ink)[数字滤波器])
  arrow-right(426, 592, 652)
  draw.content(P(520, 692), anchor: "center", text(size: 11pt, fill: ink)[y(n)])

  // 中支路（上）：y(n) → DAC → 重建滤波器 → y(t)
  arrow-up(594, 652, 548)
  draw.rect(P(548, 490), P(666, 543), stroke: 2pt + ink)
  draw.content(P(607, 520), anchor: "center", text(size: 11pt, fill: ink)[DAC])
  arrow-up(594, 490, 415)
  draw.rect(P(548, 312), P(666, 412), stroke: 2pt + ink)
  lp(556, 322, 108, 82)
  draw.content(P(480, 318), anchor: "west", text(size: 10pt, fill: ink)[重构])
  draw.content(P(505, 346), anchor: "west", text(size: 10pt, fill: ink)[滤波器])
  arrow-up(594, 312, 215)
  draw.content(P(638, 268), anchor: "center", text(size: 11pt, fill: ink)[y(t)])

  // 右支路：传声器 → e(t) → 抗混叠滤波器 → ADC → e(n)
  arrow-down(760, 170, 305)
  draw.content(P(712, 262), anchor: "center", text(size: 11pt, fill: ink)[e(t)])
  draw.content(P(772, 316), anchor: "west", text(size: 10pt, fill: ink)[抗混叠])
  draw.content(P(882, 342), anchor: "west", text(size: 10pt, fill: ink)[滤波器])
  draw.rect(P(710, 312), P(828, 412), stroke: 2pt + ink)
  lp(718, 322, 108, 82)
  arrow-down(760, 412, 485)
  draw.rect(P(710, 490), P(828, 543), stroke: 2pt + ink)
  draw.content(P(769, 520), anchor: "center", text(size: 11pt, fill: ink)[ADC])
  arrow-down(760, 543, 668)
  draw.content(P(760, 712), anchor: "center", text(size: 11pt, fill: ink)[e(n)])
})
