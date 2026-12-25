// =====================================================================
// 图 7.37 —— 刻纹泥块与陶片照片（A、B 两组，左右两列）
// 原图：figures/fig_7.37.jpg（720×757）
// 说明：左列四组：A 两件橘黄泥块（正面），B 三块灰黑拼接泥板，
//       其下为一幅黑白线描的竖纹长方形（带右向箭头），再下 A 一件刻
//       密纹棱纹的泥块、B 一件刻划陶片；右列三件大陶/泥块残片（上含
//       粗刻人形/兽形线，中、下为几何划纹）。底部两条比例尺：
//       左黑白分段、右红白分段。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 720
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let ink = rgb("#1e1e1e")
#let gr = rgb("#8e8e8e")
#let ln = (paint: rgb("#3a2e1e"), thickness: 0.6pt)

// 照片颗粒/斑驳
#let grain(x0, y0, x1, y1, n: 50, col: rgb("#7a6444")) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy),
      radius: (0.8 + 1.2 * calc.fract(i * 0.41)) * u, fill: col, stroke: none)
  }
}
// 标签
#let lab(x, y, s) = draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左列：A 上组（两件橘黄泥块） =================
  let a1 = ((14, 64), (34, 28), (74, 12), (118, 20), (142, 48), (146, 78), (124, 98),
    (84, 108), (44, 102), (18, 88))
  draw.line(..a1.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c98a4c"), stroke: ln)
  draw.line(P(40, 34), P(74, 20), P(112, 28), P(128, 46), P(96, 52), P(58, 50), close: true,
    fill: rgb("#e2b07a"), stroke: none)
  grain(24, 22, 138, 102, n: 30, col: rgb("#a8703c"))
  // 水平纹
  for k in range(4) { draw.hobby(P(40, 56 + k * 8), P(74, 50 + k * 8), P(110, 58 + k * 8), stroke: (paint: rgb("#8a5a30"), thickness: 1.2pt)) }

  let a2 = ((158, 56), (176, 22), (212, 10), (252, 18), (280, 36), (294, 60), (288, 84),
    (262, 100), (220, 104), (184, 98), (164, 82))
  draw.line(..a2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c98a4c"), stroke: ln)
  draw.line(P(184, 36), P(216, 22), P(252, 28), P(270, 44), P(238, 52), P(202, 50), close: true,
    fill: rgb("#e2b07a"), stroke: none)
  grain(166, 20, 286, 98, n: 30, col: rgb("#a8703c"))
  for k in range(4) { draw.hobby(P(184, 58 + k * 8), P(220, 52 + k * 8), P(262, 60 + k * 8), stroke: (paint: rgb("#8a5a30"), thickness: 1.2pt)) }
  lab(164, 116, "A")

  // ================= 左列：B 组（三块灰黑拼接泥板） =================
  let b1 = ((16, 168), (48, 148), (84, 154), (94, 180), (88, 218), (66, 234), (36, 230), (16, 204))
  draw.line(..b1.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#6a6e70"), stroke: rgb("#2e3032"))
  let b2 = ((84, 150), (130, 138), (162, 146), (176, 164), (162, 190), (140, 196), (118, 176), (90, 172))
  draw.line(..b2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#74787a"), stroke: rgb("#2e3032"))
  let b3 = ((176, 162), (212, 148), (252, 150), (282, 164), (290, 196), (276, 226), (236, 238),
    (192, 234), (168, 210), (156, 184))
  draw.line(..b3.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#a6a4a0"), stroke: rgb("#3a3a3a"))
  // 中块缺角
  draw.line(P(118, 176), P(132, 190), P(146, 182), stroke: rgb("#3a3a3a"))
  grain(20, 144, 288, 236, n: 50, col: rgb("#8a8c88"))
  lab(166, 252, "B")

  // ================= 左列：竖纹长方形线描 + 箭头 =================
  draw.rect(P(126, 316), P(190, 418), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 密集竖纹
  for k in range(13) {
    let x = 130 + k * 4.6
    let ys = 320 + calc.rem(k * 17, 20)
    draw.line(P(x, ys), P(x + 1, 412 - calc.rem(k * 11, 18)), stroke: (paint: rgb("#2a2a2a"), thickness: 1.4pt))
  }
  // 不规则空白/污点
  for k in range(5) { draw.circle(P(136 + calc.rem(k * 23, 48), 330 + calc.rem(k * 31, 74)), radius: 3 * u, fill: white, stroke: none) }
  // 右向小箭头（指向右侧）
  draw.line(P(190, 366), P(216, 366), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(216, 366), P(208, 358), P(208, 374), close: true, fill: ink, stroke: none)
  draw.circle(P(198, 362), radius: 3 * u, fill: white, stroke: ink)

  // ================= 左列：A 组下（棱纹泥块） =================
  let a3 = ((56, 476), (76, 452), (120, 438), (168, 442), (206, 462), (218, 486), (206, 514),
    (170, 532), (120, 540), (78, 530), (58, 506))
  draw.line(..a3.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b47a40"), stroke: ln)
  draw.line(P(80, 466), P(120, 448), P(170, 454), P(196, 470), P(160, 482), P(112, 480), close: true,
    fill: rgb("#d6a66c"), stroke: none)
  grain(64, 444, 212, 534, n: 40, col: rgb("#8a5a2c"))
  // 下部密纹（同心波/细横纹）
  for k in range(6) { draw.hobby(P(86, 508 + k * 4), P(140, 500 + k * 4), P(196, 512 + k * 4), stroke: (paint: rgb("#7a4c24"), thickness: 1pt)) }
  lab(144, 554, "A")

  // ================= 左列：B 组下（刻纹陶片） =================
  let b4 = ((54, 590), (86, 568), (140, 562), (186, 576), (214, 602), (206, 632), (170, 650),
    (114, 652), (72, 638), (54, 614))
  draw.line(..b4.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d2b48a"), stroke: ln)
  draw.line(P(76, 588), P(120, 574), P(170, 584), P(196, 604), P(160, 614), P(104, 606), close: true,
    fill: rgb("#e6d0ac"), stroke: none)
  grain(60, 572, 210, 646, n: 36, col: rgb("#b09064"))
  // 刻画：人形/角形符号
  draw.line(P(96, 608), P(112, 594), P(126, 606), P(112, 618), close: true, stroke: (paint: rgb("#8a6a40"), thickness: 1.4pt))
  draw.line(P(136, 604), P(158, 594), P(176, 606), stroke: (paint: rgb("#8a6a40"), thickness: 1.4pt))
  draw.hobby(P(88, 626), P(130, 618), P(180, 630), stroke: (paint: rgb("#8a6a40"), thickness: 1.4pt))
  lab(144, 668, "B")

  // ================= 右列：上（大块，粗刻人/兽形） =================
  let r1 = ((430, 108), (448, 66), (486, 40), (540, 26), (600, 28), (650, 48), (686, 86),
    (700, 138), (694, 198), (676, 244), (642, 280), (590, 300), (530, 302), (486, 286),
    (458, 250), (440, 196), (428, 148))
  draw.line(..r1.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c9ae86"), stroke: ln)
  draw.line(P(464, 76), P(500, 50), P(556, 38), P(616, 44), P(656, 66), P(628, 92), P(572, 94),
    P(510, 98), P(478, 112), close: true, fill: rgb("#e2d0b0"), stroke: none)
  grain(440, 36, 694, 296, n: 80, col: rgb("#a68c64"))
  // 粗刻线：上部人形（圆头+躯干）
  draw.circle(P(524, 92), radius: 16 * u, fill: rgb("#d6c29c"), stroke: (paint: rgb("#7a6038"), thickness: 3pt))
  draw.line(P(520, 108), P(506, 156), P(490, 206), stroke: (paint: rgb("#7a6038"), thickness: 4pt))
  draw.line(P(528, 108), P(556, 150), P(566, 196), stroke: (paint: rgb("#7a6038"), thickness: 4pt))
  draw.line(P(538, 122), P(586, 146), P(616, 182), stroke: (paint: rgb("#7a6038"), thickness: 4pt))
  // 下部横向卷曲（兽/肢体）
  draw.hobby(P(476, 218), P(510, 190), P(552, 204), P(590, 228), P(624, 214), P(652, 230),
    P(630, 252), P(586, 260), P(538, 254), P(494, 254), P(472, 240), stroke: (paint: rgb("#7a6038"), thickness: 4pt))
  draw.line(P(560, 252), P(606, 280), P(640, 268), stroke: (paint: rgb("#7a6038"), thickness: 3.4pt))
  // 裂纹
  draw.line(P(640, 56), P(660, 120), P(648, 190), stroke: (paint: rgb("#6a5432"), thickness: 1.4pt))

  // ================= 右列：中（几何划纹残片） =================
  let r2 = ((476, 372), (496, 344), (536, 332), (586, 336), (624, 354), (640, 388),
    (636, 430), (612, 462), (568, 474), (518, 468), (488, 442), (472, 408))
  draw.line(..r2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c8b08a"), stroke: ln)
  draw.line(P(500, 360), P(536, 340), P(584, 344), P(616, 364), P(596, 386), P(544, 384), P(506, 396), close: true,
    fill: rgb("#e0cfae"), stroke: none)
  grain(482, 340, 634, 468, n: 50, col: rgb("#a48c66"))
  // 划纹：斜线方格/交叉
  for k in range(4) {
    draw.line(P(506 + k * 12, 386 + k * 8), P(552 + k * 12, 372 + k * 8), stroke: (paint: rgb("#7a6038"), thickness: 2pt))
    draw.line(P(512 + k * 10, 372 + k * 8), P(548 + k * 10, 388 + k * 8), stroke: (paint: rgb("#7a6038"), thickness: 1.6pt))
  }
  draw.hobby(P(504, 436), P(548, 420), P(606, 432), stroke: (paint: rgb("#7a6038"), thickness: 2pt))

  // ================= 右列：下（大三角划纹残片） =================
  let r3 = ((468, 568), (496, 536), (548, 524), (604, 530), (648, 554), (662, 598),
    (650, 650), (616, 692), (566, 710), (508, 702), (478, 668), (462, 616))
  draw.line(..r3.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c49a62"), stroke: ln)
  draw.line(P(500, 560), P(548, 538), P(604, 544), P(640, 566), P(612, 588), P(556, 580), P(506, 596), close: true,
    fill: rgb("#deb886"), stroke: none)
  grain(478, 530, 654, 704, n: 70, col: rgb("#986e3c"))
  // 大几何划纹：中央三角+两侧平行斜线
  draw.line(P(540, 626), P(586, 568), P(632, 632), close: true, stroke: (paint: rgb("#7a5228"), thickness: 3pt))
  for k in range(4) { draw.line(P(544 + k * 10, 628), P(586, 572 + k * 12), stroke: (paint: rgb("#7a5228"), thickness: 1.6pt)) }
  for k in range(4) {
    draw.line(P(500 + k * 10, 646), P(528 + k * 10, 592), stroke: (paint: rgb("#7a5228"), thickness: 2pt))
    draw.line(P(612 + k * 8, 650), P(640 + k * 8, 604), stroke: (paint: rgb("#7a5228"), thickness: 2pt))
  }
  draw.line(P(512, 672), P(600, 686), P(644, 662), stroke: (paint: rgb("#7a5228"), thickness: 2pt))

  // ================= 底部比例尺（左黑白、右红白） =================
  let sx0 = 118
  let sy = 728
  for k in range(8) {
    draw.rect(P(sx0 + k * 14, sy), P(sx0 + (k + 1) * 14, sy + 8),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f0f0f0") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.4pt))
  }
  let sx1 = 450
  for k in range(7) {
    draw.rect(P(sx1 + k * 18, sy), P(sx1 + (k + 1) * 18, sy + 8),
      fill: if calc.even(k) { rgb("#c03a3a") } else { rgb("#f4f4f4") }, stroke: (paint: rgb("#a02a2a"), thickness: 0.4pt))
  }
})
