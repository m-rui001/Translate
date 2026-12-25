// =====================================================================
// 图 10.5 —— 教育水平动态：三个面板（A、B、C）的相图
// 原图：pipeline_typst/macro/figures/fig10_5.png（1334×826 px）
// 红色曲线 e_{t+1} = e(g_{t+1})，绿色曲线 g_{t+1} = g(e_t; L)；
// 水平/竖直小箭头表示逐期调整路径，虚线为稳态引导线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 826 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(0, 150, 50)

// 带箭头坐标轴
#let axes(ox, oy, top, right) = {
  draw.line(P(ox, oy), P(ox, top), stroke: 0.7pt)
  draw.line(P(ox - 6, top + 9), P(ox, top), P(ox + 6, top + 9), close: true, fill: black, stroke: none)
  draw.line(P(ox, oy), P(right, oy), stroke: 0.7pt)
  draw.line(P(right - 9, oy - 5), P(right, oy), P(right - 9, oy + 5), close: true, fill: black, stroke: none)
}

// 水平箭头（右向）
#let h-arrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: 0.8pt)
  draw.line(P(x2 - 8, y - 4), P(x2, y), P(x2 - 8, y + 4), close: true, fill: black, stroke: none)
}
// 竖直箭头（上向）
#let v-arrow(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: 0.8pt)
  draw.line(P(x - 4, y2 + 8), P(x, y2), P(x + 4, y2 + 8), close: true, fill: black, stroke: none)
}

// 单条变量标签
#let lbl(x, y, body, anchor: "center") = draw.content(P(x, y), body, anchor: anchor)

