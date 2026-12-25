// =====================================================================
// 图 6.13 —— 建筑石构件/砝码照片与建筑平面复原示意
// 原图：figures/fig_6.13.jpg（1054×757）
// 说明：四周为砾石/石砝码照片（灰阶矢量示意），中部为建筑平面：
//       浅灰粗线为墙体（外扶壁、双扶壁、内扶壁），中部标注 Hearth，
//       圆形 Fireplace，右下 Container，下方 Annex 与阶梯；附 0–2 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1054
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let wallc = rgb("#d0d0d0")
#let walld = rgb("#8a8a8a")
#let ln = (paint: ink, thickness: 0.7pt)

// 石块（灰阶矢量化石示意）：不规则多边形 + 亮/暗面
#let stone(cx, cy, rx, ry, seed: 1, tone: 0) = {
  let pts = ()
  for k in range(10) {
    let a = k * 36deg
    let r1 = 1 + 0.16 * calc.sin(k * 2.3 + seed * 1.7)
    let r2 = 1 + 0.14 * calc.cos(k * 1.9 + seed * 2.1)
    pts.push(P(cx + rx * r1 * calc.cos(a), cy + ry * r2 * calc.sin(a)))
  }
  let base = if tone == 0 { rgb("#b6b6b6") } else if tone == 1 { rgb("#9e9e9e") } else { rgb("#cfcfcf") }
  draw.line(..pts, close: true, fill: base, stroke: rgb("#6a6a6a"))
  // 亮面（左上高光）与暗面（右下阴影）
  draw.line(P(cx - rx * 0.45, cy - ry * 0.35), P(cx - rx * 0.1, cy - ry * 0.6),
    P(cx + rx * 0.2, cy - ry * 0.3), P(cx - rx * 0.15, cy - ry * 0.05), close: true,
    fill: rgb("#dcdcdc"), stroke: none)
  draw.line(P(cx - rx * 0.1, cy + ry * 0.55), P(cx + rx * 0.5, cy + ry * 0.2),
    P(cx + rx * 0.62, cy + ry * 0.42), P(cx + rx * 0.1, cy + ry * 0.66), close: true,
    fill: rgb("#7e7e7e"), stroke: none)
}

// 墙体（浅灰粗线，带细描边）
#let wall(pts, w: 16) = {
  for k in range(pts.len() - 1) {
    draw.line(P(pts.at(k).at(0), pts.at(k).at(1)), P(pts.at(k + 1).at(0), pts.at(k + 1).at(1)),
      stroke: (paint: walld, thickness: w * 1pt + 1.2pt))
    draw.line(P(pts.at(k).at(0), pts.at(k).at(1)), P(pts.at(k + 1).at(0), pts.at(k + 1).at(1)),
      stroke: (paint: wallc, thickness: w * 1pt))
  }
}

