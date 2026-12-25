// =====================================================================
// 图 11.10 —— 某遗址发掘区平面图（BB I–X，含上院/下院、阶梯与泥砖墙）
// 原图：figures/fig_11.10.jpg（639×757）
// 说明：底图为 50 m 方格网（列号 21–33，行号 P–DD），黑色粗线为泥砖墙
//       （Mudbrick Wall），灰色块为台/长凳（Bench），点划线为发掘区边界。
//       标注 BB I West / BB I East / BB II / BB III / BB IV / BB IV East /
//       BB IV–V / BB V / BB VI North / BB VI South / BB VII / BB VII East /
//       BB VIII / BB IX / BB X、Lower Court Gate、Upper Court、Lower Court、Stairs；
//       右下为图例（Mudbrick Wall / Bench）、0–20 m 比例尺与指北针。
//       墙体按原图逐段量取近似绘制（简化平面示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 639
#let H = 757
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let gray = rgb("#8a8a8a")
#let soft = rgb("#666666")

// 泥砖墙（粗黑线）
#let wl(x0, y0, x1, y1, th: 3.0pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: th))
}
// 墙段列表（一组折线）
#let wpath(pts, th: 3.0pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: th, join: "round"))
}
// 灰色台/凳
#let bench(pts) = {
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))), fill: gray, stroke: none)
}
// 虚线边界
#let dline(pts, th: 0.8pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: soft, thickness: th, dash: (4pt, 2.5pt)))
}
// 标签
#let t(x, y, s, sz: 8.4pt, anchor: "center") = {
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}
// 带白色衬底的标签（压在墙线/灰块上时使用）
#let tb(x, y, s, w: 56, sz: 8.4pt, anchor: "center") = {
  let x0 = if anchor == "west" { x - 2 } else { x - w / 2 }
  let x1 = if anchor == "west" { x + w - 2 } else { x + w / 2 }
  draw.rect(P(x0, y - 6.5), P(x1, y + 6.5), fill: white, stroke: none)
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 方格网与行列号 ====================
  let x0 = 20
  let y0 = 26
  let cx = 50
  let cy = 49.6
  // 网格点（每 25 px 一个小点）
  for j in range(0, 29) {
    for i in range(0, 25) {
      draw.circle(P(x0 + i * 25, y0 + j * 24.8), radius: 0.9 * L, fill: rgb("#9a9a9a"), stroke: none)
    }
  }
  // 列号 21–33
  for i in range(0, 13) {
    t(x0 + i * cx, 12, str(21 + i), sz: 7.4pt)
    t(x0 + i * cx, 742, str(21 + i), sz: 7.4pt)
  }
  // 行号 P–DD
  let rows = ("P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z", "AA", "BB", "CC", "DD")
  for (j, s) in rows.enumerate() {
    t(10, y0 + j * cy, s, sz: 7.4pt)
    t(630, y0 + j * cy, s, sz: 7.4pt)
  }

  // ==================== 虚线发掘区边界 ====================
  dline(((20, 160), (95, 160), (95, 205), (130, 205), (130, 300)))
  dline(((20, 105), (100, 60), (110, 30)))
  dline(((150, 180), (280, 180), (280, 155)))
  dline(((155, 310), (155, 430), (185, 455)))
  dline(((285, 360), (285, 455), (250, 470), (250, 520)))
  dline(((230, 500), (290, 560), (360, 600), (480, 620), (560, 560), (610, 480)))
  dline(((345, 250), (355, 300), (360, 340)))
  dline(((505, 410), (565, 420), (600, 455)))
  dline(((480, 390), (540, 330)))
  dline(((330, 460), (400, 455), (470, 460)))

  // ==================== 上部：BB III 与 BB VIII ====================
  // BB III 房间群
  wpath(((118, 38), (118, 82), (152, 82), (152, 54), (118, 54)))
  wl(118, 38, 152, 38)
  wpath(((140, 54), (140, 72), (172, 72), (172, 54), (232, 54), (232, 92), (252, 92), (252, 120)))
  wpath(((210, 72), (210, 110), (236, 110), (236, 146)))
  wpath(((160, 100), (160, 142), (190, 142), (190, 100), (160, 100)))
  wpath(((160, 146), (160, 166), (228, 166), (228, 142)))
  wl(206, 72, 206, 120)
  wl(232, 110, 252, 110)
  wl(190, 142, 210, 142)
  // 虚线围合（BB VIII 上部）
  dline(((252, 92), (278, 92), (278, 130), (252, 130)))
  dline(((160, 166), (160, 190), (215, 190)))
  // 墙内细部（黑块/小室）
  draw.rect(P(122, 42), P(136, 50), fill: ink, stroke: none)
  draw.rect(P(196, 60), P(204, 68), fill: ink, stroke: none)
  t(86, 42, [BB III], sz: 8.4pt)
  t(283, 106, [BB VIII], sz: 8.4pt)

  // ==================== BB VII East 与 BB VII ====================
  wpath(((106, 208), (106, 250), (140, 250), (140, 226), (158, 226)))
  wl(140, 208, 106, 208)
  wl(140, 208, 140, 226)
  t(112, 216, [BB VII 东], sz: 8.0pt)
  // BB VII 竖向长条建筑
  wl(76, 246, 76, 392, th: 3.4pt)
  wl(105, 236, 105, 400, th: 3.4pt)
  for yy in (252, 280, 308, 336, 364, 384) {
    wl(76, yy, 105, yy, th: 2.4pt)
  }
  wl(84, 262, 96, 262, th: 2.0pt)
  wl(84, 320, 96, 320, th: 2.0pt)
  wl(76, 246, 90, 246, th: 2.4pt)
  t(33, 254, [BB VII], sz: 8.4pt)

  // ==================== BB VI North / BB VI South ====================
  dline(((140, 312), (172, 312), (172, 352), (140, 352), (140, 312)))
  dline(((140, 380), (172, 380), (172, 440), (140, 440), (140, 380)))
  wl(146, 320, 146, 346, th: 2.0pt)
  wl(146, 332, 160, 332, th: 2.0pt)
  wl(150, 392, 150, 430, th: 2.0pt)
  wl(150, 410, 164, 410, th: 2.0pt)
  tb(172, 330, [BB VI 北], w: 62, sz: 8.0pt, anchor: "west")
  tb(170, 388, [BB VI 南], w: 62, sz: 8.0pt, anchor: "west")

  // ==================== 中部偏右：BB IV 群 ====================
  wpath(((390, 270), (390, 352), (442, 352)))
  wpath(((390, 270), (432, 270), (432, 302)))
  wl(412, 286, 412, 332, th: 2.6pt)
  wl(432, 302, 452, 302)
  wl(452, 302, 452, 362)
  wl(412, 322, 452, 322, th: 2.4pt)
  wl(372, 300, 390, 300)
  wl(390, 316, 412, 316, th: 2.4pt)
  wpath(((455, 316), (540, 316), (540, 342), (482, 342), (482, 372), (540, 372)))
  wl(540, 344, 560, 344)
  wl(484, 342, 484, 360, th: 2.2pt)
  wl(520, 316, 520, 340, th: 2.2pt)
  tb(418, 259, [BB IV], w: 42, sz: 8.4pt)
  t(530, 300, [BB IV 东], sz: 8.0pt)
  t(588, 356, [BB IV-V], sz: 8.0pt)

  // ==================== 右：BB V ====================
  wpath(((566, 376), (566, 456), (618, 456), (618, 376), (566, 376)))
  for yy in (400, 424, 444) {
    wl(566, yy, 618, yy, th: 2.2pt)
  }
  wl(592, 376, 592, 400, th: 2.2pt)
  wl(580, 424, 580, 456, th: 2.2pt)
  draw.rect(P(598, 380), P(612, 394), fill: ink, stroke: none)
  tb(602, 392, [BB V], w: 34, sz: 8.0pt)
  // 右下零散墙线
  wl(590, 458, 610, 470, th: 2.0pt)
  wl(540, 420, 566, 420, th: 2.2pt)
  wl(545, 440, 545, 480, th: 2.2pt)
  wl(520, 390, 520, 432, th: 2.2pt)
  wl(520, 415, 550, 415, th: 2.2pt)

  // ==================== 院区：Lower Court Gate / Upper Court / Lower Court ====================
  // 灰色坡道/门道（Lower Court Gate）
  bench(((310, 362), (342, 354), (352, 396), (330, 416), (306, 406)))
  tb(300, 384, [下 庭院 门], w: 68, sz: 7.4pt)
  // Upper Court 围垣
  wpath(((286, 390), (286, 456), (302, 456)))
  wl(286, 390, 292, 390)
  wl(284, 414, 300, 414, th: 2.2pt)
  wl(284, 440, 300, 440, th: 2.2pt)
  tb(325, 424, [上 庭院], w: 60, sz: 8.0pt)
  // Lower Court
  tb(445, 425, [下 庭院], w: 62, sz: 8.0pt)
  // 灰色台（Lower Court 东侧）
  bench(((455, 405), (520, 398), (522, 446), (458, 450)))
  for i in range(5) {
    draw.line(P(462 + i * 12, 404), P(462 + i * 12, 447), stroke: (paint: rgb("#6f6f6f"), thickness: 0.5pt))
  }

  // ==================== BB I East / BB I West / Stairs ====================
  wpath(((296, 470), (342, 470), (342, 500), (296, 500)))
  wl(312, 470, 312, 500, th: 2.2pt)
  wl(326, 470, 326, 500, th: 2.2pt)
  wl(342, 500, 342, 520)
  wl(310, 500, 310, 520)
  tb(325, 464, [BB I 东], w: 50, sz: 8.0pt)
  // BB I West：长条房间与灰块
  wpath(((232, 494), (272, 494), (272, 530), (232, 530), (232, 494)))
  wl(252, 494, 252, 530, th: 2.2pt)
  draw.rect(P(236, 500), P(248, 510), fill: ink, stroke: none)
  draw.rect(P(256, 500), P(268, 510), fill: ink, stroke: none)
  bench(((248, 514), (272, 514), (272, 528), (248, 528)))
  wl(272, 530, 290, 530)
  wl(290, 514, 290, 548)
  wl(244, 540, 290, 540, th: 2.2pt)
  wl(232, 510, 232, 542, th: 2.2pt)
  // 阶梯（Stairs）
  for i in range(4) {
    wl(276 + i * 4, 544, 292 + i * 4, 544, th: 1.6pt)
  }
  tb(220, 490, [BB I 西], w: 52, sz: 8.0pt)
  tb(296, 548, [台阶], w: 34, sz: 7.0pt, anchor: "west")
  // 测试沟（点线）
  dline(((260, 520), (250, 560), (270, 600)))
  dline(((300, 550), (350, 560), (400, 570)))

  // ==================== BB IX / BB X ====================
  wpath(((242, 566), (242, 604), (302, 604)))
  wl(242, 566, 302, 566)
  wl(262, 566, 262, 590, th: 2.2pt)
  wl(262, 590, 300, 590, th: 2.2pt)
  wl(276, 590, 276, 604, th: 2.2pt)
  wl(300, 566, 300, 604)
  wl(300, 604, 330, 604, th: 2.4pt)
  draw.rect(P(246, 592), P(258, 602), fill: ink, stroke: none)
  bench(((264, 594), (296, 594), (296, 602), (264, 602)))
  tb(258, 560, [BB IX], w: 36, sz: 8.0pt, anchor: "west")
  tb(258, 588, [BB X], w: 32, sz: 8.0pt, anchor: "west")

  // ==================== BB II（最大建筑群） ====================
  // 外围墙
  wpath(((370, 470), (370, 640), (450, 640), (450, 612), (500, 612), (500, 520), (470, 520), (470, 470), (370, 470)))
  // 内部隔墙
  wpath(((396, 500), (396, 562), (442, 562), (442, 500), (396, 500)))
  wl(420, 494, 420, 514, th: 2.2pt)
  wl(420, 520, 420, 562, th: 2.2pt)
  wl(450, 530, 498, 530, th: 2.2pt)
  wl(450, 560, 498, 560, th: 2.2pt)
  wl(450, 590, 498, 590, th: 2.2pt)
  wl(405, 576, 405, 610, th: 2.2pt)
  wl(430, 580, 450, 580, th: 2.2pt)
  wl(430, 580, 430, 610, th: 2.2pt)
  wl(474, 530, 474, 588, th: 2.2pt)
  wl(370, 556, 396, 556, th: 2.2pt)
  wl(370, 600, 396, 600, th: 2.2pt)
  // 灰台
  bench(((400, 520), (418, 520), (418, 540), (400, 540)))
  bench(((430, 578), (462, 578), (462, 606), (430, 606)))
  bench(((390, 606), (438, 606), (438, 626), (390, 626)))
  bench(((452, 564), (496, 564), (496, 584), (452, 584)))
  // 小黑块（灶/柱）
  for (x, y) in ((382, 480), (462, 482), (480, 540), (460, 600), (385, 620)) {
    draw.rect(P(x - 3, y - 3), P(x + 3, y + 3), fill: ink, stroke: none)
  }
  tb(430, 556, [BB II], w: 40, sz: 8.6pt)

  // 其他灰台（周边）
  bench(((168, 566), (200, 566), (200, 584), (168, 584)))
  bench(((300, 502), (332, 502), (332, 520), (300, 520)))
  bench(((590, 456), (610, 456), (610, 468), (590, 468)))
  bench(((350, 570), (380, 570), (380, 590), (350, 590)))

  // ==================== 图例、比例尺、指北针 ====================
  // 图例
  draw.rect(P(455, 700), P(467, 712), fill: ink, stroke: ink)
  t(472, 705, [泥砖墙], sz: 7.0pt, anchor: "west")
  draw.rect(P(455, 716), P(467, 728), fill: gray, stroke: none)
  t(472, 721, [台], sz: 7.0pt, anchor: "west")
  // 比例尺 0 2 10 20M
  let bx = 455
  let sy = 740
  draw.line(P(bx, sy), P(bx + 90, sy), stroke: (paint: ink, thickness: 2.4pt))
  for (dx, lb) in ((0, "0"), (9, "2"), (45, "10"), (90, "20M")) {
    draw.line(P(bx + dx, sy - 4), P(bx + dx, sy + 4), stroke: (paint: ink, thickness: 0.9pt))
    t(bx + dx, sy + 10, lb, sz: 6.0pt)
  }
  // 指北针
  t(598, 718, "N", sz: 9.0pt)
  draw.line(close: true, P(598, 726), P(606, 744), P(598, 740), fill: black, stroke: none)
  draw.line(close: true, P(598, 726), P(590, 744), P(598, 740), fill: white, stroke: (paint: ink, thickness: 0.6pt))
})
