// =====================================================================
// 图 ch15_rat_compare —— 哪种大鼠？黑家鼠（上，细长）与褐家鼠（下，粗壮）对比
// 原图：ch15_rat_compare.png（2164 × 1182 px）
// =====================================================================
#set page(width: 13cm, height: 1182 / 2164 * 13cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 13 / 2164
#let P(x, y) = (x * u, -y * u)

// 配色
#let title-red = rgb("#b02020")
#let ink = rgb("#1a1a1a")
#let brown-rat = rgb("#7a6040")
#let brown-dark = rgb("#5a4428")
#let brown-light = rgb("#a88a60")
#let belly-col = rgb("#c8b490")
#let black-rat = rgb("#3e3e3a")
#let black-dark = rgb("#2a2a28")
#let black-light = rgb("#5a5a54")
#let pink = rgb("#c88a80")
#let pink-dark = rgb("#a86a60")
#let tail-col = rgb("#8a6a58")
#let tail-light = rgb("#b09080")
#let eye = rgb("#111111")

// 胡须（从鼻端向外放射的细线）
#let whiskers(nx, ny, n, len, spread) = {
  for i in range(n) {
    let ang = (-spread + 2 * spread * i / (n - 1)) * 1deg
    draw.line(P(nx, ny), P(nx - len * calc.cos(ang), ny + len * calc.sin(ang) * 0.9), stroke: (paint: rgb("#8a8a8a"), thickness: 0.8pt))
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(2164, 1182), fill: white, stroke: none)

  // ============ 标题与标注 ============
  draw.content(P(220, 64), anchor: "center", text(size: 11pt, weight: "bold", fill: title-red)[哪种大鼠?])
  draw.content(P(918, 100), anchor: "center", text(size: 8.6pt, fill: ink)[耳大且几乎无毛])
  draw.content(P(1787, 132), anchor: "center", text(size: 8.6pt, fill: ink)[体型小于褐家鼠])
  draw.content(P(1863, 270), anchor: "center", text(size: 8.6pt, fill: ink)[体态修长])
  draw.content(P(1898, 384), anchor: "center", text(size: 8.6pt, fill: ink)[毛皮更光滑])
  draw.content(P(1428, 596), anchor: "center", text(size: 11pt, weight: "bold", fill: ink)[黑家鼠])
  draw.content(P(386, 460), anchor: "center", text(size: 8.6pt, fill: ink)[耳小且有细毛])
  draw.content(P(411, 1014), anchor: "center", text(size: 11pt, weight: "bold", fill: ink)[褐家鼠])
  draw.content(P(1470, 817), anchor: "center", text(size: 8.6pt, fill: ink)[尾更长、更细])
  draw.content(P(1272, 1024), anchor: "center", text(size: 8.6pt, fill: ink)[尾比身体短])
  draw.content(P(1546, 1092), anchor: "center", text(size: 12pt, fill: ink)[——区分二者最好的方法之一])

  // ============ 上：黑家鼠（较小、灰黑、大耳、长细尾） ============
  // 长尾（从臀部向下弯成 U 形，再向左回卷）
  draw.catmull(
    P(1740, 420), P(1880, 470), P(2040, 580), P(2130, 680), P(2140, 760),
    P(2070, 820), P(1920, 838), P(1760, 800), P(1620, 770), P(1500, 760),
    P(1440, 748), P(1444, 736), P(1520, 742), P(1640, 752), P(1800, 770),
    P(1940, 790), P(2060, 770), P(2096, 730), P(2070, 650), P(1960, 540),
    P(1800, 440), P(1700, 400),
    close: true, fill: tail-col, stroke: none,
  )
  // 尾环纹
  for i in range(18) {
    let t = i / 18
    draw.line(P(1750 + t * 360, 430 + t * 380), P(1762 + t * 360, 426 + t * 380), stroke: (paint: tail-light, thickness: 1.0pt))
  }

  // 后足
  draw.catmull(P(1500, 480), P(1540, 480), P(1566, 510), P(1560, 532), P(1520, 524), P(1492, 508), close: true, fill: pink, stroke: none)
  draw.catmull(P(1590, 490), P(1630, 490), P(1650, 522), P(1640, 542), P(1602, 532), P(1580, 512), close: true, fill: pink, stroke: none)
  // 前足
  draw.catmull(P(1170, 430), P(1204, 430), P(1230, 462), P(1220, 480), P(1180, 470), P(1158, 450), close: true, fill: pink, stroke: none)
  draw.catmull(P(1100, 400), P(1132, 402), P(1156, 432), P(1148, 450), P(1108, 440), P(1090, 422), close: true, fill: pink, stroke: none)

  // 身体（流线型，灰黑）
  draw.catmull(
    P(1010, 240), P(1080, 200), P(1180, 160), P(1340, 150), P(1530, 166),
    P(1690, 226), P(1770, 300), P(1768, 386), P(1690, 444), P(1540, 464),
    P(1380, 444), P(1240, 408), P(1110, 370), P(1020, 320), close: true,
    fill: black-rat, stroke: none,
  )
  // 背部浅毛
  draw.catmull(P(1160, 172), P(1340, 154), P(1530, 172), P(1670, 226), P(1600, 214), P(1420, 198), P(1240, 204), P(1130, 228), close: true, fill: black-light, stroke: none)
  // 腹部浅灰
  draw.catmull(P(1150, 356), P(1320, 400), P(1500, 424), P(1670, 412), P(1610, 446), P(1420, 434), P(1230, 392), close: true, fill: rgb("#6a6a64"), stroke: none)

  // 头（尖，朝左）
  draw.catmull(P(1010, 238), P(982, 220), P(940, 216), P(900, 232), P(874, 262), P(858, 292), P(870, 312), P(902, 316), P(940, 328), P(990, 340), P(1040, 322), P(1040, 270), close: true, fill: black-rat, stroke: none)
  // 吻部浅色
  draw.catmull(P(898, 250), P(872, 268), P(858, 292), P(870, 308), P(898, 310), P(914, 286), close: true, fill: rgb("#6a6660"), stroke: none)
  // 鼻
  draw.circle(P(860, 294), radius: 11 * u, fill: pink, stroke: none)
  // 大耳（粉，几乎无毛）
  draw.catmull(P(1050, 190), P(1070, 130), P(1110, 110), P(1146, 140), P(1146, 196), P(1104, 206), close: true, fill: pink, stroke: none)
  draw.catmull(P(1062, 184), P(1078, 140), P(1104, 128), P(1126, 150), P(1124, 188), P(1096, 194), close: true, fill: rgb("#d8a8a0"), stroke: none)
  draw.catmull(P(1120, 196), P(1140, 140), P(1176, 124), P(1206, 152), P(1202, 202), P(1164, 214), close: true, fill: pink, stroke: none)
  draw.catmull(P(1134, 190), P(1150, 150), P(1174, 140), P(1192, 158), P(1188, 194), P(1162, 202), close: true, fill: rgb("#d8a8a0"), stroke: none)
  // 眼
  draw.circle(P(1018, 238), radius: 17 * u, fill: eye, stroke: none)
  draw.circle(P(1012, 232), radius: 5 * u, fill: rgb("#f0f0f0"), stroke: none)
  // 胡须
  whiskers(900, 290, 8, 82, 42)

  // ============ 下：褐家鼠（较大、棕褐、小耳、粗短尾） ============
  // 尾（粗短，向右延伸）
  draw.catmull(
    P(940, 906), P(1060, 922), P(1220, 930), P(1420, 930), P(1640, 936),
    P(1840, 922), P(1960, 910), P(1966, 926), P(1840, 944), P(1640, 958),
    P(1420, 954), P(1220, 952), P(1060, 948), P(930, 938),
    close: true, fill: tail-col, stroke: none,
  )
  // 尾环纹
  for i in range(16) {
    let t = i / 16
    draw.line(P(1040 + t * 880, 920 + t * 6), P(1044 + t * 880, 942 + t * 4), stroke: (paint: tail-light, thickness: 1.4pt))
  }

  // 后足（大）
  draw.catmull(P(760, 880), P(830, 872), P(892, 900), P(908, 936), P(860, 952), P(800, 940), P(752, 916), close: true, fill: pink, stroke: none)
  draw.catmull(P(870, 900), P(940, 896), P(1000, 920), P(1010, 950), P(958, 966), P(900, 950), P(858, 930), close: true, fill: pink, stroke: none)
  // 前足
  draw.catmull(P(320, 760), P(376, 752), P(424, 776), P(428, 804), P(384, 810), P(338, 796), P(310, 780), close: true, fill: pink, stroke: none)

  // 身体（粗壮，棕色）
  draw.catmull(
    P(150, 520), P(240, 500), P(360, 520), P(520, 480), P(720, 450),
    P(930, 470), P(1090, 560), P(1180, 690), P(1170, 820), P(1060, 900),
    P(880, 930), P(700, 900), P(540, 840), P(400, 760), P(280, 680),
    P(190, 600), close: true, fill: brown-rat, stroke: none,
  )
  // 背部高光
  draw.catmull(P(360, 520), P(520, 478), P(720, 448), P(920, 468), P(1060, 540), P(900, 540), P(700, 540), P(500, 570), P(370, 580), close: true, fill: brown-light, stroke: none)
  // 腹部浅色
  draw.catmull(P(330, 690), P(500, 780), P(720, 850), P(940, 880), P(1060, 860), P(900, 916), P(680, 890), P(480, 820), P(340, 740), close: true, fill: belly-col, stroke: none)
  // 深色条纹
  for (x1, y1, x2, y2) in ((500, 560, 560, 720), (600, 530, 680, 780), (720, 520, 800, 800), (840, 540, 900, 820)) {
    draw.catmull(P(x1, y1), P((x1 + x2) / 2 + 20, (y1 + y2) / 2), P(x2, y2), stroke: (paint: brown-dark, thickness: 2.2pt))
  }

  // 头（粗短，朝左）
  draw.catmull(P(150, 520), P(120, 500), P(80, 496), P(44, 512), P(20, 540), P(8, 570), P(18, 594), P(50, 600), P(88, 606), P(140, 610), P(190, 590), P(190, 540), close: true, fill: brown-rat, stroke: none)
  // 吻部浅色
  draw.catmull(P(46, 522), P(20, 542), P(8, 570), P(18, 590), P(46, 594), P(64, 566), close: true, fill: rgb("#b09a78"), stroke: none)
  // 鼻
  draw.circle(P(12, 574), radius: 12 * u, fill: pink, stroke: none)
  // 小耳（有细毛）
  draw.catmull(P(220, 500), P(224, 448), P(260, 424), P(302, 444), P(318, 492), P(284, 516), close: true, fill: brown-rat, stroke: none)
  draw.catmull(P(234, 494), P(238, 456), P(262, 440), P(292, 456), P(302, 488), P(276, 504), close: true, fill: pink, stroke: none)
  for (dx, dy) in ((0, 0), (8, -8), (-8, -6), (4, 6)) {
    draw.line(P(262 + dx, 462 + dy), P(266 + dx, 448 + dy), stroke: (paint: brown-dark, thickness: 1.2pt))
  }
  // 眼
  draw.circle(P(170, 534), radius: 18 * u, fill: eye, stroke: none)
  draw.circle(P(164, 528), radius: 5.5 * u, fill: rgb("#f0f0f0"), stroke: none)
  // 胡须
  whiskers(36, 576, 8, 88, 42)
})
