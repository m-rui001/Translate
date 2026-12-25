// =====================================================================
// 图 6.76 —— 彩陶与刻纹陶器组合（杯、碗、罐，含同心圆/折线/方格纹）
// 原图：figures/fig_6.76.jpg（829×381）
// 说明：每件器物左半为外壁纹样（灰底白纹或白底黑纹），右半为器形轮廓；
//       纹样按原图位置简化重绘，右下角为黑白相间比例尺（无数字标注）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 829
#let H = 381
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#9a9a9a")
#let lgray = rgb("#d6d6d6")
#let ln = (paint: ink, thickness: 0.7pt)
#let thin = (paint: ink, thickness: 0.45pt)

// 水平线填充
#let hlines(x1, x2, y1, y2, n, col: ink, th: 0.6pt) = {
  for k in range(0, n) {
    let y = y1 + (y2 - y1) * (k + 0.5) / n
    draw.line(P(x1, y), P(x2, y), stroke: (paint: col, thickness: th))
  }
}
// 斜线填充
#let slashes(x1, x2, y1, y2, n, dir: 1, col: ink) = {
  for k in range(0, n) {
    let x = x1 + (x2 - x1) * (k + 0.5) / n
    let dx = 7 * dir
    draw.line(P(x - dx, y2), P(x + dx, y1), stroke: (paint: col, thickness: 0.6pt))
  }
}
// 白色圆点/同心圆
#let dots(x1, x2, y1, y2, nx, ny, r, fillc: white, strokec: none) = {
  for i in range(0, nx) {
    for j in range(0, ny) {
      let cx = x1 + (x2 - x1) * (i + 0.5) / nx
      let cy = y1 + (y2 - y1) * (j + 0.5) / ny
      if strokec == none {
        draw.circle(P(cx, cy), radius: r * u, fill: fillc, stroke: none)
      } else {
        draw.circle(P(cx, cy), radius: r * u, stroke: (paint: strokec, thickness: 1.6pt))
      }
    }
  }
}
// 格子纹
#let checks(x1, x2, y1, y2, nx, ny) = {
  for i in range(0, nx) {
    for j in range(0, ny) {
      if calc.rem(i + j, 2) == 0 {
        draw.rect(P(x1 + (x2 - x1) * i / nx, y1 + (y2 - y1) * j / ny),
          P(x1 + (x2 - x1) * (i + 1) / nx, y1 + (y2 - y1) * (j + 1) / ny), fill: ink, stroke: none)
      }
    }
  }
}
// 同心圆纹
#let ring(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: (paint: rgb("#444444"), thickness: 3.2pt))
  draw.circle(P(cx, cy), radius: r * 0.45 * u, stroke: (paint: rgb("#444444"), thickness: 3.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1 左上：灰底白点杯 =================
  draw.line(P(28, 6), P(86, 6), P(74, 62), P(40, 62), close: true, stroke: ln)
  // 左半灰底
  draw.line(P(30, 7), P(57, 7), P(57, 61), P(41, 61), close: true, fill: gray, stroke: none)
  dots(38, 56, 26, 44, 3, 2, 5, fillc: white)
  draw.line(P(36, 20), P(58, 20), stroke: (paint: white, thickness: 2pt))
  draw.line(P(57, 7), P(57, 61), stroke: ln)

  // ================= 2 上中：斜纹碗 =================
  draw.line(P(162, 4), P(270, 4), P(240, 44), P(224, 52), P(212, 62), P(204, 62), P(192, 46), close: true, stroke: ln)
  draw.line(P(164, 6), P(214, 6), P(210, 26), P(186, 26), close: true, fill: gray, stroke: none)
  for k in range(0, 7) {
    draw.line(P(168 + k * 7, 22), P(180 + k * 7, 8), stroke: (paint: white, thickness: 2.4pt))
  }

  // ================= 3 上中右：折线纹杯 =================
  draw.line(P(314, 8), P(420, 8), P(420, 24), P(396, 62), P(386, 110), P(356, 110), P(340, 60), close: true, stroke: ln)
  draw.line(P(316, 10), P(366, 10), P(366, 32), P(316, 32), close: true, fill: gray, stroke: none)
  for k in range(0, 4) {
    draw.line(P(370 + k * 10, 34), P(380 + k * 10, 60), stroke: (paint: rgb("#555555"), thickness: 3pt))
  }
  draw.line(P(336, 40), P(360, 40), stroke: ln)
  draw.line(P(342, 50), P(354, 50), stroke: ln)

  // ================= 4 高杯：横带纹 =================
  draw.line(P(452, 6), P(548, 6), P(536, 46), P(508, 136), P(498, 140), P(488, 140), P(474, 52), close: true, stroke: ln)
  draw.line(P(454, 8), P(500, 8), P(490, 140), P(476, 52), close: true, fill: gray, stroke: none)
  // 白/黑横带
  for (ya, yb, nn) in ((16, 30, 4), (36, 50, 4), (56, 68, 3), (82, 92, 2), (100, 112, 3)) {
    hlines(456, 500, ya, yb, nn, col: white, th: 2.2pt)
  }
  for (ya, yb) in ((32, 46), (52, 62), (96, 104)) {
    hlines(476, 510, ya, yb, 2, col: rgb("#333333"), th: 1.6pt)
  }
  draw.line(P(480, 112), P(505, 112), stroke: ln)
  draw.line(P(484, 120), P(502, 120), stroke: ln)

  // ================= 5 漏斗座深碗（网格纹） =================
  draw.line(P(575, 8), P(676, 8), P(672, 52), P(660, 80), P(620, 88), P(576, 34), close: true, stroke: ln)
  draw.line(P(577, 10), P(622, 10), P(622, 78), P(577, 34), close: true, fill: gray, stroke: none)
  // 左半白底黑折线/网格
  for k in range(0, 6) {
    let y = 40 + k * 7
    draw.line(P(584, y), P(618, y), stroke: (paint: ink, thickness: 1.2pt))
    draw.line(P(588 + k * 4, y), P(604 + k * 4, y + 8), stroke: ln)
  }
  // 细长底座
  draw.line(P(624, 88), P(630, 134), P(654, 134), P(660, 88), stroke: ln)
  draw.line(P(632, 134), P(634, 140), P(652, 140), stroke: ln)
  draw.line(P(578, 34), P(620, 40), stroke: ln)

  // ================= 6 右上：直筒罐 =================
  draw.line(P(700, 18), P(814, 18), P(800, 150), P(760, 154), P(716, 150), close: true, stroke: ln)
  draw.line(P(702, 20), P(760, 20), P(760, 150), P(718, 148), close: true, fill: white, stroke: none)
  // 上下两条棋盘带
  for (ya, yb) in ((26, 42), (128, 142)) {
    draw.rect(P(702, ya), P(800 - (ya - 20) * 0.3, yb), fill: white, stroke: ln)
    checks(704, 794 - (ya - 20) * 0.3, ya + 1, yb - 1, 9, 2)
  }
  draw.line(P(702, 58), P(800, 58), stroke: ln)
  draw.line(P(702, 74), P(788, 74), stroke: ln)

  // ================= 7 左中：菱形纹浅碗 =================
  draw.line(P(12, 104), P(117, 104), P(108, 132), P(96, 146), P(34, 146), P(22, 130), close: true, stroke: ln)
  // 左侧黑菱形
  draw.line(P(24, 106), P(42, 106), P(46, 120), P(34, 130), P(22, 120), close: true, fill: ink, stroke: none)
  draw.line(P(30, 110), P(38, 110), P(34, 122), close: true, fill: white, stroke: none)
  draw.line(P(50, 118), P(62, 108), P(68, 120), P(56, 130), close: true, stroke: ln)

  // ================= 8 左侧小杯（三角纹） =================
  draw.line(P(22, 154), P(88, 154), P(84, 176), P(78, 190), P(42, 192), P(28, 176), close: true, stroke: ln)
  for k in range(0, 4) {
    draw.line(P(28 + k * 14, 160), P(34 + k * 14, 180), P(40 + k * 14, 160), stroke: (paint: ink, thickness: 1.4pt))
  }
  draw.line(P(26, 172), P(80, 172), stroke: ln)

  // ================= 9 左侧盘（A 形纹） =================
  draw.line(P(10, 208), P(106, 208), P(98, 226), P(86, 238), P(28, 238), P(16, 226), close: true, stroke: ln)
  draw.line(P(22, 218), P(44, 218), P(36, 230), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(32, 218), P(32, 232), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(40, 220), P(48, 232), stroke: (paint: ink, thickness: 1.8pt))

  // ================= 10 左侧方格纹盘 =================
  draw.line(P(10, 254), P(112, 254), P(106, 276), P(94, 292), P(30, 292), P(16, 276), close: true, stroke: ln)
  draw.rect(P(24, 262), P(56, 282), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(32, 262), P(40, 272), P(48, 262), stroke: ln)
  draw.line(P(40, 272), P(40, 282), stroke: ln)
  draw.line(P(24, 272), P(56, 272), stroke: ln)

  // ================= 11 左下圆纹碗 =================
  draw.line(P(10, 310), P(112, 310), P(104, 340), P(88, 360), P(36, 360), P(18, 338), close: true, stroke: ln)
  draw.circle(P(30, 326), radius: 9 * u, stroke: (paint: ink, thickness: 2pt))
  draw.circle(P(30, 326), radius: 4 * u, stroke: (paint: ink, thickness: 2pt))
  draw.line(P(48, 330), P(72, 314), P(78, 338), P(52, 348), close: true, stroke: (paint: ink, thickness: 1.6pt))
  for k in range(0, 4) {
    draw.line(P(54 + k * 6, 336), P(70 + k * 6, 322), stroke: ln)
  }

  // ================= 12 中左：梯纹小杯 =================
  draw.line(P(76, 152), P(112, 152), P(114, 174), P(112, 200), P(80, 200), P(74, 174), close: true, stroke: ln)
  for (ya, yb) in ((160, 168), (174, 182), (186, 194)) {
    draw.rect(P(77, ya), P(113, yb), fill: white, stroke: ln)
    for k in range(0, 5) {
      draw.line(P(79 + k * 7, ya + 1), P(79 + k * 7, yb - 1), stroke: (paint: ink, thickness: 1.2pt))
    }
  }

  // ================= 13 中：同心圆碗 =================
  draw.line(P(310, 138), P(430, 138), P(420, 212), P(406, 232), P(390, 236), P(378, 214), P(358, 152), close: true, stroke: ln)
  draw.line(P(312, 140), P(366, 140), P(376, 232), P(358, 152), close: true, fill: gray, stroke: none)
  ring(332, 158, 13)
  ring(348, 182, 13)
  ring(332, 208, 11)
  draw.line(P(366, 140), P(376, 232), stroke: ln)
  // 内壁小弧
  draw.line(P(368, 146), P(382, 160), stroke: ln)

  // ================= 14 大深腹杯（折线纹） =================
  draw.line(P(160, 198), P(292, 198), P(274, 342), P(256, 360), P(236, 364), P(216, 360), P(196, 344), P(174, 250), close: true, stroke: ln)
  // 上灰带
  draw.line(P(162, 200), P(232, 200), P(210, 232), P(172, 228), close: true, fill: gray, stroke: none)
  // 中折线灰带（粗线）
  let zig = ((172, 270), (188, 242), (202, 276), (218, 244), (232, 276), (246, 246), (262, 270))
  draw.line(..zig.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#8a8a8a"), thickness: 10pt))
  draw.line(P(178, 300), P(268, 298), stroke: (paint: rgb("#8a8a8a"), thickness: 8pt))
  draw.line(P(190, 326), P(256, 326), stroke: (paint: rgb("#8a8a8a"), thickness: 8pt))
  draw.line(P(236, 198), P(236, 362), stroke: ln)

  // ================= 15 中下：带圈纹小杯 =================
  draw.line(P(310, 266), P(382, 266), P(376, 300), P(370, 322), P(352, 332), P(348, 340), P(316, 340), P(312, 330), P(318, 306), close: true, stroke: ln)
  draw.line(P(312, 268), P(346, 268), P(338, 312), P(316, 310), close: true, fill: gray, stroke: none)
  ring(326, 286, 10)
  draw.line(P(346, 268), P(338, 336), stroke: ln)

  // ================= 16 大圆腹钵（大圆圈纹） =================
  draw.line(P(454, 196), P(602, 196), P(604, 240), P(592, 310), P(568, 330), P(520, 334), P(482, 322), P(460, 290), P(450, 234), close: true, stroke: ln)
  // 左半灰底纹样
  draw.line(P(454, 198), P(530, 198), P(530, 332), P(482, 322), P(460, 290), P(450, 234), close: true, fill: gray, stroke: none)
  ring(472, 218, 16)
  ring(512, 218, 16)
  ring(486, 282, 16)
  ring(520, 286, 15)
  // 右半轮廓内弧
  draw.line(P(530, 198), P(530, 332), stroke: ln)
  draw.line(P(554, 202), P(554, 326), stroke: ln)
  draw.line(P(578, 202), P(576, 314), stroke: ln)
  draw.line(P(540, 316), P(568, 314), stroke: thin)

  // ================= 17 右下：螺旋纹杯 =================
  draw.line(P(648, 228), P(738, 228), P(730, 270), P(710, 290), P(692, 300), P(688, 306), P(660, 306), P(656, 292), P(674, 262), close: true, stroke: ln)
  draw.line(P(650, 230), P(700, 230), P(692, 288), P(656, 288), close: true, fill: gray, stroke: none)
  // 螺旋
  let sp = ()
  for k in range(0, 20) {
    let a = k * 0.7
    let r = 2 + k * 0.55
    sp.push(P(676 + r * calc.cos(a), 260 + r * calc.sin(a)))
  }
  draw.line(..sp, stroke: (paint: white, thickness: 2.4pt))
  // 杯足
  draw.line(P(660, 306), P(666, 316), P(680, 316), P(688, 306), stroke: ln)
  draw.line(P(700, 230), P(692, 300), stroke: ln)

  // ================= 18 右下：黑白棋盘格（比例尺/纹样块） =================
  draw.rect(P(762, 232), P(802, 258), fill: white, stroke: ln)
  checks(762, 802, 232, 258, 4, 2)
})