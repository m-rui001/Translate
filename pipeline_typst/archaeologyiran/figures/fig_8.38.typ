// =====================================================================
// 图 8.38 —— 彩陶罐 BS.A5-1 及残片线图（1–6）
// 原图：figures/fig_8.38.jpg（814×833）
// 左上为完整彩陶罐 BS.A5-1（以米黄/褐色块示意），其余为 1–6 号
// 器形与纹饰摹本：口沿、腹部、底部剖面，黑色彩绘带与梳齿三角纹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 814
#let H = 833
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let cream = rgb("#e6d2ae")
#let brown = rgb("#8c6a45")
#let pale = rgb("#f5efe2")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.1pt)

// 黑色彩绘带（粗线）
#let band(x1, y1, x2, y2, th: 3.0) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: th * 1pt))
// 梳齿三角
#let comb_tri(x, y, w, h, flip: false) = {
  if flip { draw.line(P(x, y), P(x + w / 2, y + h), P(x + w, y), stroke: (paint: ink, thickness: 2.0pt)) }
  else { draw.line(P(x, y + h), P(x + w / 2, y), P(x + w, y + h), stroke: (paint: ink, thickness: 2.0pt)) }
  for i in range(4) {
    draw.line(P(x + w * (0.2 + i * 0.2), y + h * (if flip { 0.1 } else { 0.9 })), P(x + w * (0.2 + i * 0.2), y + h * 0.3), stroke: (paint: ink, thickness: 1.6pt))
  }
}
// 斜线填充
#let hatch(x1, x2, y, h, n: 7) = {
  for i in range(n) { let xx = x1 + (x2 - x1) * i / n; draw.line(P(xx, y + h), P(xx + 8, y), stroke: (paint: ink, thickness: 1.6pt)) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：完整陶罐 BS.A5-1 =================
  // 轮廓
  draw.line(P(36, 92), P(44, 80), P(64, 72), P(84, 70), P(104, 74), P(124, 84), P(132, 98), P(140, 142), P(156, 182), P(178, 214), P(184, 244), P(170, 274), P(136, 294), P(92, 298), P(50, 282), P(22, 252), P(10, 212), P(18, 168), P(32, 136), close: true, fill: cream, stroke: lw)
  // 口沿
  draw.line(P(48, 84), P(70, 74), P(98, 76), P(124, 86), stroke: (paint: ink, thickness: 3pt))
  // 颈纹/纵线
  for i in range(7) { draw.line(P(46 + i * 13, 86), P(48 + i * 13, 124), stroke: (paint: brown, thickness: 1.4pt)) }
  // 几何纹带（肩部）
  for i in range(5) { comb_tri(30 + i * 26, 126, 22, 20, flip: false); comb_tri(34 + i * 26, 152, 22, 18, flip: true) }
  // 腹部大块纹饰（褐色矩形/三角）
  band(22, 178, 168, 180, th: 3.0); band(20, 190, 176, 192, th: 3.0)
  // 中部三角/竖纹
  for i in range(4) {
    let x = 36 + i * 38
    draw.line(P(x, 206), P(x + 14, 232), P(x + 28, 206), stroke: (paint: brown, thickness: 2.2pt))
    draw.line(P(x + 4, 208), P(x + 4, 228), stroke: (paint: brown, thickness: 1.6pt)); draw.line(P(x + 10, 208), P(x + 10, 232), stroke: (paint: brown, thickness: 1.6pt))
  }
  // 下部波浪/带
  for i in range(4) { draw.line(P(32 + i * 34, 250), P(48 + i * 34, 240), P(64 + i * 34, 250), stroke: (paint: brown, thickness: 2.0pt)) }
  draw.line(P(40, 266), P(160, 266), stroke: (paint: brown, thickness: 3pt))
  // 底部
  draw.line(P(60, 290), P(98, 296), P(138, 288), stroke: lw)
  draw.content(P(194, 308), text(size: 8.4pt)[BS.A5-1], anchor: "west")

  // ================= 1–6 线图 =================
  // 1：口沿/肩部残片（右上）
  draw.line(P(470, 14), P(530, 6), P(600, 14), P(620, 44), P(612, 72), P(570, 86), P(510, 80), P(472, 56), close: true, fill: pale, stroke: lw)
  comb_tri(490, 16, 26, 22, flip: false); comb_tri(540, 10, 34, 26, flip: false); comb_tri(584, 20, 24, 20, flip: true)
  band(476, 52, 616, 64, th: 2.6)
  // 粗弧线（右）
  draw.line(P(636, 10), P(680, 14), P(706, 34), P(716, 64), stroke: (paint: ink, thickness: 8pt))
  draw.line(P(650, 96), P(722, 104), stroke: (paint: ink, thickness: 3pt))
  draw.content(P(536, 104), text(size: 8.0pt)[1], anchor: "center")

  // 2：中上小残片
  draw.line(P(400, 126), P(420, 98), P(450, 88), P(480, 108), P(476, 148), P(444, 168), P(416, 158), close: true, fill: pale, stroke: lw)
  band(410, 118, 470, 110, th: 2.4)
  comb_tri(420, 130, 18, 16, flip: false); comb_tri(444, 130, 18, 16, flip: false); comb_tri(462, 138, 14, 16, flip: true)
  draw.line(P(392, 146), P(408, 168), P(430, 180), stroke: (paint: ink, thickness: 2.4pt))
  draw.content(P(440, 184), text(size: 8.0pt)[2], anchor: "center")

  // 3：右侧大碗/盆残片
  draw.line(P(580, 142), P(548, 156), P(546, 190), P(572, 222), P(626, 240), P(690, 230), P(724, 204), P(724, 162), P(700, 140), P(650, 134), close: true, fill: pale, stroke: lw)
  // 口沿弧
  draw.line(P(578, 142), P(640, 128), P(700, 140), P(724, 160), stroke: (paint: ink, thickness: 5pt))
  // 口沿内斜线
  hatch(560, 700, 150, 20, n: 12)
  band(562, 216, 716, 204, th: 2.6); band(570, 224, 712, 212, th: 2.2)
  comb_tri(600, 186, 26, 18, flip: false); comb_tri(634, 182, 30, 22, flip: false); comb_tri(672, 190, 22, 16, flip: true)
  draw.content(P(632, 254), text(size: 8.0pt)[3], anchor: "center")

  // 4：左侧带弧线大残片（中）
  draw.line(P(70, 290), P(140, 272), P(210, 280), P(260, 305), P(286, 340), P(280, 388), P(250, 420), P(210, 432), P(160, 420), P(120, 390), P(94, 350), P(64, 330), close: true, fill: pale, stroke: lw)
  // 中心圆孔/器底
  draw.circle(P(170, 342), radius: 44 * u, fill: white, stroke: lw)
  draw.circle(P(170, 342), radius: 34 * u, stroke: thin)
  // 放射纹带
  for i in range(14) { let a = i * 25.7deg; draw.line(P(170 + 46 * calc.cos(a), 342 + 46 * calc.sin(a)), P(170 + 72 * calc.cos(a), 342 + 72 * calc.sin(a)), stroke: (paint: ink, thickness: 2.4pt)) }
  // 三角/叶脉
  for i in range(6) { comb_tri(80 + i * 34, 392, 26, 22, flip: calc.even(i)) }
  // 下方分离大残片
  draw.line(P(90, 500), P(150, 480), P(220, 486), P(250, 526), P(240, 566), P(200, 590), P(140, 584), P(100, 552), close: true, fill: pale, stroke: lw)
  band(100, 512, 240, 520, th: 2.6); hatch(120, 230, 528, 28, n: 8)
  // 底部支脚
  draw.line(P(70, 640), P(120, 620), P(210, 630), P(250, 655), P(230, 670), P(160, 660), P(90, 660), close: true, fill: pale, stroke: lw)
  draw.line(P(160, 590), P(162, 630), stroke: (paint: ink, thickness: 0.7pt, dash: (5pt, 4pt)))
  draw.content(P(70, 690), text(size: 8.0pt)[4], anchor: "center")

  // 5：右侧多处残片拼合
  // 上部三角残片
  draw.line(P(400, 340), P(440, 316), P(480, 330), P(494, 368), P(472, 398), P(430, 400), P(404, 378), close: true, fill: pale, stroke: lw)
  comb_tri(414, 336, 24, 20, flip: false); comb_tri(444, 332, 26, 20, flip: false); comb_tri(466, 344, 20, 18, flip: true)
  band(410, 380, 484, 368, th: 2.6)
  // 中部横向器腹残片
  draw.line(P(520, 346), P(600, 320), P(700, 340), P(760, 372), P(736, 430), P(690, 464), P(620, 456), P(550, 424), close: true, fill: pale, stroke: lw)
  band(530, 358, 750, 382, th: 2.6); band(534, 434, 738, 452, th: 2.4)
  for i in range(4) { comb_tri(550 + i * 46, 390, 34, 26, flip: calc.even(i)) }
  // 下部两块小残片
  draw.line(P(470, 430), P(520, 412), P(560, 436), P(544, 486), P(500, 498), P(466, 464), close: true, fill: pale, stroke: lw)
  hatch(478, 550, 440, 28, n: 5)
  draw.line(P(540, 480), P(610, 462), P(660, 484), P(654, 540), P(600, 556), P(548, 532), close: true, fill: pale, stroke: lw)
  band(552, 500, 648, 510, th: 2.4)
  // 大弧线
  draw.line(P(720, 310), P(770, 330), P(790, 382), P(786, 450), P(760, 500), stroke: (paint: ink, thickness: 6pt))
  draw.content(P(640, 560), text(size: 8.0pt)[5], anchor: "center")

  // 6：右下碗形残片
  draw.line(P(400, 680), P(450, 650), P(540, 636), P(620, 650), P(676, 682), P(650, 720), P(560, 744), P(460, 740), P(410, 716), close: true, fill: pale, stroke: lw)
  // 口沿/腹部粗带
  draw.line(P(410, 682), P(500, 654), P(600, 656), P(676, 684), stroke: (paint: ink, thickness: 4pt))
  band(420, 700, 670, 696, th: 3.0); band(440, 716, 650, 712, th: 2.4)
  // 竖条纹
  for i in range(7) { draw.line(P(470 + i * 24, 666), P(466 + i * 24, 688), stroke: (paint: ink, thickness: 2.0pt)) }
  // 波浪纹
  for i in range(6) { draw.line(P(420 + i * 40, 730), P(440 + i * 40, 720), P(460 + i * 40, 730), stroke: (paint: ink, thickness: 2.0pt)) }
  // 右侧大弧
  draw.line(P(700, 660), P(760, 670), P(790, 710), P(792, 770), P(770, 800), stroke: (paint: ink, thickness: 6pt))
  // 虚线
  draw.line(P(540, 636), P(545, 610), stroke: (paint: ink, thickness: 0.6pt, dash: (4pt, 4pt)))
  draw.content(P(520, 768), text(size: 8.0pt)[6], anchor: "center")
})