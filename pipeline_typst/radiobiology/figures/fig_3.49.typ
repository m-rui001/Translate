// =====================================================================
// 图 3.49 —— 调控肿瘤放射抗拒（Radioresistance）的 miRNA 网络
// 原图：pipeline_typst/radiobiology/figures/fig_3.49.png（868×796 px）
// 中心为 Radioresistance，向外经 Migartion、Cell Cycle、Autophagy、
// PTEN、Apoptosis、TCEAL7、Rb、P53、BRCA1、Apaf-1、AIFM1、P21 等
// 节点连接各类 miRNA 及其相关肿瘤类型（颜色区分不同 miRNA 簇）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 868
#set page(width: W * 1cm, height: 796 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-brown = rgb(150, 85, 70)
#let c-green = rgb(50, 150, 55)
#let c-blue = rgb(45, 125, 190)
#let c-orange = rgb(240, 140, 30)
#let c-pink = rgb(225, 100, 170)
#let c-purp = rgb(120, 80, 160)

// 节点连线（从 hub 到 leaf）
#let link(hx, hy, lx, ly) = {
  draw.line(P(hx, hy), P(lx, ly), stroke: 0.5pt + rgb(160, 160, 160))
}
// miRNA 叶片节点：彩色圆 + 两行标签（左或右）
#let leaf(lx, ly, main, sub, col, side: "right") = {
  draw.circle(P(lx, ly), radius: 11 * u, fill: col, stroke: none)
  let ax = if side == "right" { "mid-west" } else { "mid-east" }
  let tx = if side == "right" { lx + 15 } else { lx - 15 }
  draw.content(P(tx, ly - 7), text(size: 6.5pt, fill: col)[#main], anchor: ax)
  draw.content(P(tx, ly + 7), text(size: 6pt, fill: col)[#sub], anchor: ax)
}
// 中间小节点（无标签或小标签）
#let midnode(x, y, txt, col: c-brown, size: 6.5pt) = {
  draw.circle(P(x, y), radius: 6 * u, fill: col, stroke: none)
  draw.content(P(x, y - 13), text(size: size, fill: col)[#txt], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(868, 796), fill: white, stroke: none)
  draw.content(P(14, 18), text(size: 13pt, weight: "bold")[a], anchor: "center")

  // ================= 中心 =================
  draw.circle(P(363, 346), radius: 6 * u, fill: rgb(170, 170, 170), stroke: none)
  draw.content(P(378, 346), text(size: 13pt)[放射抗拒], anchor: "mid-west")

  // ================= 左上：Cell Cycle 支路 =================
  draw.line(P(363, 346), P(345, 300), P(345, 240), stroke: 0.5pt + rgb(160, 160, 160))
  midnode(345, 240, [细胞周期], col: c-green)
  // 各叶
  link(345, 240, 238, 236)
  midnode(238, 236, [Apaf-1], col: c-green)
  link(238, 236, 168, 228)
  leaf(168, 228, [miR-300], [肺癌], c-green, side: "left")
  link(345, 240, 282, 174)
  midnode(282, 174, [p21], col: c-green)
  link(282, 174, 205, 130)
  leaf(205, 130, [miR-199a], [CRC], c-green, side: "left")
  link(345, 240, 315, 165)
  midnode(315, 165, [p53], col: c-green)
  link(315, 165, 268, 70)
  leaf(268, 70, [miR-375], [胃癌], c-green, side: "left")
  link(315, 165, 350, 55)
  leaf(350, 55, [miR-300], [肺癌], c-green, side: "left")
  link(345, 240, 448, 130)
  midnode(448, 130, [PTEN], col: c-green)
  link(448, 130, 430, 42)
  leaf(430, 42, [miR-106b], [CRC], c-green, side: "left")
  // mTOR / TERT 分支
  link(345, 240, 495, 150)
  midnode(495, 150, [mTOR], col: c-orange)
  link(495, 150, 528, 55)
  leaf(528, 55, [miR-246], [NSCLC], c-orange, side: "right")
  link(345, 240, 545, 152)
  midnode(545, 152, [TERT], col: c-pink)
  link(545, 152, 600, 80)
  leaf(600, 80, [miR-205], [葡萄膜黑色素瘤], c-pink, side: "right")
  // Autophagy / miR-30a-5p
  draw.line(P(345, 240), P(420, 250), stroke: 0.5pt + rgb(160, 160, 160))
  midnode(440, 250, [自噬], col: c-orange, size: 6pt)
  link(440, 250, 520, 215)
  leaf(520, 215, [miR-30a-5p], [机制], c-pink, side: "right")

  // ================= 左侧：Migration / PTEN 支路 =================
  draw.line(P(363, 346), P(290, 346), stroke: 0.5pt + rgb(160, 160, 160))
  midnode(290, 346, [迁移], col: c-brown)
  draw.line(P(275, 346), P(215, 350), stroke: 0.5pt + rgb(160, 160, 160))
  midnode(203, 350, [PTEN], col: c-brown)
  link(203, 350, 82, 350)
  leaf(82, 350, [miR-21], [白血病、NSCLC], c-brown, side: "left")
  link(203, 350, 120, 258)
  leaf(120, 258, [miR-498], [前列腺癌], c-brown, side: "left")
  link(203, 350, 140, 440)
  leaf(140, 440, [miR-221/miR-222], [CRC、胃癌、GBM], c-brown, side: "left")

  // ================= 右侧：PTEN 支路 =================
  draw.line(P(363, 346), P(500, 300), P(665, 240), stroke: 0.5pt + rgb(160, 160, 160))
  draw.circle(P(665, 240), radius: 8 * u, fill: c-blue, stroke: none)
  draw.content(P(665, 224), text(size: 7pt, fill: c-blue)[PTEN], anchor: "center")
  link(665, 240, 655, 140)
  leaf(655, 140, [miR-221/miR-222], [CRC、胃癌、GBM], c-blue, side: "left")
  link(665, 240, 730, 190)
  leaf(730, 190, [miR-20a], [HCC], c-blue, side: "right")
  link(665, 240, 763, 262)
  leaf(763, 262, [miR-205], [NPC], c-blue, side: "right")
  link(665, 240, 748, 330)
  leaf(748, 330, [miR-498], [前列腺癌], c-blue, side: "right")
  link(665, 240, 752, 400)
  leaf(752, 400, [miR-106b], [CRC], c-blue, side: "right")

  // ================= 底部：Apoptosis 支路 =================
  draw.line(P(363, 346), P(465, 430), P(505, 515), stroke: 0.5pt + rgb(160, 160, 160))
  draw.circle(P(505, 515), radius: 6 * u, fill: c-blue, stroke: none)
  draw.content(P(498, 500), text(size: 7pt, fill: c-blue)[细胞凋亡], anchor: "center")
  // TCEAL7
  link(505, 515, 255, 505)
  midnode(255, 505, [TCEAL7], col: c-blue)
  link(255, 505, 200, 565)
  leaf(200, 565, [miR-301a], [GBM], c-blue, side: "left")
  // Rb
  link(505, 515, 300, 528)
  midnode(300, 528, [Rb], col: c-blue)
  link(300, 528, 255, 612)
  leaf(255, 612, [miR-622], [CRC], c-blue, side: "left")
  // P53 → miR-30e-5p / miR-375
  link(505, 515, 365, 540)
  midnode(365, 540, [P53], col: c-blue)
  link(365, 540, 325, 660)
  leaf(325, 660, [miR-30e-5p], [胃癌], c-blue, side: "left")
  link(365, 540, 392, 700)
  leaf(392, 700, [miR-375], [胃癌], c-blue, side: "left")
  // BRCA1 → miR-212
  link(505, 515, 445, 575)
  midnode(445, 575, [BRCA1], col: c-blue)
  link(445, 575, 470, 675)
  leaf(470, 675, [miR-212], [胶质瘤], c-blue, side: "left")
  // Apaf-1 → miR-300
  link(505, 515, 500, 555)
  midnode(500, 555, [Apaf-1], col: c-blue)
  link(500, 555, 525, 710)
  leaf(525, 710, [miR-300], [肺癌], c-blue, side: "left")
  // AIFM1 → miR-210
  link(505, 515, 535, 565)
  midnode(535, 565, [AIFM1], col: c-blue)
  link(535, 565, 620, 620)
  leaf(620, 620, [miR-210], [肝癌], c-blue, side: "left")
  // P21 → miR-17 / miR-106b
  link(505, 515, 630, 510)
  midnode(630, 510, [P21], col: c-blue)
  link(630, 510, 740, 515)
  leaf(740, 515, [miR-17], [OSCC], c-blue, side: "right")
  link(630, 510, 690, 588)
  leaf(690, 588, [miR-106b], [CRC], c-blue, side: "right")
})