// 文字标签
#let lbl(x, y, s, sz: 11pt, anchor: "center") = draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
// 指示箭头（细线 + 箭头）
#let arrow(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: 0.9pt))
  let ang = calc.atan2(y1 - y0, x1 - x0)
  let a1 = ang + 160deg
  let a2 = ang - 160deg
  draw.line(P(x1, y1), P(x1 + 11 * calc.cos(a1), y1 + 11 * calc.sin(a1)), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(x1, y1), P(x1 + 11 * calc.cos(a2), y1 + 11 * calc.sin(a2)), stroke: (paint: ink, thickness: 0.9pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上部与左侧石砝码群 =================
  for (cx, cy, rx, ry, sd, tn) in (
    (532, 22, 26, 18, 1, 1), (490, 96, 24, 22, 2, 0), (610, 84, 26, 20, 3, 2),
    (694, 92, 28, 20, 4, 0), (840, 76, 26, 26, 5, 1), (902, 104, 22, 24, 6, 2),
    (986, 94, 30, 22, 7, 0),
    (184, 158, 30, 18, 8, 2), (278, 160, 26, 20, 9, 0), (382, 152, 26, 22, 10, 0),
    (456, 134, 20, 26, 11, 0), (534, 178, 26, 22, 12, 0), (642, 190, 28, 24, 13, 0),
    (712, 168, 22, 22, 14, 0), (814, 150, 26, 18, 15, 2), (962, 166, 24, 26, 16, 0),
    (168, 230, 26, 20, 17, 0), (284, 222, 28, 20, 18, 0), (392, 214, 26, 22, 19, 0),
    (498, 230, 20, 22, 20, 2), (756, 220, 22, 20, 21, 2), (826, 236, 22, 20, 22, 0),
    (982, 230, 24, 22, 23, 0),
    (28, 330, 26, 24, 24, 0), (110, 342, 26, 22, 25, 0), (228, 332, 26, 22, 26, 1),
    (330, 336, 24, 20, 27, 0),
    (26, 420, 24, 22, 28, 2), (102, 424, 20, 26, 29, 0), (214, 430, 26, 24, 30, 0),
    (306, 404, 24, 20, 31, 2), (390, 440, 24, 20, 32, 0),
    (40, 520, 28, 22, 33, 0), (146, 510, 26, 24, 34, 0), (236, 520, 24, 26, 35, 1),
    (314, 512, 26, 20, 36, 0), (300, 620, 30, 30, 37, 1),
    (556, 474, 28, 24, 38, 0), (630, 478, 28, 22, 39, 0),
  ) {
    stone(cx, cy, rx, ry, seed: sd, tone: tn)
  }

  // ================= 建筑平面 =================
  // 北侧主墙（斜向，带外扶壁）
  wall(((462, 262), (610, 278), (760, 300), (900, 322), (1004, 342)), w: 17)
  // 外扶壁：向北凸出的矩形壁柱（左起）
  for (x0, x1, y0) in ((474, 512, 232), (548, 588, 242), (620, 664, 252), (700, 740, 264),
      (782, 824, 276), (846, 892, 286), (934, 972, 298)) {
    wall(((x0, y0), (x0 + 8, 268), (x1, 272), (x1 - 4, y0 + 4), (x0, y0)), w: 15)
    // 扶壁内白色空腔
    draw.rect(P(x0 + 10, y0 + 14), P(x1 - 10, 266), fill: white, stroke: none)
  }
  // 东侧外墙（弧折向下）
  wall(((1004, 342), (1020, 430), (1008, 520), (978, 600), (956, 690)), w: 17)
  // 西侧外墙
  wall(((462, 262), (430, 350), (398, 440), (412, 500), (430, 530)), w: 15)
  // 内扶壁（东墙向内凸出）
  wall(((1008, 452), (944, 462), (946, 500)), w: 15)
  // 中央 Hearth 矮墙/炉台
  wall(((492, 360), (590, 342), (640, 350), (656, 382), (610, 392), (560, 386)), w: 14)
  // 北墙下的短隔墙
  wall(((660, 282), (664, 304), (712, 312)), w: 10)
  // Fireplace：灰色圆形灶
  draw.circle(P(818, 460), radius: 54 * u, fill: rgb("#c4c4c4"), stroke: rgb("#888888"))
  draw.circle(P(818, 460), radius: 44 * u, fill: rgb("#d8d8d8"), stroke: rgb("#999999"))
  // Container：灰色圆角矩形
  draw.rect(P(812, 540), P(874, 598), fill: rgb("#cfcfcf"), stroke: rgb("#888888"))
  // Annex 区域（南侧单元）
  wall(((430, 530), (560, 548), (700, 570), (860, 592), (952, 606)), w: 14)
  wall(((700, 572), (716, 690)), w: 14)
  wall(((430, 530), (448, 630), (470, 670)), w: 13)
  // 南侧外墙（长斜线，带若干小扶壁）
  wall(((360, 576), (430, 600), (560, 650), (720, 700), (900, 728), (940, 700)), w: 15)
  wall(((380, 560), (402, 586)), w: 12)
  wall(((500, 640), (510, 690)), w: 12)
  wall(((640, 680), (648, 730)), w: 12)
  wall(((800, 708), (806, 750)), w: 12)
  // Annex 内阶梯（左上角台阶）
  for k in range(5) {
    draw.line(P(500 + k * 14, 540 + k * 4), P(512 + k * 14, 604 + k * 4), stroke: (paint: rgb("#9a9a9a"), thickness: 2pt))
  }
  // Annex 内小矩形构筑物
  draw.rect(P(622, 588), P(682, 606), fill: rgb("#dedede"), stroke: rgb("#999999"))
  draw.line(P(600, 578), P(690, 594), stroke: rgb("#9a9a9a"), thickness: 2pt)
  // 虚线（南侧墙上缘）
  draw.line(P(430, 506), P(520, 524), P(600, 544), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 3pt)))

  // ================= 标注文字与箭头 =================
  lbl(258, 286, "外扶壁", sz: 11pt)
  draw.line(P(400, 300), P(414, 340), P(414, 400), stroke: ln)
  lbl(386, 430, "火塘", sz: 11.5pt)
  lbl(722, 456, "火塘", sz: 11.5pt)
  lbl(892, 464, "内", sz: 11pt); lbl(892, 482, "扶壁", sz: 11pt)
  lbl(630, 630, "附属建筑", sz: 11.5pt)
  lbl(636, 738, "双扶壁", sz: 11pt)
  draw.line(P(850, 290), P(836, 302), stroke: ln)
  lbl(852, 622, "容器", sz: 11pt)
  // 顶部三支箭头（指向北墙内侧）
  arrow(540, 228, 540, 268)
  arrow(640, 230, 640, 270)
  arrow(704, 230, 704, 272)

  // ================= 比例尺 0–2 m =================
  let sx0 = 406
  let sy = 726
  draw.line(P(sx0, sy), P(sx0 + 88, sy), stroke: (paint: ink, thickness: 1pt))
  draw.line(P(sx0, sy - 10), P(sx0, sy + 10), stroke: ln)
  draw.line(P(sx0 + 44, sy - 8), P(sx0 + 44, sy + 8), stroke: ln)
  draw.line(P(sx0 + 88, sy - 10), P(sx0 + 88, sy + 10), stroke: ln)
  lbl(sx0 + 6, sy - 18, "0", sz: 9pt)
  lbl(sx0 + 96, sy - 18, "2 m", sz: 9pt)
})
