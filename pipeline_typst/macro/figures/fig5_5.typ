// =====================================================================
// 图 5.5 —— 净储蓄曲线与三个稳态 k_L^*、k_M^*、k_H^*
// 原图：pipeline_typst/macro/figures/fig5_5.png（1334×563 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 563 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 0, 0)
#let green = rgb(0, 140, 40)

// 实心箭头（水平方向）
#let tri(x, y, dx) = {
  let w = 9
  let h = 3.5
  draw.line(P(x - dx * w / 2, y - h), P(x + dx * w / 2, y), P(x - dx * w / 2, y + h), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 563), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(452, 18), P(452, 490), stroke: 0.8pt)
  draw.line(P(452, 490), P(918, 490), stroke: 0.8pt)
  draw.line(P(442, 30), P(452, 18), P(462, 30), close: true, fill: black, stroke: none)
  draw.line(P(906, 485), P(919, 490), P(906, 495), close: true, fill: black, stroke: none)
  draw.content(P(918, 508), text(size: 9pt, style: "italic")[k], anchor: "center")
  draw.content(P(428, 278), rotate(-90deg, reflow: true, text(size: 10pt, style: "italic")[净储蓄]), anchor: "center")

  // 绿色水平线 n + δ
  draw.line(P(452, 325), P(855, 325), stroke: 1pt + green)
  draw.content(P(872, 324), text(size: 9pt)[#text(style: "italic")[n] + #text(style: "italic")[δ]], anchor: "west")

  // 红色净储蓄曲线（双峰之间的 S 形，先降后升再降）
  let pts = ((473, 206), (485, 228), (500, 260), (520, 293), (545, 330), (570, 360), (595, 382), (615, 391), (630, 393), (648, 388), (665, 376), (682, 360), (700, 337), (720, 307), (738, 286), (752, 279), (765, 281), (780, 291), (798, 311), (818, 339), (840, 367), (865, 390), (885, 396), (900, 398))
  draw.hobby(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + red)
  draw.content(P(858, 396), text(size: 9pt)[#text(style: "italic")[s.f(k)/k]], anchor: "west")

  // 峰值处的水平点线
  draw.line(P(738, 278), P(860, 278), stroke: 0.7pt, dash: (0.6pt, 2.5pt))

  // 三条竖直虚线
  draw.line(P(508, 320), P(508, 490), stroke: 0.7pt, dash: "dashed")
  draw.line(P(668, 333), P(668, 490), stroke: 0.7pt, dash: "dashed")
  draw.line(P(788, 326), P(788, 490), stroke: 0.7pt, dash: "dashed")

  // 稳态标注
  draw.content(P(508, 505), text(size: 9pt)[#text(style: "italic")[k]#sub[#text(style: "italic")[L]]#super[#text("*")]], anchor: "west")
  draw.content(P(664, 505), text(size: 9pt)[#text(style: "italic")[k]#sub[#text(style: "italic")[M]]#super[#text("*")]], anchor: "west")
  draw.content(P(784, 505), text(size: 9pt)[#text(style: "italic")[k]#sub[#text(style: "italic")[H]]#super[#text("*")]], anchor: "west")

  // x 轴下方的调整方向箭头
  for x in (468, 480, 492) { tri(x, 487, 1) }
  for x in (522, 552, 582, 612, 642) { tri(x, 487, -1) }
  for x in (680, 710, 740, 770) { tri(x, 487, 1) }
  for x in (802, 832, 862, 892) { tri(x, 487, -1) }
})
