// =====================================================================
// 图 7.45 —— 彩陶器与残片（70、74、75、76、82、83、86）
// 原图：figures/fig_7.45.jpg（716×757）
// 说明：照片矢量示意：米褐陶胎 + 深褐/灰色几何彩绘。
//       70 肩部大残片（带横耳，斜向划纹）；74 颈肩残片（外撇口、横耳、
//       点列带）；75 完整大罐（口沿小耳，肩部三角/竖划/菱格带）；
//       76 两片橘红彩陶（折线、竖条纹）；82 小三角片（人字纹）；
//       83 肩部片（菱格纹）；86 三角大残片（横带 + 斜划纹带）；
//       底部黑白分段比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 716
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let ink = rgb("#2a241c")
#let dbrown = rgb("#5a4a36")
#let tan = rgb("#c9b48c")
#let tan2 = rgb("#dccaa4")
#let orange = rgb("#c87c48")
#let ln = (paint: rgb("#6e5c42"), thickness: 0.6pt)

#let no(x, y, s) = draw.content(P(x, y), text(size: 11pt)[#s], anchor: "center")
// 表面斑驳（浅/深褐斑）
#let mottle(x0, y0, x1, y1, n: 40) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy),
      radius: (2 + 2.4 * calc.fract(i * 0.41)) * u, fill: if calc.even(i) { rgb("#b8a070") } else { rgb("#e0d0ac") }, stroke: none)
  }
}
// 横耳（白色凸起）
#let lug(cx, cy, w: 26, h: 34) = {
  draw.line(P(cx - w / 2, cy), P(cx - w / 4, cy - h / 2), P(cx + w / 4, cy - h / 2), P(cx + w / 2, cy),
    P(cx + w / 3, cy + h / 2), P(cx - w / 3, cy + h / 2), close: true, fill: rgb("#e6dcc4"), stroke: rgb("#8a7c60"))
  draw.line(P(cx - w / 4, cy - h / 4), P(cx + w / 4, cy - h / 4), stroke: rgb("#a89878"), thickness: 1pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 70：肩部大残片 =================
  let s70 = ((38, 36), (86, 18), (140, 22), (188, 44), (232, 78), (248, 120), (236, 150),
    (204, 160), (166, 148), (120, 160), (84, 158), (48, 132), (34, 92))
  draw.line(..s70.map(p => P(p.at(0), p.at(1))), close: true, fill: tan, stroke: ln)
  draw.line(P(52, 46), P(90, 26), P(138, 30), P(182, 50), P(216, 78), P(186, 92), P(140, 70),
    P(92, 62), P(54, 72), close: true, fill: tan2, stroke: none)
  mottle(40, 24, 242, 154, n: 40)
  // 横耳
  lug(204, 76, w: 28, h: 40)
  // 斜向刻划纹（肩部数道）
  for k in range(4) { draw.hobby(P(60 + k * 6, 108 + k * 4), P(110, 96 + k * 4), P(170, 108 + k * 4), stroke: (paint: dbrown, thickness: 1.6pt)) }
  for k in range(5) { draw.line(P(86 + k * 14, 118), P(104 + k * 14, 150), stroke: (paint: dbrown, thickness: 1.2pt)) }
  // 破裂断面
  draw.line(P(240, 130), P(214, 140), P(190, 156), stroke: (paint: rgb("#5a4a36"), thickness: 3pt))
  no(242, 166, "70")

  // ================= 74：颈肩残片 =================
  let s74 = ((350, 22), (400, 28), (470, 28), (536, 22), (568, 26), (556, 44), (512, 52),
    (530, 60), (562, 62), (592, 74), (604, 112), (580, 142), (550, 132), (534, 104), (500, 96),
    (456, 100), (420, 112), (392, 128), (366, 120), (344, 86))
  draw.line(..s74.map(p => P(p.at(0), p.at(1))), close: true, fill: tan, stroke: ln)
  draw.line(P(360, 32), P(470, 36), P(544, 32), P(520, 52), P(460, 58), P(392, 54), close: true,
    fill: tan2, stroke: none)
  mottle(350, 26, 596, 136, n: 40)
  // 横耳
  lug(488, 80, w: 26, h: 44)
  // 点列带（口沿下）
  for r in range(2) {
    for k in range(12) { draw.circle(P(392 + k * 14, 64 + r * 9), radius: 2 * u, fill: dbrown, stroke: none) }
  }
  // 肩部斜刻线
  for k in range(4) { draw.hobby(P(380, 100 + k * 6), P(430, 92 + k * 6), P(486, 100 + k * 6), stroke: (paint: dbrown, thickness: 1.2pt)) }
  // 右缘残缺
  draw.line(P(574, 86), P(586, 112), P(580, 136), stroke: (paint: rgb("#5a4a36"), thickness: 3pt))
  no(630, 138, "74")

  // ================= 75：完整大罐 =================
  let jar75 = ((86, 214), (140, 206), (232, 204), (330, 210), (386, 222), (400, 240), (392, 262),
    (410, 300), (422, 356), (412, 420), (380, 470), (326, 504), (256, 520), (186, 516),
    (120, 494), (60, 452), (24, 396), (10, 330), (22, 274), (48, 252), (42, 238))
  draw.line(..jar75.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8a074"), stroke: ln)
  // 高光区（上半部浅色）
  draw.line(P(96, 224), P(230, 214), P(360, 226), P(392, 254), P(404, 310), P(340, 330), P(200, 336),
    P(60, 320), P(36, 280), P(60, 246), close: true, fill: rgb("#d4c090"), stroke: none)
  // 下部暗色
  draw.line(P(26, 360), P(160, 400), P(320, 396), P(412, 352), P(400, 430), P(330, 492),
    P(220, 512), P(100, 482), P(40, 430), close: true, fill: rgb("#a08860"), stroke: none)
  mottle(20, 212, 412, 508, n: 80)
  // 口沿小耳（两处）
  lug(150, 196, w: 24, h: 18); lug(330, 198, w: 24, h: 18)
  // 颈部横带
  draw.line(P(90, 240), P(230, 232), P(384, 244), stroke: (paint: dbrown, thickness: 2.4pt))
  // 肩部横线 + 竖划带
  draw.line(P(46, 264), P(230, 254), P(402, 268), stroke: (paint: dbrown, thickness: 2.2pt))
  for k in range(16) { draw.line(P(96 + k * 19, 266), P(94 + k * 19, 302), stroke: (paint: dbrown, thickness: 1.4pt)) }
  // 中部大三角纹（向下）
  draw.line(P(64, 306), P(140, 308), P(102, 356), close: true, stroke: (paint: dbrown, thickness: 2.6pt))
  draw.line(P(150, 308), P(226, 310), P(188, 358), close: true, stroke: (paint: dbrown, thickness: 2.6pt))
  draw.line(P(250, 308), P(326, 310), P(288, 356), close: true, stroke: (paint: dbrown, thickness: 2.6pt))
  draw.line(P(340, 310), P(398, 312), P(370, 348), close: true, stroke: (paint: dbrown, thickness: 2.6pt))
  // 三角内部竖划
  for k in range(4) { draw.line(P(102 + k * 8, 314), P(108 + k * 8, 342), stroke: (paint: dbrown, thickness: 1.2pt)) }
  for k in range(4) { draw.line(P(188 + k * 8, 316), P(194 + k * 8, 344), stroke: (paint: dbrown, thickness: 1.2pt)) }
  // 下方横带与短竖划
  draw.line(P(44, 368), P(230, 360), P(410, 370), stroke: (paint: dbrown, thickness: 2pt))
  for k in range(12) { draw.line(P(70 + k * 26, 372), P(76 + k * 26, 392), stroke: (paint: dbrown, thickness: 1.4pt)) }
  // 裂纹
  draw.line(P(112, 216), P(96, 312), P(120, 408), P(170, 502), stroke: (paint: rgb("#4a3a26"), thickness: 2pt))
  draw.line(P(320, 214), P(300, 310), P(346, 420), P(390, 468), stroke: (paint: rgb("#4a3a26"), thickness: 2pt))
  draw.line(P(210, 210), P(196, 300), P(220, 420), stroke: (paint: rgb("#4a3a26"), thickness: 1.6pt))
  no(404, 500, "75")

  // ================= 76：两片橘红彩陶 =================
  let s76a = ((486, 228), (510, 216), (540, 222), (558, 242), (554, 270), (532, 286), (502, 280), (482, 258))
  draw.line(..s76a.map(p => P(p.at(0), p.at(1))), close: true, fill: orange, stroke: ln)
  draw.line(P(494, 234), P(516, 224), P(540, 230), P(548, 250), P(524, 260), P(498, 252), close: true,
    fill: rgb("#dc9a64"), stroke: none)
  // 折线黑纹
  for k in range(2) { draw.line(P(498 + k * 8, 236), P(514 + k * 8, 226), P(530 + k * 8, 238), P(544 + k * 8, 232), stroke: (paint: dbrown, thickness: 1.8pt)) }
  // 右下黑斑
  draw.line(P(520, 268), P(548, 262), P(552, 276), P(526, 282), close: true, fill: dbrown, stroke: none)

  let s76b = ((590, 224), (620, 218), (664, 222), (688, 234), (692, 262), (702, 284), (688, 292),
    (632, 288), (598, 282), (584, 260))
  draw.line(..s76b.map(p => P(p.at(0), p.at(1))), close: true, fill: orange, stroke: ln)
  draw.line(P(596, 230), P(662, 228), P(684, 240), P(686, 260), P(624, 262), P(594, 254), close: true,
    fill: rgb("#d49a64"), stroke: none)
  // 竖条纹
  for k in range(7) { draw.line(P(604 + k * 11, 230), P(604 + k * 11, 256), stroke: (paint: dbrown, thickness: 2.6pt)) }
  // 下缘粗黑带
  draw.line(P(594, 272), P(636, 282), P(690, 278), stroke: (paint: dbrown, thickness: 4pt))
  no(686, 300, "76")

  // ================= 82：小三角片（人字纹） =================
  let s82 = ((546, 404), (566, 392), (598, 376), (626, 386), (636, 420), (630, 448), (610, 462),
    (582, 452), (556, 428))
  draw.line(..s82.map(p => P(p.at(0), p.at(1))), close: true, fill: tan, stroke: ln)
  draw.line(P(560, 404), P(598, 384), P(626, 398), P(618, 430), P(590, 440), P(564, 424), close: true,
    fill: tan2, stroke: none)
  // 人字/折带纹（褐色）
  for k in range(3) {
    draw.line(P(566 + k * 8, 408 + k * 4), P(594 + k * 6, 394 + k * 6), P(622 - k * 4, 404 + k * 6),
      P(614 - k * 4, 434 + k * 2), P(590 + k * 2, 442 - k * 2), stroke: (paint: dbrown, thickness: 2.6pt))
  }
  no(648, 452, "82")

  // ================= 83：肩部片（菱格纹） =================
  let s83 = ((16, 606), (44, 592), (96, 586), (150, 592), (190, 606), (202, 640), (186, 664),
    (130, 670), (72, 666), (30, 652), (12, 630))
  draw.line(..s83.map(p => P(p.at(0), p.at(1))), close: true, fill: tan, stroke: ln)
  draw.line(P(30, 610), P(90, 598), P(150, 602), P(188, 616), P(186, 642), P(130, 652), P(68, 648), P(26, 634), close: true,
    fill: tan2, stroke: none)
  mottle(20, 594, 194, 666, n: 20)
  // 菱格纹（两条斜线交叉形成大菱格）
  draw.line(P(24, 628), P(84, 602), P(150, 614), P(190, 640), stroke: (paint: dbrown, thickness: 2.2pt))
  draw.line(P(24, 648), P(90, 662), P(154, 646), P(190, 616), stroke: (paint: dbrown, thickness: 2.2pt))
  draw.line(P(84, 602), P(96, 624), P(80, 658), stroke: (paint: dbrown, thickness: 1.8pt))
  draw.line(P(150, 612), P(140, 634), P(156, 654), stroke: (paint: dbrown, thickness: 1.8pt))
  no(218, 676, "83")

  // ================= 86：大三角残片 =================
  let s86 = ((494, 620), (520, 596), (566, 574), (618, 570), (664, 584), (692, 616), (684, 640),
    (640, 658), (576, 664), (524, 650))
  draw.line(..s86.map(p => P(p.at(0), p.at(1))), close: true, fill: tan, stroke: ln)
  draw.line(P(520, 606), P(566, 584), P(618, 580), P(654, 594), P(676, 622), P(640, 640),
    P(570, 648), P(522, 632), close: true, fill: tan2, stroke: none)
  mottle(500, 578, 686, 658, n: 30)
  // 上部交错三角纹带
  for k in range(5) {
    let x = 540 + k * 26
    draw.line(P(x, 604), P(x + 13, 588), P(x + 26, 602), close: true,
      fill: if calc.even(k) { dbrown } else { tan2 }, stroke: (paint: dbrown, thickness: 1.4pt))
  }
  // 中部横带
  draw.line(P(512, 616), P(580, 610), P(660, 624), stroke: (paint: dbrown, thickness: 3pt))
  // 下部斜划/竖划带
  for k in range(8) { draw.line(P(532 + k * 18, 622), P(546 + k * 18, 652), stroke: (paint: dbrown, thickness: 2.2pt)) }
  for k in range(6) { draw.line(P(548 + k * 20, 636), P(566 + k * 20, 656), stroke: (paint: dbrown, thickness: 1.4pt)) }
  no(692, 680, "86")

  // ================= 比例尺（黑白分段） =================
  let sx0 = 336
  let sy = 732
  for k in range(8) {
    draw.rect(P(sx0 + k * 13, sy), P(sx0 + (k + 1) * 13, sy + 8),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f0f0f0") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.4pt))
  }
  for k in range(5) { draw.line(P(sx0 + k * 26, sy), P(sx0 + k * 26, sy + 14), stroke: (paint: rgb("#1a1a1a"), thickness: 1pt)) }
})
