// =====================================================================
// 图 11.5 —— 哈桑鲁（Hasanlu Tepe）铁器时代 I 期卫城平面图（11 米网格）
// 原图：figures/fig_11.5.jpg（587×758）
// 说明：主图为 11 米方格网（列 21–33，行 P–DD）上的卫城建筑平面，
//       黑粗线为土坯墙（Mudbrick Wall），灰色为长凳/柱座（Bench）；
//       右上角插图为哈桑鲁土丘等高线图（1 米等高距）与发掘区位置。
//       墙体与等高线按原图位置近似重绘，网格与全部主要标注保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 587
#let H = 758
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt, lang: "zh", region: "cn")

#let bench = rgb("#9a9a9a")
#let wall = rgb("#111111")

// 网格坐标换算：列号 c（21–33）、行号 r（0=P … 14=DD）
#let gx(c) = 44 + (c - 21) * 43.5
#let gy(r) = 81 + r * 42.8

// 实心矩形（填充）
#let fr(x, y, w, h, fill: wall) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fill, stroke: none)
}
// 粗墙矩形框
#let wr(x, y, w, h, th: 2.2pt) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: none, stroke: (paint: wall, thickness: th))
}
// 粗墙折线（闭合多边形轮廓）
#let wp(pts, th: 2.2pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, close: true, fill: none, stroke: (paint: wall, thickness: th, join: "miter"))
}
// 细虚线矩形
#let dbox(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: none, stroke: (paint: black, thickness: 0.55pt, dash: (3pt, 2pt)))
}
// 文字
#let t(x, y, s, s1: 5.6pt, w: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: s1, weight: w)[#s], anchor: anchor)
}
// 实心圆点
#let dot(x, y, r: 0.8) = {
  draw.circle(P(x, y), radius: r * u, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 11 米网格点与行列标号 ----------------
  for c in range(21, 34) {
    let x = gx(c)
    for r in range(0, 15) {
      // 插图覆盖区域内的网格点省略（列 27–33，行 P–S 附近）
      if not (c >= 27 and x > 283 and gy(r) < 300) {
        dot(x, gy(r), r: 0.75)
      }
    }
    // 上边列号（21–26）
    if c <= 26 {
      draw.content(P(x, 46), text(size: 5.8pt)[#c], anchor: "center")
    }
    // 插图中部下方列号（27–33）
    if c >= 27 {
      draw.content(P(x, 307), text(size: 5.8pt)[#c], anchor: "center")
    }
    // 底部列号（21–33）
    draw.content(P(x, 715), text(size: 5.8pt)[#c], anchor: "center")
  }
  // 左侧行号
  let rlabels = ("P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z", "AA", "BB", "CC", "DD")
  for r in range(0, 15) {
    draw.content(P(12, gy(r)), text(size: 5.8pt)[#rlabels.at(r)], anchor: "center")
  }

  // ================= 主平面建筑 =================
  // ---- BBIII（P–Q 行，24–25 列，斜置大型建筑）----
  wp(((148, 82), (186, 46), (232, 44), (262, 74), (258, 102), (232, 126), (176, 130), (146, 108)), th: 2.4pt)
  // 内院与隔墙
  wp(((166, 84), (192, 60), (226, 60), (246, 80), (242, 96), (222, 112), (182, 114), (160, 98)), th: 1.2pt)
  fr(196, 82, 10, 8)
  fr(208, 96, 10, 8, fill: bench)
  fr(182, 92, 8, 8, fill: bench)
  fr(222, 74, 9, 8, fill: bench)
  // 右下附属墙
  wp(((218, 108), (250, 108), (250, 126), (214, 126)), th: 1.8pt)
  t(240, 130, "BBIII", s1: 6.6pt, anchor: "west")
  // BBIII 右侧虚线方框（未发掘区）
  dbox(218, 132, 44, 46)

  // ---- RS22–23 Bldg.（R–S 行，23–24 列）----
  dbox(101, 172, 96, 96)
  wp(((144, 176), (180, 172), (206, 196), (206, 222), (176, 228), (142, 212), (132, 190)), th: 2.0pt)
  fr(152, 186, 12, 9)
  fr(170, 196, 10, 9)
  fr(184, 210, 10, 8, fill: bench)
  draw.circle(P(166, 210), radius: 4 * u, fill: white, stroke: (paint: wall, thickness: 1.2pt))
  t(224, 200, "RS22–23 建筑", s1: 6.2pt, anchor: "west")

  // ---- T22 Bldg.（T 行，23 列）----
  wr(138, 252, 34, 42, th: 2.0pt)
  draw.line(P(138, 274), P(172, 274), stroke: (paint: wall, thickness: 1.4pt))
  draw.line(P(155, 252), P(155, 274), stroke: (paint: wall, thickness: 1.4pt))
  draw.circle(P(146, 286), radius: 4.5 * u, fill: white, stroke: (paint: wall, thickness: 1.2pt))
  draw.circle(P(160, 288), radius: 4.5 * u, fill: white, stroke: (paint: wall, thickness: 1.2pt))
  t(182, 272, "T22 建筑", s1: 6.2pt, anchor: "west")

  // ---- U22 Bldg.（U–V 行，23–24 列）----
  dbox(136, 296, 62, 96)
  wr(148, 308, 34, 52, th: 2.2pt)
  draw.line(P(148, 336), P(182, 336), stroke: (paint: wall, thickness: 1.4pt))
  draw.line(P(166, 308), P(166, 360), stroke: (paint: wall, thickness: 1.4pt))
  fr(174, 316, 8, 8, fill: bench)
  t(194, 332, "U22 建筑", s1: 6.2pt, anchor: "west")

  // ---- V22 Bldg.（W–X 行，23–24 列）----
  dbox(136, 372, 66, 88)
  wp(((152, 386), (192, 380), (194, 402), (176, 406), (176, 428), (156, 432)), th: 1.8pt)
  fr(170, 410, 8, 8)
  t(198, 400, "V22 建筑", s1: 6.2pt, anchor: "west")

  // ---- Well Sounding / Well Trench ----
  dbox(332, 296, 40, 62)
  t(322, 284, "井探", s1: 5.6pt)
  t(352, 370, "井探沟", s1: 5.8pt)

  // ---- BB IV East（30–31 列，V–W 行）----
  dbox(406, 300, 84, 78)
  wp(((420, 316), (462, 304), (484, 330), (480, 360), (446, 372), (418, 350)), th: 2.2pt)
  fr(434, 318, 10, 8, fill: bench)
  fr(458, 336, 10, 8)
  t(496, 330, "BB IV 东", s1: 6.2pt, anchor: "west")

  // ---- BB V（31–32 列，X–Z 行）----
  wp(((474, 392), (530, 382), (552, 412), (550, 466), (512, 486), (478, 462), (470, 424)), th: 2.4pt)
  wp(((492, 408), (524, 402), (536, 420), (534, 452), (508, 464), (488, 446)), th: 1.2pt)
  fr(504, 420, 9, 9, fill: bench)
  fr(520, 436, 9, 9, fill: bench)
  fr(494, 440, 8, 8, fill: bench)
  t(535, 372, "BB V", s1: 6.4pt, anchor: "west")

  // ---- YZ27–29 Bldg.（28–29 列，AA–BB 行）----
  wp(((346, 452), (396, 448), (402, 470), (398, 510), (372, 518), (342, 502)), th: 2.0pt)
  draw.line(P(348, 478), P(398, 474), stroke: (paint: wall, thickness: 1.4pt))
  draw.line(P(372, 452), P(372, 514), stroke: (paint: wall, thickness: 1.4pt))
  fr(384, 486, 9, 8, fill: bench)
  t(286, 486, "YZ27–29 建筑", s1: 6.2pt, anchor: "center")

  // ---- CC27 Bldg.（27 列，CC–DD 行）----
  wp(((300, 612), (326, 606), (342, 626), (336, 650), (312, 660), (296, 640)), th: 2.0pt)
  fr(312, 624, 8, 8)
  t(288, 636, "CC27 建筑", s1: 6.2pt, anchor: "east")

  // ---- BB II（30–31 列，AA–DD 行，大型带柱厅建筑）----
  dbox(360, 438, 140, 226)
  wp(((398, 462), (468, 458), (486, 484), (486, 600), (470, 636), (410, 642), (392, 604), (392, 490)), th: 2.6pt)
  // 内部隔墙
  draw.line(P(392, 484), P(486, 480), stroke: (paint: wall, thickness: 1.4pt))
  draw.line(P(392, 606), P(486, 602), stroke: (paint: wall, thickness: 1.4pt))
  draw.line(P(430, 480), P(430, 640), stroke: (paint: wall, thickness: 1.2pt))
  // 柱座（灰色小方块阵列）
  for (xx, yy) in ((408, 500), (424, 500), (444, 500), (458, 500), (408, 524), (424, 524), (444, 524), (458, 524), (408, 548), (424, 548), (444, 548), (458, 548), (408, 572), (424, 572), (444, 572), (458, 572)) {
    fr(xx, yy, 7, 7, fill: bench)
  }
  // 长凳
  fr(400, 618, 34, 7, fill: bench)
  fr(444, 618, 30, 7, fill: bench)
  t(500, 522, "BB II", s1: 6.6pt, anchor: "west")

  // ================= 右上角插图：哈桑鲁土丘等高线图 =================
  draw.rect(P(285, 6), P(583, 296), fill: white, stroke: (paint: black, thickness: 0.6pt))

  // 土丘外圈等高线（不规则闭合曲线，以多层椭圆近似）
  let rings = (
    (430, 166, 118, 104), (430, 166, 104, 92), (430, 166, 90, 80),
    (430, 166, 76, 68), (430, 168, 64, 56), (430, 168, 52, 45),
    (430, 170, 42, 36), (430, 172, 32, 27), (430, 174, 22, 18),
    (430, 176, 14, 11),
  )
  for (cx, cy, rx, ry) in rings {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: none, stroke: (paint: rgb("#333333"), thickness: 0.45pt))
  }
  // 底部两个小丘（低丘）
  draw.circle(P(330, 240), radius: (26 * u, 22 * u), fill: none, stroke: (paint: rgb("#333333"), thickness: 0.45pt))
  draw.circle(P(330, 240), radius: (12 * u, 10 * u), fill: none, stroke: (paint: rgb("#333333"), thickness: 0.45pt))
  draw.circle(P(500, 246), radius: (30 * u, 20 * u), fill: none, stroke: (paint: rgb("#333333"), thickness: 0.45pt))
  draw.circle(P(500, 246), radius: (13 * u, 9 * u), fill: none, stroke: (paint: rgb("#333333"), thickness: 0.45pt))

  // 发掘区（黑色实心块）
  let units = (
    (404, 108, 14, 30), (400, 126, 20, 18), (416, 164, 16, 12), (428, 176, 18, 14),
    (410, 180, 16, 16), (420, 198, 14, 16), (446, 196, 14, 10), (438, 224, 12, 22),
    (442, 56, 20, 10), (462, 58, 12, 8), (508, 118, 10, 8), (520, 146, 8, 10),
    (300, 96, 6, 6), (402, 248, 14, 8),
  )
  for (x, y, w, h) in units {
    fr(x, y, w, h)
  }

  // 插图注记
  t(345, 82, "低土丘", s1: 5.2pt)
  t(412, 120, "高土丘", s1: 5.4pt)
  t(455, 30, "北墓地", s1: 5.2pt)
  t(480, 24, "Cem", s1: 4.6pt)
  t(522, 46, "现代村庄", s1: 5.0pt)
  t(540, 58, "哈桑卢的", s1: 5.0pt)
  t(520, 238, "现代村庄", s1: 5.0pt)
  t(532, 250, "哈桑卢的", s1: 5.0pt)
  t(468, 272, "哈桑卢泰佩", s1: 5.8pt)
  t(468, 285, "等高距 1 米", s1: 5.0pt)
  // 发掘区编号
  t(296, 104, "LIII", s1: 4.8pt)
  t(498, 62, "LIV", s1: 4.8pt)
  t(428, 46, "LI", s1: 4.8pt)
  t(486, 54, "VI", s1: 4.8pt)
  t(524, 112, "V", s1: 4.8pt)
  t(546, 140, "IV", s1: 4.8pt)
  t(424, 236, "LII", s1: 4.8pt)
  // 等高线高程数字
  t(456, 104, "10", s1: 4.2pt)
  t(462, 116, "15", s1: 4.2pt)
  t(458, 128, "20", s1: 4.2pt)
  t(452, 222, "20", s1: 4.2pt)
  t(446, 236, "15", s1: 4.2pt)
  t(446, 246, "10", s1: 4.2pt)
  t(440, 256, "5", s1: 4.2pt)
  // 图例：Excavation Unit
  fr(292, 266, 8, 8)
  t(305, 270, "发掘单元", s1: 5.0pt, anchor: "west")

  // ================= 底部图例、指北针、比例尺与图题 =================
  // Mudbrick Wall / Bench 图例
  fr(472, 700, 10, 10)
  t(488, 705, "泥砖墙", s1: 5.4pt, anchor: "west")
  fr(472, 720, 10, 10, fill: bench)
  t(488, 725, "台", s1: 5.4pt, anchor: "west")

  // 比例尺（0–20 m，黑白相间）
  let sbx = 472
  let sby = 740
  for i in range(0, 10) {
    let f = if calc.even(i) { black } else { white }
    draw.rect(P(sbx + i * 6.2, sby), P(sbx + (i + 1) * 6.2, sby + 4), fill: f, stroke: (paint: black, thickness: 0.35pt))
  }
  t(sbx, sby + 10, "0", s1: 4.8pt)
  t(sbx + 8, sby + 10, "2", s1: 4.8pt)
  t(sbx + 30, sby + 10, "10", s1: 4.8pt)
  t(sbx + 60, sby + 10, "20M", s1: 4.8pt)

  // 指北针
  draw.line(P(567, 716), P(553, 750), P(567, 742), P(581, 750), close: true, fill: black, stroke: none)
  draw.content(P(567, 756), text(size: 10pt)[N], anchor: "center")

  // 图题
  draw.content(P(38, 730), text(size: 7.4pt)[ 铁 I 卫城 哈桑卢的 Tepe (11 米网格).], anchor: "west")
})