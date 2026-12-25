// =====================================================================
// 图 11.110 —— 帕萨尔加德：显示主要古迹的遗址平面图
// 原图：figures/fig_11.110.jpg（659×757）
// 说明：底图为围绕 Tall-i Takht 的山脊等高线（闭合圈）与几何形园圃/水渠轮廓；
//       标注：Stone plinths ('altars')、Tower、Buildings、Outer Fortification、
//       Tall-i Takht-i Sulaiman、To Pulvar river、Zendan-i Sulaiman、
//       Stone building (not excavated)、Palace P、Stone Channels、
//       Ancient canal or water reservoir?、Central Garden、Main circulation?、
//       Pool with stone embankment (not excavated)、Palace S、Bridge、
//       Built area (no remains)、Gate R、Entrance、Medieval Caravanserai、
//       Tomb of Cyrus、Modern Village、Bulaghi valley 1.5 km；
//       底部 0–1 000 m 比例尺，右下角指北针。
//       等高线与遗迹轮廓为简化示意（按原图位置量取近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 659
#let H = 757
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#161616")
#let grey = rgb("#8f8f8f")
#let lgrey = rgb("#b4b4b4")

// 不规则闭合轮廓（确定性扰动，用于自然等高线/边界）
#let blob(cx, cy, rx, ry, k: 16, seed: 0) = {
  let pts = ()
  for i in range(k) {
    let a = 2 * calc.pi * i / k
    let r = 1 + 0.08 * calc.sin(3 * a + seed) + 0.05 * calc.sin(5 * a + 2.1 * seed)
    pts.push(P(cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a)))
  }
  pts
}

// 丘陵等高线：同心闭合圈（自外向内收缩）
#let hill(cx, cy, rx, ry, rings: 4, seed: 1, col: lgrey) = {
  for j in range(rings) {
    let f = 1 - j * 0.22
    draw.line(close: true, ..blob(cx, cy, rx * f, ry * f, k: 18, seed: seed + j * 0.8), stroke: (paint: col, thickness: 0.45pt))
  }
}

// 折线/线段
#let pl(pts, th: 0.8pt, col: ink, close: false) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if close { draw.line(close: true, ..arr, stroke: (paint: col, thickness: th)) }
  else { draw.line(..arr, stroke: (paint: col, thickness: th, join: "round")) }
}
#let seg(x0, y0, x1, y1, th: 0.6pt, col: ink) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: th))
}

// 矩形（左上/右下像素坐标）
#let box(x0, y0, x1, y1, th: 0.8pt, col: ink, fill: none, dash: none) = {
  if dash == none { draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: th), fill: fill) }
  else { draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: th, dash: dash), fill: fill) }
}

// 文字（可选白色衬底）
#let t(x, y, s, sz: 6.6pt, anchor: "center", bg: 0, rot: 0deg, col: ink, style: "normal") = {
  if bg > 0 {
    draw.rect(P(x - bg, y - 4.5), P(x + bg, y + 4.5), fill: white, stroke: none)
  }
  let body = text(size: sz, fill: col, style: style)[#s]
  if rot == 0deg { draw.content(P(x, y), body, anchor: anchor) }
  else { draw.content(P(x, y), rotate(rot, reflow: true, body), anchor: anchor) }
}

// 斜向文字（沿给定屏幕角度，y 向下时负角表示向右上倾斜）
#let tl(x, y, s, sz: 6.2pt, ang: -45deg, bg: 0) = { t(x, y, s, sz: sz, bg: bg, rot: ang) }

// 指北针（右下）
#let north(x, y) = {
  draw.line(P(x, y - 26), P(x, y + 14), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(x, y - 26), P(x - 6, y - 10), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(x, y - 26), P(x + 6, y - 10), stroke: (paint: ink, thickness: 0.8pt))
  t(x, y - 34, "N", sz: 7pt)
}

