// ============================================================
// 图 1.9 天文台穹顶与砖砌建筑（历史照片矢量示意近似）
// 原图：figures/fig-1.9.jpg（1229×1672 px）
// 黑白灰调：天空、左侧砖楼、带开启天窗的穹顶、白色阳台栏杆、
// 常春藤覆盖的砖墙、木棚架与长椅、前景花圃。照片细节作示意性简化。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1229
#let PH = 1672
#let W = 11.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let L(a, b, c, t: 1.5pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), stroke: (paint: c, thickness: t))
#let S(col, t) = (paint: col, thickness: t)

#let ink = rgb("#1e1e1e")

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 天空 =================
  draw.rect(P(0, 0), P(PW, 900), fill: rgb("#d6d6d6"), stroke: none)
  for i in range(6) {
    draw.circle(P(200 + i * 210, 120 + calc.rem(i, 2) * 60), radius: (150 - i * 8) * u, fill: rgb("#dfdfdf").lighten(2%), stroke: none)
  }

  // ================= 左侧砖楼 =================
  draw.rect(P(0, 270), P(235, 1360), fill: rgb("#6f6a62"), stroke: none)
  // 屋檐与檐口
  draw.line(P(0, 270), P(60, 268), P(120, 330), P(235, 420), P(235, 455), P(0, 350),
    fill: rgb("#4f4b44"), stroke: none, close: true)
  draw.line(P(0, 350), P(232, 458), P(232, 480), P(0, 372), fill: rgb("#8d877d"), stroke: none, close: true)
  // 砖缝暗带
  for i in range(9) {
    let yy = 500 + i * 95
    draw.line(P(0, yy), P(230, yy + 20), stroke: S(rgb("#5c574f"), 1.2pt))
  }
  // 两扇高窗
  R(28, 700, 78, 860, fill: rgb("#3a3833"), stroke: S(rgb("#9a948a"), 2pt))
  R(122, 760, 168, 920, fill: rgb("#3a3833"), stroke: S(rgb("#9a948a"), 2pt))
  R(40, 712, 66, 848, fill: rgb("#262521"), stroke: none)
  R(132, 772, 158, 908, fill: rgb("#262521"), stroke: none)
  // 雨水管
  draw.line(P(158, 520), P(153, 1320), stroke: S(rgb("#3f3c37"), 8pt))
  draw.line(P(156, 520), P(151, 1320), stroke: S(rgb("#77726a"), 2pt))
  draw.circle(P(158, 530), radius: 10 * u, fill: rgb("#4a4741"), stroke: none)

  // ================= 穹顶 =================
  // 球体底色
  draw.circle(P(612, 420), radius: (400 * u, 330 * u), fill: rgb("#9a9a98"), stroke: none)
  // 左半暗面
  draw.line(P(612, 90), P(430, 150), P(300, 300), P(240, 470), P(250, 620), P(612, 660),
    fill: rgb("#77777a"), stroke: none, close: true)
  draw.circle(P(612, 420), radius: (398 * u, 328 * u), fill: none, stroke: S(rgb("#555555"), 1.5pt))
  // 穹顶肋条（沿球面放射）
  for i in range(11) {
    let x0 = 270 + i * 68
    let t = (x0 - 612) / 400
    let dy = calc.sqrt(calc.max(0, 1 - t * t)) * 320
    draw.catmull(P(612 + t * 110, 100 + (1 - calc.sqrt(calc.max(0, 1 - t * t))) * 40),
      P(x0, 240), P(x0 + t * 6, 400), P(x0, 560), P(x0 - t * 8, 640),
      stroke: S(rgb("#5f5f5f"), 3pt))
  }
  // 天窗开口两侧的门板
  // 左侧门板
  draw.line(P(386, 150), P(452, 132), P(500, 148), P(508, 370), P(512, 625), P(390, 620), P(380, 360),
    fill: rgb("#a3a3a1"), stroke: S(rgb("#5a5a5a"), 2pt), close: true)
  draw.line(P(392, 160), P(392, 615), stroke: S(rgb("#6e6e6e"), 1.5pt))
  // 右侧门板
  draw.line(P(676, 140), P(758, 128), P(822, 160), P(828, 380), P(818, 622), P(680, 615), P(672, 360),
    fill: rgb("#8a8a8a"), stroke: S(rgb("#5a5a5a"), 2pt), close: true)
  draw.line(P(702, 150), P(704, 610), stroke: S(rgb("#656565"), 1.5pt))
  // 开口内部（深色圆筒与望远镜铜管）
  draw.line(P(500, 190), P(676, 190), P(678, 605), P(508, 605), fill: rgb("#5c5c5c"), stroke: none, close: true)
  draw.circle(P(612, 330), radius: (150 * u, 22 * u), fill: rgb("#3c3c3c"), stroke: none)
  draw.circle(P(612, 350), radius: (145 * u, 20 * u), fill: rgb("#6f6f6f"), stroke: none)
  // 望远镜筒（斜向上）
  draw.line(P(575, 360), P(655, 360), P(652, 478), P(578, 478), fill: rgb("#8d8d8d"), stroke: S(rgb("#444444"), 2pt), close: true)
  draw.line(P(578, 368), P(578, 472), stroke: S(rgb("#b0b0b0"), 3pt))
  draw.line(P(575, 350), P(655, 350), stroke: S(rgb("#4a4a4a"), 6pt))

  // ================= 八边形砖基座 =================
  // 顶部檐口
  draw.line(P(250, 640), P(612, 628), P(980, 645), P(995, 672), P(612, 658), P(238, 672),
    fill: rgb("#8f8a80"), stroke: S(rgb("#45423d"), 2pt), close: true)
  // 砖墙主体
  R(268, 672, 972, 870, fill: rgb("#6d675e"), stroke: none)
  // 砖缝纹理
  for i in range(4) {
    draw.line(P(268, 700 + i * 42), P(972, 704 + i * 42), stroke: S(rgb("#5b564e"), 1pt))
  }
  // 小窗一排
  for x in (360, 520, 700, 860) {
    R(x, 700, x + 54, 762, fill: rgb("#33312d"), stroke: S(rgb("#ddd9d2"), 2pt))
    draw.line(P(x + 27, 700), P(x + 27, 762), stroke: S(rgb("#ddd9d2"), 1.2pt))
    draw.line(P(x, 731), P(x + 54, 731), stroke: S(rgb("#ddd9d2"), 1.2pt))
  }

  // ================= 白色阳台栏杆 =================
  // 栏杆底座与扶手
  draw.line(P(232, 752), P(612, 742), P(1052, 752), P(1052, 770), P(612, 760), P(232, 770),
    fill: rgb("#e6e4df"), stroke: S(rgb("#555555"), 1.5pt), close: true)
  draw.line(P(238, 845), P(612, 840), P(1052, 852), P(1052, 870), P(612, 858), P(238, 864),
    fill: rgb("#c9c7c2"), stroke: S(rgb("#444444"), 1.5pt), close: true)
  // 竖栏板
  for i in range(31) {
    let xx = 248 + i * 26
    let ybase = if xx < 612 { 845 - (xx - 238) * 0.02 } else { 840 + (xx - 612) * 0.025 }
    let ytop = ybase - 82
    R(xx, ytop, xx + 12, ybase, fill: rgb("#eeede9"), stroke: S(rgb("#6b6b6b"), 0.8pt))
  }
  for x in (250, 445, 640, 835, 1040) {
    R(x, 752, x + 18, 862, fill: rgb("#f0efec"), stroke: S(rgb("#555555"), 1pt))
  }
  // 阳台下方托座
  draw.line(P(250, 862), P(612, 858), P(1045, 872), P(1010, 930), P(612, 900), P(290, 915),
    fill: rgb("#4b4843"), stroke: none, close: true)

  // ================= 中部暗砖墙与常春藤 =================
  R(290, 900, 1015, 1140, fill: rgb("#47443f"), stroke: none)
  // 两扇拱窗
  R(560, 940, 650, 1060, fill: rgb("#d8d6d1"), stroke: S(rgb("#3a3835"), 4pt))
  R(852, 952, 916, 1065, fill: rgb("#2a2927"), stroke: S(rgb("#3a3835"), 4pt))
  // 左侧木楼梯
  for i in range(6) {
    R(280, 1000 + i * 16, 368, 1010 + i * 16, fill: rgb("#3a3833"), stroke: S(rgb("#2a2824"), 1pt))
  }
  // 常春藤/灌木暗团
  let ivy = ((320, 930), (520, 900), (760, 890), (980, 940), (1000, 1060), (860, 1120),
    (660, 1150), (450, 1120), (300, 1060))
  draw.catmull(..ivy.map(p => P(p.at(0), p.at(1))), fill: rgb("#2f3029"), stroke: none, close: true)
  // 砖缝高光
  for i in range(5) {
    draw.line(P(420, 960 + i * 34), P(560, 956 + i * 34), stroke: S(rgb("#5c5a52"), 1pt))
    draw.line(P(670, 965 + i * 34), P(845, 968 + i * 34), stroke: S(rgb("#5c5a52"), 1pt))
  }

  // ================= 下部围墙、棚架与长椅 =================
  // 砖墙主体
  R(340, 1120, 1065, 1480, fill: rgb("#45433d"), stroke: none)
  for i in range(8) {
    draw.line(P(350, 1160 + i * 42), P(1050, 1162 + i * 42), stroke: S(rgb("#37352f"), 1.2pt))
  }
  // 墙顶常春藤暗带
  draw.line(P(330, 1100), P(560, 1080), P(820, 1090), P(1070, 1110), P(1070, 1180),
    P(820, 1160), P(560, 1150), P(330, 1175), fill: rgb("#2b2c26"), stroke: none, close: true)
  // 左侧木棚架
  draw.line(P(90, 1140), P(390, 1120), stroke: S(rgb("#5a554c"), 10pt))
  draw.line(P(100, 1140), P(96, 1430), stroke: S(rgb("#4a463e"), 12pt))
  draw.line(P(300, 1130), P(296, 1440), stroke: S(rgb("#4a463e"), 12pt))
  draw.line(P(180, 1140), P(240, 1430), stroke: S(rgb("#555047"), 5pt))
  draw.line(P(100, 1220), P(300, 1200), stroke: S(rgb("#555047"), 6pt))
  // 右侧藤架与长椅
  draw.line(P(760, 1180), P(1190, 1160), stroke: S(rgb("#4f4b44"), 9pt))
  for x in (800, 900, 1000, 1100) {
    draw.line(P(x, 1175), P(x + 8, 1430), stroke: S(rgb("#3c3933"), 5pt))
  }
  draw.line(P(760, 1200), P(1180, 1186), stroke: S(rgb("#3c3933"), 5pt))
  // 长椅
  R(848, 1360, 1035, 1380, fill: rgb("#4a463e"), stroke: S(rgb("#2c2a25"), 1.5pt))
  for i in range(4) {
    R(855 + i * 12, 1390, 863 + i * 12, 1455, fill: rgb("#3c3933"), stroke: none)
  }
  R(848, 1455, 1040, 1475, fill: rgb("#3c3933"), stroke: S(rgb("#262420"), 1.5pt))
  R(870, 1280, 1010, 1310, fill: rgb("#3c3933"), stroke: S(rgb("#262420"), 1pt))

  // ================= 枯枝（右侧与中部）=================
  for (a, b, c) in (
    ((1120, 1470), (1080, 1250), (1110, 1000)),
    ((1120, 1240), (1180, 1120), (1225, 1000)),
    ((1110, 1350), (1040, 1230), (990, 1130)),
    ((1140, 1300), (1180, 1200), (1220, 1140)),
    ((640, 1100), (700, 1020), (760, 950)),
    ((700, 1020), (670, 960), (650, 920)),
    ((720, 1000), (800, 960), (860, 940)),
  ) {
    draw.catmull(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), stroke: S(rgb("#3a3833"), 2pt))
  }

  // ================= 前景花圃 =================
  // 小径
  draw.line(P(0, 1500), P(400, 1470), P(850, 1500), P(1229, 1560), P(1229, 1672), P(0, 1672),
    fill: rgb("#9a9892"), stroke: none, close: true)
  // 深色土畦
  draw.line(P(90, 1560), P(360, 1530), P(560, 1560), P(520, 1672), P(60, 1672),
    fill: rgb("#3e3c36"), stroke: none, close: true)
  draw.line(P(650, 1555), P(980, 1540), P(1190, 1590), P(1180, 1672), P(620, 1672),
    fill: rgb("#43413a"), stroke: none, close: true)
  // 低矮植株与白色小花点
  for i in range(70) {
    let xx = 40 + i * 17
    let yy = 1600 + calc.rem(i, 5) * 12
    draw.line(P(xx, yy), P(xx - 4, yy - 22), stroke: S(rgb("#6a6a5c"), 1.2pt))
    if calc.rem(i, 3) == 0 { draw.circle(P(xx - 4, yy - 24), radius: 2.5 * u, fill: rgb("#d8d8d0"), stroke: none) }
  }
  // 左下角暗影
  draw.line(P(0, 1400), P(80, 1420), P(120, 1672), P(0, 1672), fill: rgb("#33322d"), stroke: none, close: true)
})