#context canvas({
  draw.rect(P(0, 0), P(1334, 826), fill: white, stroke: none)

  // ================= Panel A =================
  axes(325, 340, 55, 618)
  lbl(445, 35, text(size: 11pt, weight: "bold")[面板 A])
  lbl(296, 55, text(size: 9pt, style: "italic")[g#sub[t]])
  lbl(280, 310, text(size: 9pt)[g′(L)])
  lbl(618, 365, text(size: 9pt, style: "italic")[e#sub[t]])
  // 两条曲线
  draw.hobby(P(322, 226), P(358, 215), P(410, 198), P(460, 180), P(510, 155), P(545, 130), P(568, 108), stroke: 1.1pt + red)
  draw.hobby(P(322, 320), P(360, 270), P(410, 228), P(460, 195), P(510, 180), P(570, 165), stroke: 1.1pt + green)
  lbl(445, 110, text(size: 10pt)[#text(style: "italic")[e]#sub[#text(style: "italic")[t]+1] = #text(style: "italic")[e] (#text(style: "italic")[g]#sub[#text(style: "italic")[t]+1])])
  lbl(522, 238, text(size: 10pt)[#text(style: "italic")[g]#sub[#text(style: "italic")[t]+1] = #text(style: "italic")[g] (#text(style: "italic")[e]#sub[#text(style: "italic")[t]]; #text(style: "italic")[L])])
  // 虚线
  draw.line(P(460, 180), P(460, 213), stroke: 0.6pt, dash: "dashed")
  draw.line(P(508, 155), P(508, 183), stroke: 0.6pt, dash: "dashed")
  // 阶梯箭头：向右上方收敛
  h-arrow(325, 385, 213)
  v-arrow(385, 250, 213)
  h-arrow(385, 452, 250)
  v-arrow(452, 215, 180)
  h-arrow(452, 495, 183)
  v-arrow(495, 200, 163)
  h-arrow(495, 545, 163)

  // ================= Panel B =================
  axes(726, 345, 55, 1015)
  lbl(830, 35, text(size: 11pt, weight: "bold")[面板 B])
  lbl(697, 55, text(size: 9pt, style: "italic")[g#sub[t]])
  lbl(697, 145, text(size: 9pt)[g#super[h]])
  lbl(697, 235, text(size: 9pt)[g#super[M]])
  lbl(675, 270, text(size: 9pt)[g′(L)])
  lbl(760, 378, text(size: 9pt)[e#super[M]])
  lbl(908, 378, text(size: 9pt)[e#super[h]])
  lbl(1018, 372, text(size: 9pt, style: "italic")[e#sub[t]])
  // 曲线
  draw.hobby(P(725, 237), P(750, 232), P(790, 225), P(840, 205), P(890, 170), P(925, 135), P(945, 108), stroke: 1.1pt + red)
  draw.hobby(P(725, 258), P(760, 232), P(800, 210), P(850, 182), P(900, 158), P(952, 142), stroke: 1.1pt + green)
  lbl(920, 96, text(size: 10pt)[#text(style: "italic")[e]#sub[#text(style: "italic")[t]+1] = #text(style: "italic")[e] (#text(style: "italic")[g]#sub[#text(style: "italic")[t]+1])])
  lbl(930, 166, text(size: 10pt)[#text(style: "italic")[g]#sub[#text(style: "italic")[t]+1] = #text(style: "italic")[g] (#text(style: "italic")[e]#sub[#text(style: "italic")[t]]; #text(style: "italic")[L])])
  // 引导虚线
  draw.line(P(725, 145), P(908, 145), stroke: 0.6pt, dash: "dashed")
  draw.line(P(760, 232), P(760, 345), stroke: 0.6pt, dash: "dashed")
  draw.line(P(908, 145), P(908, 345), stroke: 0.6pt, dash: "dashed")
  // 阶梯箭头
  h-arrow(728, 760, 232)
  v-arrow(760, 258, 232)
  h-arrow(760, 800, 258)
  v-arrow(800, 250, 222)
  h-arrow(800, 840, 222)
  v-arrow(840, 230, 190)
  h-arrow(840, 870, 190)
  v-arrow(870, 200, 160)
  h-arrow(870, 905, 160)

  // ================= Panel C =================
  axes(522, 722, 438, 805)
  lbl(655, 418, text(size: 11pt, weight: "bold")[面板 C])
  lbl(493, 440, text(size: 9pt, style: "italic")[g#sub[t]])
  lbl(493, 513, text(size: 9pt)[g#super[h]])
  lbl(488, 597, text(size: 9pt)[g′(L)])
  lbl(743, 752, text(size: 9pt)[e#super[h]])
  lbl(805, 752, text(size: 9pt, style: "italic")[e#sub[t]])
  // 曲线（红色在下、绿色在上，至 e^h 处相交）
  draw.hobby(P(522, 618), P(560, 610), P(610, 590), P(660, 560), P(700, 527), P(725, 508), P(747, 497), stroke: 1.1pt + red)
  draw.hobby(P(522, 598), P(560, 560), P(600, 532), P(650, 510), P(700, 500), P(743, 496), stroke: 1.1pt + green)
  lbl(745, 474, text(size: 10pt)[#text(style: "italic")[e]#sub[#text(style: "italic")[t]+1] = #text(style: "italic")[e] (#text(style: "italic")[g]#sub[#text(style: "italic")[t]+1])])
  lbl(748, 529, text(size: 10pt)[#text(style: "italic")[g]#sub[#text(style: "italic")[t]+1] = #text(style: "italic")[g] (#text(style: "italic")[e]#sub[#text(style: "italic")[t]]; #text(style: "italic")[L])])
  // 引导虚线
  draw.line(P(522, 513), P(743, 513), stroke: 0.6pt, dash: "dashed")
  draw.line(P(743, 513), P(743, 722), stroke: 0.6pt, dash: "dashed")
  // 阶梯箭头
  v-arrow(548, 640, 598)
  h-arrow(548, 605, 598)
  v-arrow(605, 630, 570)
  h-arrow(605, 660, 570)
  v-arrow(660, 596, 550)
  h-arrow(660, 705, 550)
  v-arrow(705, 560, 515)
  h-arrow(705, 742, 515)
})