#context canvas({
  // 白色满幅底板（固定包围盒）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 山脊等高线（北部—东部大片） ============
  // 外围大轮廓（山脊整体）
  for (cx, cy, rx, ry, rings, sd) in (
    (270, 150, 95, 62, 5, 1.1),
    (385, 170, 80, 58, 5, 2.7),
    (475, 140, 70, 50, 4, 3.6),
    (560, 120, 62, 45, 4, 4.9),
    (620, 160, 46, 40, 3, 6.2),
    (320, 245, 55, 42, 4, 7.8),
    (220, 235, 46, 30, 3, 8.4),
    (420, 255, 46, 30, 3, 9.1),
  ) {
    hill(cx, cy, rx, ry, rings: rings, seed: sd)
  }
  // Tall-i Takht 台地等高线（更密、更深）
  for j in range(5) {
    let f = 1 - j * 0.18
    draw.line(close: true, ..blob(520, 232, 62 * f, 46 * f, k: 20, seed: 10.2 + j * 0.6), stroke: (paint: grey, thickness: 0.55pt))
  }
  // 中部零散小丘
  for (cx, cy, rx, ry, sd) in ((430, 400, 26, 18, 2.2), (560, 390, 30, 22, 3.3), (150, 330, 28, 20, 4.4), (90, 460, 24, 18, 5.5)) {
    hill(cx, cy, rx, ry, rings: 2, seed: sd)
  }

  // ============ 外围边界 / 遗址范围 ============
  // 西侧曲折边界（粗黑线）自北向南
  pl(((182, 25), (165, 70), (140, 120), (155, 160), (140, 210), (150, 255), (120, 300), (105, 360), (110, 410), (80, 460), (60, 520), (55, 580), (40, 630)), th: 1.6pt)
  // 西南边界线
  pl(((182, 25), (175, 80), (170, 150)), th: 1.6pt)
  // 东南斜线（山脚/道路）：右上到左下
  pl(((655, 270), (620, 340), (575, 420), (535, 470), (492, 520), (470, 570), (438, 640), (420, 710)), th: 1.0pt)
  // 另一条平行线（园圃/水渠）
  pl(((645, 290), (590, 360), (535, 430), (490, 475), (450, 520)), th: 0.6pt, col: grey)

  // ============ 东北角建筑群（Tower / Buildings / Outer Fortification） ============
  // 外城墙折线
  pl(((462, 42), (510, 34), (560, 38), (600, 50), (632, 72), (650, 96), (662, 122)), th: 1.4pt)
  pl(((462, 42), (480, 70), (497, 96)), th: 1.2pt)
  pl(((500, 96), (520, 118), (548, 132), (585, 140), (620, 148), (652, 132), (662, 128)), th: 1.2pt)
  // 塔（Tower）与建筑（Buildings）
  box(528, 82, 548, 104, th: 0.8pt)
  box(515, 108, 540, 130, th: 0.8pt)
  box(548, 108, 575, 132, th: 0.8pt)
  box(585, 100, 610, 122, th: 0.8pt)
  box(620, 108, 646, 132, th: 0.8pt)
  box(590, 128, 615, 150, th: 0.8pt)

  // ============ Tall-i Takht-i Sulaiman 台地与建筑 ============
  draw.line(close: true, ..blob(520, 232, 62, 46, k: 22, seed: 10.2), stroke: (paint: ink, thickness: 1.2pt))
  // 台上工字形/建筑平面
  box(498, 224, 520, 242, th: 0.8pt, fill: rgb("#d9d9d9"))
  box(508, 232, 540, 250, th: 0.8pt, fill: rgb("#d9d9d9"))
  // 台地下方建筑（Zendan 区域）
  box(238, 335, 258, 350, th: 0.6pt, fill: rgb("#cccccc"))
  box(300, 352, 322, 368, th: 0.6pt, fill: rgb("#cccccc"))

  // ============ 中部：Zendan-i Sulaiman / Stone building ============
  // Zendan-i Sulaiman：方形塔基（黑色实心方块 + 轮廓）
  box(390, 300, 404, 314, th: 0.8pt, fill: ink)
  box(368, 318, 398, 340, th: 0.7pt)
  // Stone building (not excavated)
  box(430, 322, 462, 350, th: 0.7pt, dash: (2.5pt, 2pt))
  box(464, 318, 480, 334, th: 0.6pt)

  // ============ 中央园圃与宫殿群 ============
  // Central Garden：倾斜矩形（四角按原图）
  pl(((300, 360), (440, 330), (492, 430), (352, 462)), th: 0.9pt, close: true)
  // 园内十字水道（沿倾斜方向）
  seg(322, 380, 470, 447, th: 0.6pt)
  seg(390, 345, 425, 452, th: 0.6pt)
  // 园内角点圆圈
  for (cx, cy) in ((312, 370), (430, 342), (482, 432), (362, 456)) {
    draw.circle(P(cx, cy), radius: 3 * L, stroke: (paint: ink, thickness: 0.6pt))
  }
  // Palace P（大厅，柱网小点）
  box(350, 356, 392, 384, th: 1.0pt)
  for i in range(4) { for j in range(2) { draw.circle(P(358 + i * 8, 365 + j * 10), radius: 1.1 * L, fill: ink, stroke: none) } }
  // Palace S
  box(322, 445, 358, 472, th: 1.0pt)
  for i in range(3) { for j in range(2) { draw.circle(P(330 + i * 9, 453 + j * 10), radius: 1.1 * L, fill: ink, stroke: none) } }
  // Stone Channels（斜向石渠双线）
  pl(((395, 368), (438, 350), (470, 360)), th: 0.7pt)
  pl(((392, 380), (435, 362), (474, 372)), th: 0.7pt)
  // Palace S 旁引水线
  pl(((358, 455), (400, 470), (430, 468)), th: 0.6pt)

  // Pool with stone embankment (not excavated)
  box(452, 430, 486, 452, th: 0.6pt, col: grey, dash: (2pt, 2pt))

  // Bridge（桥）
  box(418, 482, 448, 496, th: 0.8pt)
  // Built area (no remains)（虚线区）
  box(466, 486, 500, 516, th: 0.6pt, col: grey, dash: (3pt, 2pt))
  // Gate R（门）
  box(388, 496, 414, 514, th: 1.0pt)
  // Entrance（入口箭头）
  seg(462, 535, 430, 518, th: 0.9pt)
  draw.line(P(430, 518), P(440, 516), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(430, 518), P(437, 526), stroke: (paint: ink, thickness: 0.9pt))

  // ============ 西南：Tomb of Cyrus / Caravanserai / Modern Village ============
  // Medieval Caravanserai（长矩形建筑+内院）
  box(150, 545, 228, 590, th: 0.8pt)
  box(160, 553, 218, 582, th: 0.6pt)
  seg(189, 553, 189, 582, th: 0.5pt)
  // Tomb of Cyrus（阶梯台基 + 墓室）
  box(76, 628, 104, 660, th: 0.8pt)
  box(84, 636, 96, 652, th: 0.7pt)
  seg(80, 644, 100, 644, th: 0.5pt)
  // 周围小径/渠线
  pl(((55, 580), (95, 610), (140, 630), (170, 660)), th: 0.6pt)
  pl(((60, 620), (130, 645), (210, 640), (300, 600)), th: 0.5pt, col: grey)
  // Modern Village（密集小建筑矩形）
  for i in range(9) {
    for j in range(4) {
      if calc.rem(i + j, 3) != 0 {
        box(168 + i * 15, 656 + j * 13, 178 + i * 15, 666 + j * 13, th: 0.45pt, col: grey)
      }
    }
  }
  // 村庄道路
  pl(((150, 690), (240, 670), (320, 640)), th: 0.6pt)
  pl(((190, 720), (280, 690), (360, 660)), th: 0.5pt, col: grey)

  // Bulaghi valley 向下箭头
  seg(106, 698, 106, 738, th: 0.8pt)
  draw.line(P(106, 738), P(100, 724), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(106, 738), P(112, 724), stroke: (paint: ink, thickness: 0.8pt))

  // ============ 比例尺与指北针 ============
  north(598, 690)
  // 0–250–500–1000 m 分段比例尺（黑/白相间）
  let sx = 278
  let sw = 45
  draw.rect(P(sx, 708), P(sx + sw, 714), fill: ink, stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(sx + sw, 708), P(sx + 2 * sw, 714), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(sx + 2 * sw, 708), P(sx + 3 * sw, 714), fill: ink, stroke: (paint: ink, thickness: 0.6pt))
  for (dx, lab) in ((0, "0"), (sw, "250"), (2 * sw, "500"), (3 * sw, "1 000")) {
    t(sx + dx, 726, lab, sz: 5.8pt)
  }
  t(sx + 4 * sw + 16, 726, "米", sz: 5.8pt)

  // ============ 标注文字 ============
  t(186, 40, "石础 ('altars')", sz: 6.4pt)
  // 星形标记（用六向短线表示）
  for k in range(3) {
    let a = 2 * calc.pi * k / 3
    draw.line(P(240 - 3.5 * calc.cos(a), 30 - 3.5 * calc.sin(a)), P(240 + 3.5 * calc.cos(a), 30 + 3.5 * calc.sin(a)), stroke: (paint: ink, thickness: 0.7pt))
  }
  t(535, 68, "塔", sz: 6.4pt)
  t(528, 100, "建筑", sz: 6.2pt, rot: 14deg)
  t(552, 128, "建筑", sz: 6.2pt)
  t(620, 122, "建筑", sz: 6.2pt, rot: 42deg)
  t(566, 162, "外防御工事", sz: 6.6pt, bg: 62)
  t(552, 250, "Tall-i Takht-", sz: 6.6pt, bg: 34)
  t(552, 262, "苏莱曼", sz: 6.6pt, bg: 26)
  tl(604, 264, "至 Pulvar 河", sz: 6.2pt, ang: -52deg)
  t(384, 314, "Zendan-i", sz: 6.4pt, bg: 28)
  t(384, 326, "苏莱曼", sz: 6.4pt, bg: 26)
  t(492, 326, "石砌建筑", sz: 6.2pt, bg: 36)
  t(492, 337, "(未发掘)", sz: 6.2pt, bg: 36)
  t(340, 380, "宫殿 P", sz: 6.6pt, bg: 28)
  tl(410, 386, "石砌渠道", sz: 6.0pt, ang: -50deg)
  tl(488, 378, "古渠", sz: 6.0pt, ang: -38deg)
  tl(492, 394, "或 蓄水池?", sz: 6.0pt, ang: -38deg)
  t(400, 414, "中 花园", sz: 6.6pt, bg: 42)
  tl(360, 425, "主 circulation?", sz: 6.0pt, ang: -60deg)
  t(328, 462, "宫殿 S", sz: 6.6pt, bg: 28)
  t(470, 440, "水池 含 石", sz: 6.0pt, bg: 46)
  t(476, 451, "堤 (未发掘)", sz: 5.8pt, bg: 66)
  tl(440, 488, "Built 区", sz: 6.0pt, ang: -55deg)
  tl(448, 502, "(no remains)", sz: 6.0pt, ang: -55deg)
  t(398, 470, "桥", sz: 6.4pt, bg: 24)
  t(396, 505, "门 R", sz: 6.6pt, bg: 28)
  t(462, 546, "Entrance", sz: 6.4pt)
  t(126, 566, "中世纪", sz: 6.4pt, bg: 30)
  t(130, 579, "Caravanserai", sz: 6.4pt, bg: 40)
  t(48, 610, "墓", sz: 6.6pt, bg: 22)
  t(52, 623, "的 Cyrus", sz: 6.6pt, bg: 36)
  t(245, 618, "现代村庄", sz: 6.4pt, bg: 50)
  t(44, 708, "Bulaghi 山谷", sz: 6.2pt, bg: 44)
  t(40, 722, "1.5 km", sz: 6.2pt, bg: 24)
})
