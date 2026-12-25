// =====================================================================
// 图 10.54 —— 恰加赞比尔（Chogha Zanbil / Dur Untash）遗址地形图
// 原图：figures/fig_10.54.jpg（1000×757）
// 说明：遗址地形与建筑总平面：细灰线为等高线（1 m 间距，简化示意），
//       粗点划线为水渠（A–H）与内外城界墙；黑色方块/网格为神庙与建筑基址，
//       中央为塔庙（Ziggurat，实心黑方块带台阶白线）与 Ziggurat Precinct；
//       标注 DISTRICT 1–13、INNER CITY、OUTER CITY、各神庙、Grand Gate、
//       Nusku Sanctuary、Hydraulic Installation、Northwest Corner 等；
//       左下为图例（LARGE DRAIN / WATER CHANNEL / MECQUENEM EXCAVATIONS）与数据来源；
//       右下为罗盘（E/N/O/S）与 0–300 m 比例尺、署名与制图信息。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 757
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#141414")
#let soft = rgb("#9b9b9b")
#let contc = rgb("#c2c2c2")

// ---------- 等高线（扰动椭圆族） ----------
#let hill(cx, cy, rx, ry, n: 6, phase: 0, shrink: 0.82) = {
  for k in range(n) {
    let f = calc.pow(shrink, k)
    let pts = ()
    for i in range(36) {
      let a = i * 10deg
      let wob = 1 + 0.10 * calc.sin(3 * a + phase * 1deg) + 0.05 * calc.sin(5 * a + phase * 2deg)
      pts.push(P(cx + rx * f * wob * calc.cos(a), cy + ry * f * wob * calc.sin(a)))
    }
    draw.line(close: true, ..pts, stroke: (paint: contc, thickness: 0.38pt))
  }
}
// 等高线小折线（开阔坡面）
#let cline(pts, th: 0.38pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: contc, thickness: th))
}
// 粗点划线水渠
#let channel(pts, th: 2.2pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))),
    stroke: (paint: ink, thickness: th, dash: (9pt, 3pt, 2pt, 3pt)))
}
// 城界点划线
#let wallc(pts, th: 3.0pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))),
    stroke: (paint: ink, thickness: th, dash: (12pt, 4pt, 2.5pt, 4pt)))
}
// 建筑基址（黑色实块或细网格小块）
#let bldg(x0, y0, x1, y1, grid: false) = {
  if grid {
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e8e8e8"), stroke: (paint: ink, thickness: 0.8pt))
    let nx = calc.max(2, int((x1 - x0) / 6))
    let ny = calc.max(2, int((y1 - y0) / 6))
    for i in range(1, nx) {
      draw.line(P(x0 + i * (x1 - x0) / nx, y0), P(x0 + i * (x1 - x0) / nx, y1), stroke: (paint: ink, thickness: 0.6pt))
    }
    for j in range(1, ny) {
      draw.line(P(x0, y0 + j * (y1 - y0) / ny), P(x1, y0 + j * (y1 - y0) / ny), stroke: (paint: ink, thickness: 0.6pt))
    }
  } else {
    draw.rect(P(x0, y0), P(x1, y1), fill: ink, stroke: none)
  }
}
// 标签
#let pt(x, y, s, sz: 6.6pt, anchor: "center", style: "normal", weight: "regular") = {
  draw.content(P(x, y), text(size: sz, style: style, weight: weight)[#s], anchor: anchor)
}
// 区名字
#let dist(x, y, s) = {
  draw.content(P(x, y), text(size: 8.4pt, weight: "bold")[#s], anchor: "center")
}
// 水渠字母
#let chl(x, y, s) = {
  draw.content(P(x, y), text(size: 8.6pt, weight: "bold")[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 等高线（起伏山丘与坡面，简化） ====================
  hill(560, 62, 130, 38, n: 6, phase: 0.4)          // 北部山脊
  hill(120, 62, 100, 40, n: 6, phase: 1.6)          // 左上山丘
  hill(38, 320, 55, 90, n: 6, phase: 2.2)           // 左侧山丘
  hill(72, 640, 85, 55, n: 6, phase: 0.9)           // 左下山丘
  hill(950, 240, 62, 95, n: 6, phase: 1.1)          // 右侧山丘
  hill(905, 560, 85, 80, n: 6, phase: 2.6)          // 右下山丘
  hill(855, 112, 58, 44, n: 5, phase: 0.3)          // 右上山丘
  hill(640, 470, 55, 55, n: 4, phase: 1.9)          // 中右小丘
  hill(480, 590, 60, 40, n: 4, phase: 2.8)          // 中下小丘
  hill(720, 300, 34, 28, n: 3, phase: 0.7)          // 东部小丘
  hill(290, 180, 40, 28, n: 4, phase: 1.3)          // 西北小丘
  hill(700, 660, 70, 45, n: 4, phase: 0.5)          // 东南小丘
  hill(560, 700, 60, 30, n: 3, phase: 2.0)
  // 零散坡面等高线
  cline(((200, 120), (260, 100), (330, 96), (400, 108), (450, 128)))
  cline(((210, 135), (280, 118), (350, 116), (420, 128), (462, 150)))
  cline(((240, 160), (300, 146), (370, 146), (432, 158)))
  cline(((600, 90), (680, 84), (760, 96), (820, 124)))
  cline(((600, 108), (676, 102), (750, 114), (806, 140)))
  cline(((150, 430), (200, 410), (250, 410), (300, 430)))
  cline(((120, 470), (180, 452), (240, 456), (300, 480)))
  cline(((760, 360), (820, 350), (880, 360), (940, 390)))
  cline(((770, 400), (830, 392), (890, 404), (946, 434)))
  cline(((540, 480), (600, 470), (660, 480), (710, 505)))
  cline(((540, 520), (600, 512), (654, 520), (700, 540)))
  cline(((320, 640), (380, 620), (450, 624), (510, 650)))
  cline(((340, 690), (400, 672), (460, 678), (520, 700)))
  cline(((790, 620), (850, 610), (910, 626), (960, 650)))

  // ==================== 水渠（粗点划线） ====================
  channel(((512, 96), (540, 140), (574, 206), (620, 270), (672, 345), (720, 410), (770, 460), (820, 500), (868, 520)))
  channel(((216, 200), (204, 250), (196, 300), (190, 360), (188, 430), (186, 482), (140, 488), (80, 490), (30, 492)))
  channel(((546, 282), (524, 310), (512, 342), (516, 400), (512, 470), (520, 530), (504, 590), (492, 555), (480, 620), (478, 686)))
  channel(((262, 312), (272, 348), (276, 380), (258, 434), (262, 450)))
  channel(((432, 412), (432, 456), (434, 492)))
  channel(((360, 116), (410, 146), (448, 172), (478, 204)))
  // 支渠（细些的点划线）
  channel(((680, 430), (720, 480), (740, 530)), th: 1.4pt)
  channel(((600, 520), (640, 560), (660, 600)), th: 1.4pt)

  // ==================== 内城界墙与塔庙区 ====================
  wallc(((222, 206), (250, 201), (350, 200), (402, 200), (414, 210), (415, 290), (413, 380),
    (410, 432), (370, 438), (330, 442), (282, 438), (270, 380), (262, 330), (246, 280), (228, 246), (222, 206)))
  dist(342, 447, [内城])
  // 塔庙（Ziggurat）：实心黑方块 + 台阶白线
  draw.rect(P(344, 316), P(428, 384), fill: ink, stroke: (paint: ink, thickness: 0.8pt))
  // 台阶条纹（白线，四边等距）
  for k in range(1, 4) {
    let d = k * 6.5
    draw.rect(P(344 + d, 316 + d), P(428 - d, 384 - d), fill: none, stroke: (paint: white, thickness: 1.0pt))
  }
  draw.rect(P(344, 316), P(428, 384), fill: none, stroke: (paint: ink, thickness: 1.0pt))
  // 塔庙顶部小方块（神庙）
  draw.rect(P(376, 340), P(396, 360), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.rect(P(382, 346), P(390, 354), fill: ink, stroke: none)

  // ==================== 建筑基址（简化分布） ====================
  // 西北角（Northwest Corner）
  bldg(126, 168, 152, 186, grid: true)
  // Hishmitik 神庙
  bldg(315, 220, 355, 235, grid: true)
  // Nabu? 神庙
  bldg(485, 224, 518, 238, grid: true)
  // East Temple Complex
  bldg(495, 228, 575, 262, grid: true)
  bldg(502, 236, 528, 254, grid: false)
  // Napirisha 神庙
  bldg(350, 300, 366, 316, grid: true)
  // Ishnikarap 神庙群
  bldg(300, 322, 318, 364, grid: true)
  bldg(286, 366, 302, 384, grid: true)
  // Ziggurat Precinct 内小建筑
  bldg(428, 384, 444, 400, grid: true)
  // 东北建筑（District 2）
  bldg(720, 128, 768, 180, grid: true)
  bldg(756, 216, 790, 240, grid: true)
  // District 1 建筑（东北）
  bldg(888, 84, 930, 132, grid: true)
  bldg(904, 94, 928, 124, grid: false)
  bldg(944, 134, 964, 170, grid: true)
  bldg(947, 172, 966, 204, grid: true)
  // Grand Gate（东侧）
  bldg(886, 158, 902, 176, grid: true)
  // District 3 与 Nusku Sanctuary
  bldg(838, 366, 860, 384, grid: true)
  bldg(840, 390, 858, 408, grid: true)
  // Hydraulic Installation（西侧）
  bldg(86, 420, 112, 442, grid: true)
  bldg(66, 448, 88, 464, grid: true)
  // District 4 建筑
  bldg(586, 444, 612, 470, grid: true)
  bldg(600, 500, 626, 526, grid: true)
  // District 5 建筑
  bldg(352, 546, 380, 570, grid: true)
  // District 6 建筑（西南）
  bldg(116, 524, 144, 548, grid: true)
  bldg(60, 570, 88, 594, grid: true)
  // District 7 小建筑
  bldg(100, 350, 126, 374, grid: true)
  bldg(172, 402, 190, 422, grid: true)
  // District 8 小建筑
  bldg(220, 240, 240, 262, grid: true)
  // 中右零散
  bldg(640, 360, 660, 380, grid: true)
  bldg(600, 404, 622, 424, grid: true)
  bldg(720, 520, 744, 544, grid: true)
  bldg(560, 560, 580, 580, grid: true)
  // Mecquenem 探沟（虚线框，小）
  let mecq = ((182, 298, 210, 322), (112, 442, 150, 462), (760, 560, 806, 592), (820, 420, 864, 448), (432, 520, 470, 544))
  for (x0, y0, x1, y1) in mecq {
    draw.line(close: true, P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1),
      stroke: (paint: ink, thickness: 0.7pt, dash: (3pt, 2pt)))
  }

  // ==================== 大水渠（LARGE DRAIN，实心黑粗条） ====================
  draw.line(P(636, 392), P(694, 412), stroke: (paint: ink, thickness: 6pt))
  draw.line(P(608, 470), P(652, 484), stroke: (paint: ink, thickness: 6pt))
  draw.line(P(762, 474), P(792, 490), stroke: (paint: ink, thickness: 5pt))

  // ==================== 外城界（简化点划线段） ====================
  wallc(((28, 116), (120, 142), (200, 160)), th: 2.0pt)
  wallc(((820, 84), (900, 100), (954, 120)), th: 2.0pt)
  wallc(((330, 618), (500, 640), (660, 632), (820, 606), (900, 566)), th: 2.0pt)
  dist(675, 573, [外城])
  // 区域分界（细点划线）
  channel(((300, 270), (280, 330), (290, 420), (300, 480), (320, 560), (330, 618)), th: 1.2pt)
  channel(((600, 250), (640, 330), (660, 420), (650, 520), (660, 632)), th: 1.2pt)
  channel(((500, 500), (540, 560), (560, 632)), th: 1.2pt)
  channel(((180, 500), (240, 560), (300, 610)), th: 1.2pt)

  // ==================== 区号与地名 ====================
  dist(870, 158, [区 1])
  dist(690, 197, [区 2])
  dist(905, 365, [区 3])
  dist(598, 532, [区 4])
  dist(360, 588, [区 5])
  dist(112, 562, [区 6])
  dist(162, 380, [区 7])
  dist(186, 244, [区 8])
  dist(505, 178, [区 9])
  dist(432, 246, [区 10])
  dist(473, 419, [区 11])
  dist(266, 311, [区 12])
  dist(394, 310, [区 13])

  pt(168, 194, [西北 Corner])
  pt(333, 248, [希什米提克神庙])
  pt(333, 259, [与 Ruhurratir])
  pt(435, 226, [纳布神庙?])
  pt(507, 275, [东 神庙 建筑群])
  pt(333, 283, [神庙 的])
  pt(333, 294, [Napirisha])
  pt(318, 382, [Temples 的])
  pt(318, 394, [Ishnikarap])
  pt(318, 406, [与 Kiririša])
  pt(386, 407, [齐古拉特 Precinct])
  pt(918, 184, [大门])
  pt(800, 405, [Nusku Sanctuary])
  pt(110, 466, [Hydraulic Installation])

  // 水渠字母
  chl(574, 206, [A])
  chl(770, 460, [A])
  chl(196, 268, [B])
  chl(192, 432, [B])
  chl(512, 342, [C])
  chl(516, 474, [C])
  chl(276, 340, [D])
  chl(258, 434, [D])
  chl(504, 592, [E])
  chl(478, 686, [E])
  chl(420, 456, [F])
  chl(112, 485, [G])
  chl(438, 165, [H])

  // ==================== 标题 ====================
  pt(95, 32, [CHOGHA ZANBIL], sz: 11.5pt, weight: "regular")
  pt(95, 68, [地形图], sz: 9.6pt)
  pt(95, 88, [的  遗址], sz: 9.6pt)

  // ==================== 图例与数据来源（左下） ====================
  // LARGE DRAIN
  draw.line(close: true, P(24, 672), P(32, 676), P(24, 680), P(26, 676), fill: ink, stroke: none)
  pt(50, 676, [大 排水沟], anchor: "west", sz: 7.2pt)
  // WATER CHANNEL
  draw.line(P(18, 698), P(58, 698), stroke: (paint: ink, thickness: 2.0pt, dash: (6pt, 2pt, 1.6pt, 2pt)))
  pt(66, 698, [水渠], anchor: "west", sz: 7.2pt, weight: "bold")
  // MECQUENEM EXCAVATIONS
  draw.line(close: true, P(20, 712), P(58, 712), P(58, 728), P(20, 728),
    stroke: (paint: ink, thickness: 0.8pt, dash: (3pt, 2pt)))
  for i in range(3) {
    draw.line(P(22 + i * 8, 714), P(22 + i * 8, 726), stroke: (paint: soft, thickness: 0.5pt))
  }
  pt(66, 720, [MECQUENEM 发掘], anchor: "west", sz: 7.2pt)
  // 数据来源
  pt(14, 738, [Data Source], anchor: "west", sz: 5.6pt, weight: "bold")
  pt(14, 748, [地形图 与 建筑 据 R. Ghirshman, Tchogha Zanbil (Dur Untash),  齐古拉特 (Paris: P. Geuthner, 1966).], anchor: "west", sz: 5.6pt, style: "italic")

  // ==================== 罗盘（E/N/O/S）与比例尺 ====================
  // 十字斜向指针
  let ccx = 900
  let ccy = 655
  draw.line(P(ccx - 40, ccy + 28), P(ccx + 40, ccy - 28), stroke: (paint: ink, thickness: 2.0pt))
  draw.line(P(ccx - 38, ccy - 28), P(ccx + 38, ccy + 28), stroke: (paint: ink, thickness: 2.0pt))
  draw.circle(P(ccx, ccy), radius: 3 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  pt(ccx - 46, ccy - 30, [E], sz: 7.6pt)
  pt(ccx + 46, ccy - 34, [N], sz: 7.6pt)
  pt(ccx - 46, ccy + 34, [O], sz: 7.6pt)
  pt(ccx + 44, ccy + 36, [S], sz: 7.6pt)
  // 制图信息
  pt(830, 683, [平面图 的  城, campagne 1962, J. Letellier.], anchor: "west", sz: 4.8pt)
  // 比例尺
  let sx = 838
  let sy = 706
  draw.line(P(sx, sy), P(sx + 112, sy), stroke: (paint: ink, thickness: 2.6pt))
  for (dx, lb) in ((0, "0"), (25, "50"), (50, "100"), (100, "200"), (112, "300 m")) {
    draw.line(P(sx + dx, sy - 4), P(sx + dx, sy + 4), stroke: (paint: ink, thickness: 0.8pt))
    pt(sx + dx, sy - 10, lb, sz: 5.6pt)
  }
  pt(985, 722, [Jean Perrot], anchor: "east", sz: 7.2pt, style: "italic")
})
