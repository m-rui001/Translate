// =====================================================================
// 图 8.28 —— 004 号墓葬平面图（含 013 婴儿、随葬品与动物骨骼）
// 原图：figures/fig_8.28.jpg（524×757）
// 说明：淡黄区为墓坑填土，下部灰区为生土/坑底；中央为屈肢/仰身人骨，
//       上方小巧的 013 Infant；四周线描随葬品：陶罐、石容器、石珠、
//       红玉髓与金饰"bonnet"、陶碗、陶盖、绿石斧、金片（008. Gold）、
//       银器（004. Silver）、饰板（006. Plaque）、珠串（011. Beads）；
//       右下为 014 动物骨骼与 015 陶片；中部 50 cm 比例尺，右上指北针。
//       各处编号（ZR. MS. 1398.051、Tr2. F4. 00x）按原图保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 524
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#1e1e1e")
#let cream = rgb("#f0ecc8")
#let soil = rgb("#d4d2cc")
#let bone = rgb("#c89a6a")
#let bonel = rgb("#e0b888")
#let ln = (paint: ink, thickness: 0.6pt)
#let thin = (paint: ink, thickness: 0.4pt)

#let t(x, y, s, sz: 7.2pt, anchor: "center") = draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
// 箭头/引线
#let leader(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: thin)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 墓坑填土与生土 =================
  // 生土（下部灰区）
  let soilp = ((120, 420), (200, 450), (300, 470), (380, 440), (420, 400), (452, 470),
    (462, 560), (450, 640), (400, 700), (320, 742), (230, 757), (60, 757), (24, 710),
    (28, 650), (60, 580), (86, 510))
  draw.line(..soilp.map(p => P(p.at(0), p.at(1))), close: true, fill: soil, stroke: (paint: rgb("#999999"), thickness: 0.9pt))
  // 淡黄墓坑填土（上部）
  let creamp = ((112, 110), (150, 86), (230, 78), (330, 86), (392, 112), (430, 156),
    (448, 220), (452, 310), (432, 380), (398, 420), (360, 450), (280, 480), (190, 516),
    (120, 520), (96, 470), (100, 410), (118, 350), (124, 290), (108, 230), (98, 170))
  draw.line(..creamp.map(p => P(p.at(0), p.at(1))), close: true, fill: cream, stroke: (paint: rgb("#b4ae7a"), thickness: 0.9pt))

  // ================= 中央人骨（004） =================
  // 头骨
  draw.circle(P(230, 268), radius: 20 * u, fill: bonel, stroke: rgb("#7a5a34"))
  draw.line(P(222, 258), P(218, 266), P(224, 270), stroke: rgb("#7a5a34"))
  draw.line(P(238, 256), P(242, 266), P(236, 270), stroke: rgb("#7a5a34"))
  draw.line(P(222, 280), P(238, 280), stroke: rgb("#7a5a34"), thickness: 1.6pt)
  // 肋骨（左右成对弧线）
  for k in range(6) {
    let y = 292 + k * 12
    draw.line(P(216, y), P(198 - k * 1.6, y + 10), P(206, y + 20), stroke: (paint: rgb("#7a5a34"), thickness: 2.6pt))
    draw.line(P(244, y), P(262 + k * 1.6, y + 10), P(254, y + 20), stroke: (paint: rgb("#7a5a34"), thickness: 2.6pt))
    draw.line(P(208, y + 9), P(252, y + 12), stroke: (paint: rgb("#9a7a50"), thickness: 1.4pt))
  }
  // 脊柱
  draw.line(P(230, 286), P(232, 390), stroke: (paint: rgb("#7a5a34"), thickness: 3pt))
  // 上肢（屈于胸前）
  draw.line(P(192, 298), P(170, 326), P(196, 348), P(226, 336), stroke: (paint: rgb("#7a5a34"), thickness: 3pt))
  draw.line(P(268, 300), P(292, 326), P(270, 350), P(240, 338), stroke: (paint: rgb("#7a5a34"), thickness: 3pt))
  // 骨盆
  draw.line(P(206, 386), P(232, 380), P(258, 388), P(254, 412), P(232, 418), P(210, 410), close: true,
    fill: bonel, stroke: rgb("#7a5a34"))
  draw.circle(P(232, 398), radius: 6 * u, fill: rgb("#6a4a28"), stroke: none)
  // 下肢（伸展、膝弯）
  draw.line(P(216, 414), P(196, 466), P(178, 512), P(166, 560), stroke: (paint: rgb("#7a5a34"), thickness: 4pt))
  draw.line(P(248, 414), P(262, 464), P(250, 514), P(252, 562), stroke: (paint: rgb("#7a5a34"), thickness: 4pt))
  draw.line(P(196, 466), P(180, 470), stroke: (paint: rgb("#7a5a34"), thickness: 3pt))
  draw.line(P(262, 464), P(276, 468), stroke: (paint: rgb("#7a5a34"), thickness: 3pt))
  // 骨端膨大（关节）
  for (cx, cy) in ((196, 466), (262, 464), (178, 514), (250, 514)) {
    draw.circle(P(cx, cy), radius: 7 * u, fill: bonel, stroke: rgb("#7a5a34"))
  }
  // 足骨
  draw.line(P(166, 556), P(152, 570), P(164, 582), stroke: (paint: rgb("#7a5a34"), thickness: 3pt))
  draw.line(P(252, 558), P(266, 574), P(254, 584), stroke: (paint: rgb("#7a5a34"), thickness: 3pt))

  // ================= 013 婴儿骨骼 =================
  // 小头骨 + 短骨
  draw.circle(P(220, 196), radius: 9 * u, fill: bonel, stroke: rgb("#7a5a34"))
  for k in range(3) {
    draw.line(P(228 + k * 4, 200), P(234 + k * 5, 210), stroke: (paint: rgb("#7a5a34"), thickness: 2.4pt))
    draw.line(P(238 + k * 4, 204), P(244 + k * 5, 214), stroke: (paint: rgb("#9a7a50"), thickness: 2pt))
  }
  t(270, 192, "013. Infant", sz: 7.5pt)

  // ================= 上方随葬品（线描） =================
  // 1) 陶罐（左上）：高颈、鼓腹，施浅色陶衣
  draw.line(P(42, 22), P(60, 18), P(80, 20), P(84, 32), P(74, 40), P(82, 56), P(88, 84),
    P(78, 108), P(58, 118), P(38, 112), P(28, 90), P(30, 60), P(40, 42), P(34, 30), close: true,
    fill: rgb("#d2b48a"), stroke: ln)
  draw.line(P(42, 24), P(58, 20), P(78, 22), stroke: (paint: rgb("#8a7450"), thickness: 3pt))
  draw.line(P(36, 50), P(60, 44), P(80, 52), stroke: thin)
  draw.line(P(34, 76), P(60, 70), P(84, 80), stroke: thin)
  // 2) 石容器（浅色圆盘）
  draw.circle(P(132, 66), radius: 28 * u, fill: rgb("#c8c0a8"), stroke: rgb("#7a7458"))
  draw.circle(P(132, 66), radius: 18 * u, fill: rgb("#dcd4b8"), stroke: rgb("#8a8468"))
  draw.line(P(112, 54), P(128, 46), P(146, 50), stroke: rgb("#9a9478"))
  // 3) 灰白小碗（Bead 旁）
  draw.line(P(168, 48), P(188, 42), P(208, 48), P(204, 66), P(188, 72), P(172, 66), close: true,
    fill: rgb("#d4cfc0"), stroke: rgb("#7a7666"))
  draw.line(P(170, 52), P(188, 56), P(206, 52), stroke: thin)
  // 4) 红玉髓与金饰 bonnet（细长条，暗红/金）
  draw.line(P(272, 24), P(286, 26), P(356, 34), P(372, 42), P(356, 50), P(286, 46), P(270, 38), close: true,
    fill: rgb("#c08a54"), stroke: rgb("#6e4a22"))
  draw.line(P(278, 30), P(290, 30), P(360, 40), stroke: (paint: rgb("#e2c07c"), thickness: 3pt))
  draw.line(P(290, 40), P(340, 44), stroke: (paint: rgb("#7a2a2a"), thickness: 3pt))
  // 5) 红褐圆盘（陶/石印）
  draw.circle(P(308, 104), radius: 26 * u, fill: rgb("#b06a4a"), stroke: rgb("#5a3422"))
  draw.circle(P(308, 104), radius: 18 * u, fill: none, stroke: rgb("#7a4a32"))
  draw.hobby(P(296, 104), P(308, 94), P(320, 104), P(308, 114), P(296, 104), stroke: (paint: rgb("#5a3422"), thickness: 2pt))
  // 6) 陶罐（右上）：短颈鼓腹，浅黄
  draw.line(P(362, 86), P(392, 80), P(416, 84), P(422, 96), P(412, 102), P(424, 120), P(428, 140),
    P(412, 158), P(378, 162), P(354, 150), P(348, 126), P(354, 108), P(360, 98), close: true,
    fill: rgb("#d2c090"), stroke: ln)
  draw.line(P(360, 88), P(392, 82), P(418, 86), stroke: (paint: rgb("#8a7848"), thickness: 3pt))
  // 7) 陶盖（右圆盘）
  draw.circle(P(458, 110), radius: 30 * u, fill: rgb("#c4b68c"), stroke: rgb("#7a6e48"))
  draw.circle(P(458, 110), radius: 20 * u, fill: rgb("#d6c89c"), stroke: rgb("#8a7e58"))
  draw.circle(P(458, 110), radius: 6 * u, fill: rgb("#b8a878"), stroke: rgb("#7a6e48"))
  // 8) 绿石斧（左侧）
  draw.line(P(20, 162), P(60, 156), P(98, 174), P(102, 192), P(76, 204), P(44, 198), P(22, 184), close: true,
    fill: rgb("#5a8a6a"), stroke: rgb("#2e4a36"))
  draw.line(P(44, 166), P(70, 162), P(88, 172), stroke: rgb("#8ab096"))
  draw.rect(P(86, 178), P(100, 190), fill: rgb("#4a7a5c"), stroke: rgb("#2e4a36"))
  // 9) 金片（008. Gold，小方块）
  draw.rect(P(126, 240), P(142, 268), fill: rgb("#c8a842"), stroke: rgb("#7a6420"))
  // 10) 银器（004. Silver，小长方形）
  draw.rect(P(170, 290), P(184, 316), fill: rgb("#b8b8b0"), stroke: rgb("#6a6a62"))
  draw.line(P(176, 296), P(176, 310), stroke: rgb("#8a8a80"))
  // 11) 饰板（006. Plaque，小方块）
  draw.rect(P(130, 410), P(144, 426), fill: rgb("#e8e2c8"), stroke: rgb("#8a8468"))
  // 12) 珠串（011. Beads）
  draw.line(P(300, 390), P(320, 380), P(342, 392), P(332, 404), P(310, 402), close: true,
    fill: rgb("#e0d8c0"), stroke: rgb("#7a7458"))
  for k in range(4) { draw.line(P(306 + k * 8, 388), P(310 + k * 8, 398), stroke: rgb("#8a8468")) }

  // ================= 文字标注与引线 =================
  // 石容器
  t(118, 12, "ZR. MS. 1398. 051", sz: 7.2pt)
  t(118, 23, "Tr2. F4. 001. 石器皿", sz: 7.2pt)
  leader(118, 32, 128, 40)
  // 珠
  t(232, 56, "ZR. MS. 1398. 051", sz: 7.2pt)
  t(232, 66, "Tr2. F4. 009. 珠", sz: 7.2pt)
  leader(232, 46, 226, 42)
  // bonnet
  t(430, 30, "ZR. MS. 1398. 051", sz: 7.2pt)
  t(430, 40, "Tr2. F4. 005& 003", sz: 7.2pt)
  t(430, 50, "红玉髓 & 金 bonnet", sz: 7.2pt)
  leader(372, 40, 408, 40)
  // 陶器
  t(468, 146, "ZR. MS. 1398. 051", sz: 7.2pt)
  t(468, 156, "Tr2. F4. 007. 陶器", sz: 7.2pt)
  leader(452, 140, 424, 130)
  // 斧
  t(20, 212, "ZR. MS. 1398. 051", sz: 7.2pt)
  t(20, 222, "Tr2. F4. 002. 斧", sz: 7.2pt)
  leader(64, 204, 64, 210)
  // 金
  t(112, 290, "008. 金", sz: 7.5pt)
  leader(122, 280, 132, 268)
  // 银
  t(196, 322, "004. 银", sz: 7.5pt)
  leader(190, 316, 182, 312)
  // 饰板
  t(120, 450, "006. Plaque", sz: 7.5pt)
  leader(126, 440, 132, 428)
  // 珠串
  t(320, 418, "011. 珠", sz: 7.5pt)

  // ================= 右下：014 动物骨骼 =================
  let ab = ((352, 512), (378, 500), (404, 512), (426, 540), (430, 574), (412, 604), (380, 620),
    (350, 610), (336, 580), (338, 544))
  draw.line(..ab.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e2d8c0"), stroke: rgb("#8a7c60"))
  // 骨骼（多根长骨 + 关节）
  for k in range(6) {
    let x0 = 350 + k * 10
    let y0 = 528 + calc.rem(k, 3) * 12
    draw.line(P(x0, y0), P(x0 + 18, y0 + 56), stroke: (paint: rgb("#9a8a6a"), thickness: 5pt))
    draw.circle(P(x0 + 18, y0 + 56), radius: 6 * u, fill: rgb("#d2c4a4"), stroke: rgb("#7a6c50"))
    draw.circle(P(x0, y0), radius: 6 * u, fill: rgb("#d2c4a4"), stroke: rgb("#7a6c50"))
  }
  // 肋骨弧
  for k in range(4) { draw.hobby(P(368 + k * 8, 566), P(392 + k * 8, 584), P(420 + k * 6, 578), stroke: (paint: rgb("#9a8a6a"), thickness: 2.4pt)) }
  t(400, 630, "014. 动物骨骼", sz: 7.5pt)

  // ================= 右下：015 陶片 =================
  draw.line(P(388, 668), P(404, 656), P(426, 662), P(438, 682), P(430, 704), P(406, 712),
    P(388, 698), close: true, fill: rgb("#b08a5c"), stroke: rgb("#5a4426"))
  draw.line(P(394, 676), P(412, 668), P(424, 678), P(418, 696), P(400, 694), close: true,
    fill: rgb("#d0aa74"), stroke: rgb("#6a5230"))
  draw.line(P(404, 660), P(410, 706), stroke: (paint: rgb("#5a4426"), thickness: 2pt))
  t(414, 730, "015. 陶器", sz: 7.5pt)

  // ================= 比例尺 50 cm =================
  let sx0 = 190
  let sy = 472
  for k in range(6) {
    draw.rect(P(sx0 + k * 22, sy), P(sx0 + (k + 1) * 22, sy + 6),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f0f0f0") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.4pt))
  }
  t(240, 494, "50 cm", sz: 8.5pt)

  // ================= 右上指北针 =================
  draw.circle(P(494, 34), radius: 22 * u, fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(494, 48), P(494, 18), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(494, 18), P(486, 38), P(494, 32), P(502, 38), close: true, fill: ink, stroke: none)
  t(494, 60, "N", sz: 7pt)
})
