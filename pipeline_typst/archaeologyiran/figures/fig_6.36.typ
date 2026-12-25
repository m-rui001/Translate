// =====================================================================
// 图 6.36 —— Trench XXI 建筑平面（Archaic–Middle Susiana）
// 原图：figures/fig_6.36.jpg（1055×1048）
// 说明：黑色粗带 = Early Susiana Phase 2 墙体；斜线填充 = Early Susiana
//       Phase 1；密网格 = Archaic Susiana 3；浅灰点纹 = Middle Susiana。
//       方框数字为建筑编号（1–9），其余为空间/房屋编号与大比例高程值；
//       P22/P23、Q22/Q23 为探方坐标线；右上指北针，底部 0–5 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 1048
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let hatchc = rgb("#8a8a8a")
#let greyc = rgb("#929292")
#let ln = (paint: ink, thickness: 0.6pt)

// 空间编号
#let lbl(x, y, s, sz: 5.6pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 高程值
#let elev(x, y, s) = draw.content(P(x, y), text(size: 4.8pt)[#s], anchor: "center")
// 建筑编号方框
#let bldg(x, y, s) = {
  draw.rect(P(x - 9, y - 8), P(x + 9, y + 8), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  lbl(x, y, s, sz: 7pt)
}

// 黑色粗墙
#let bwall(pts, w: 13) = {
  for k in range(pts.len() - 1) {
    draw.line(P(pts.at(k).at(0), pts.at(k).at(1)), P(pts.at(k + 1).at(0), pts.at(k + 1).at(1)),
      stroke: (paint: ink, thickness: w * 1pt))
  }
}
// 斜线填充墙（Phase 1）：浅灰粗带 + 斜短线
#let hwall(pts, w: 13) = {
  for k in range(pts.len() - 1) {
    let a = pts.at(k)
    let b = pts.at(k + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#4a4a4a"), thickness: w * 1pt + 1pt))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#f0f0f0"), thickness: w * 1pt))
    // 沿墙布置斜线
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let n = calc.max(1, int(len / 7))
    let tx = dx / len
    let ty = dy / len
    let nx = -ty
    let ny = tx
    for j in range(n + 1) {
      let t = j / n
      let cx = a.at(0) + dx * t
      let cy = a.at(1) + dy * t
      draw.line(P(cx - nx * w * 0.4, cy - ny * w * 0.4), P(cx + nx * w * 0.4, cy + ny * w * 0.4),
        stroke: (paint: hatchc, thickness: 0.45pt))
    }
  }
}
// 密网格填充墙（Archaic Susiana 3）
#let gwall(pts, w: 12) = {
  for k in range(pts.len() - 1) {
    let a = pts.at(k)
    let b = pts.at(k + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#3a3a3a"), thickness: w * 1pt + 1pt))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#dcdcdc"), thickness: w * 1pt))
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let n = calc.max(1, int(len / 6))
    let tx = dx / len
    let ty = dy / len
    let nx = -ty
    let ny = tx
    for j in range(n + 1) {
      let t = j / n
      let cx = a.at(0) + dx * t
      let cy = a.at(1) + dy * t
      draw.line(P(cx - nx * w * 0.4, cy - ny * w * 0.4), P(cx + nx * w * 0.4, cy + ny * w * 0.4),
        stroke: (paint: rgb("#555555"), thickness: 0.4pt))
      draw.line(P(cx - tx * w * 0.4, cy - ty * w * 0.4), P(cx + tx * w * 0.4, cy + ty * w * 0.4),
        stroke: (paint: rgb("#555555"), thickness: 0.4pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 探方边界与坐标轴 =================
  // 外边界刻度（四周小齿）
  draw.line(P(130, 30), P(130, 1000), P(900, 1000), P(900, 30), P(130, 30), stroke: (paint: ink, thickness: 1pt))
  // 坐标分界线 P22/P23、Q22/Q23
  draw.line(P(0, 520), P(1050, 520), stroke: (paint: ink, thickness: 1pt))
  draw.line(P(640, 0), P(640, 1040), stroke: (paint: ink, thickness: 0.8pt))
  lbl(28, 505, "P22", sz: 10pt); lbl(28, 536, "P23", sz: 10pt)
  lbl(1022, 505, "Q22", sz: 10pt); lbl(1022, 536, "Q23", sz: 10pt)
  // 边界刻度齿
  for k in range(26) {
    let x = 150 + k * 30
    draw.line(P(x, 30), P(x, 38), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(x, 992), P(x, 1000), stroke: (paint: ink, thickness: 0.6pt))
  }
  for k in range(30) {
    let y = 50 + k * 31
    draw.line(P(130, y), P(138, y), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(892, y), P(900, y), stroke: (paint: ink, thickness: 0.6pt))
  }

  // ================= 左上：Building 2 区域（Phase 1 斜线墙） =================
  // 建筑 2 斜置小院（顶部）
  hwall(((300, 120), (360, 96), (372, 122), (350, 170), (316, 160)), w: 9)
  bldg(340, 160, "2")
  hwall(((372, 122), (470, 100), (480, 140), (410, 160)), w: 10)
  hwall(((470, 100), (540, 92), (560, 130), (510, 160)), w: 10)
  lbl(360, 128, "611", sz: 6pt)
  lbl(405, 180, "608N", sz: 6pt)
  lbl(350, 220, "608M", sz: 6.4pt)
  lbl(470, 190, "610", sz: 6pt)
  lbl(515, 235, "612S", sz: 6pt)
  lbl(490, 120, "617", sz: 6pt)
  lbl(548, 92, "618", sz: 6pt)
  lbl(515, 150, "612", sz: 6pt)
  lbl(548, 180, "605", sz: 6pt)
  lbl(600, 148, "614", sz: 6pt)
  // 顶部外缘墙线
  hwall(((300, 122), (250, 160), (270, 220)), w: 8)
  hwall(((372, 122), (390, 160), (420, 210)), w: 8)
  hwall(((560, 130), (570, 200), (560, 300)), w: 9)
  hwall(((620, 100), (700, 130), (720, 240)), w: 9)
  lbl(562, 302, "P22: 614", sz: 6pt)
  lbl(548, 240, "605", sz: 6pt)
  lbl(640, 176, "606N", sz: 6pt)
  lbl(668, 200, "606W", sz: 5.6pt)
  lbl(600, 230, "606", sz: 6pt)
  lbl(565, 134, "79.62", sz: 4.8pt)
  // 高程
  for (x, y, s) in ((176, 250, "80.16"), (210, 270, "630"), (268, 196, "80.39"), (320, 132, "79.77"),
      (404, 130, "80.03"), (340, 320, "79.76"), (466, 246, "79.24"), (444, 320, "612S"),
      (576, 84, "79.23"), (600, 292, "79.25"), (524, 300, "79.79"), (750, 150, "79.54"),
      (750, 232, "78.95"), (748, 280, "78.65"), (714, 330, "78.39"), (230, 320, "606")) {
    elev(x, y, s)
  }
  // 右上外墙（曲线与标注）
  hwall(((600, 60), (700, 108), (760, 180), (760, 300), (720, 400)), w: 8)
  lbl(720, 340, "604N", sz: 6pt)
  lbl(630, 360, "604", sz: 6pt)
  lbl(630, 400, "602", sz: 6pt)
  lbl(610, 320, "607W", sz: 6pt)

  // ================= 左中：Building 5（Phase 2 黑墙） =================
  bwall(((248, 240), (452, 228), (520, 300), (528, 470), (506, 510), (368, 520), (252, 460), (248, 240)), w: 14)
  // 内部隔墙
  bwall(((248, 292), (444, 280), (524, 340)), w: 10)
  bwall(((252, 350), (452, 340), (528, 400)), w: 10)
  bwall(((252, 402), (456, 392), (530, 452)), w: 10)
  bwall(((310, 248), (322, 460)), w: 10)
  bwall(((392, 236), (404, 512)), w: 10)
  bwall(((458, 232), (474, 504)), w: 10)
  bwall(((486, 280), (500, 486)), w: 9)
  // 各空间与高程
  lbl(286, 268, "606/608S", sz: 6pt)
  lbl(280, 330, "626NW", sz: 6pt)
  lbl(280, 376, "625SW", sz: 6pt)
  lbl(280, 420, "625E", sz: 6pt)
  lbl(276, 466, "621E", sz: 6pt)
  lbl(358, 344, "629N/629NE", sz: 5.6pt)
  lbl(356, 390, "621S", sz: 6pt)
  lbl(356, 428, "621W", sz: 6pt)
  lbl(356, 476, "621E", sz: 6pt)
  lbl(432, 400, "616N", sz: 6pt)
  lbl(432, 440, "616S", sz: 6pt)
  lbl(432, 486, "616S", sz: 5.6pt)
  lbl(304, 316, "626", sz: 6pt)
  lbl(404, 310, "5", sz: 8pt)
  draw.rect(P(396, 300), P(414, 320), fill: white, stroke: ln)
  lbl(404, 310, "5", sz: 8pt)
  // Heat 小圆
  draw.circle(P(360, 268), radius: 9 * u, fill: white, stroke: ink)
  lbl(396, 268, "受热", sz: 5.4pt)
  bldg(222, 344, "4")
  for (x, y, s) in ((300, 230, "80.62"), (338, 300, "81.05"), (320, 310, "80.54"),
      (420, 330, "81.10"), (432, 344, "80.93"), (474, 346, "80.40"),
      (278, 350, "80.51"), (280, 392, "80.52"), (594, 402, "607W"), (610, 416, "604")) {
    elev(x, y, s)
  }
  // 右下突出小间（621E 802）
  bwall(((476, 458), (546, 452), (552, 500), (482, 506), (476, 458)), w: 12)
  lbl(512, 482, "802", sz: 6pt)
  lbl(440, 470, "621E", sz: 6pt)
  lbl(520, 434, "Sunken 地面", sz: 5pt)

  // ================= 中部：Building 1 区域（左中下） =================
  gwall(((256, 530), (474, 522), (480, 636), (262, 644), (256, 530)), w: 10)
  gwall(((262, 552), (474, 546)), w: 8)
  gwall(((334, 528), (338, 640)), w: 9)
  gwall(((404, 524), (408, 636)), w: 9)
  gwall(((266, 590), (478, 584)), w: 7)
  gwall(((432, 546), (436, 632)), w: 8)
  lbl(300, 542, "602", sz: 5.6pt); lbl(356, 540, "603", sz: 6pt); lbl(386, 532, "604", sz: 6pt)
  lbl(376, 560, "802", sz: 6pt)
  lbl(300, 600, "805", sz: 6pt); lbl(378, 604, "504", sz: 6pt); lbl(452, 566, "802", sz: 6pt)
  lbl(452, 604, "502", sz: 6pt)
  lbl(288, 622, "610", sz: 6pt)
  lbl(300, 548, "602", sz: 5pt)
  lbl(292, 500, "601", sz: 5.6pt)
  lbl(272, 460, "601", sz: 5.6pt)
  lbl(370, 588, "501", sz: 5.6pt)
  lbl(360, 626, "612", sz: 6pt)
  lbl(456, 592, "86", sz: 5pt)
  lbl(332, 500, "81.40", sz: 4.8pt)
  lbl(360, 514, "81.47", sz: 4.8pt)
  lbl(410, 636, "81.84", sz: 4.8pt)
  lbl(330, 652, "81.03", sz: 4.8pt)
  lbl(420, 656, "81.75", sz: 4.8pt)
  lbl(304, 598, "81.25", sz: 4.8pt)
  // 左缘断墙
  gwall(((230, 432), (246, 540), (246, 620)), w: 10)
  lbl(212, 452, "80.35", sz: 4.8pt)
  lbl(190, 500, "81.32", sz: 4.8pt)
  lbl(190, 548, "81.65", sz: 4.8pt)

  // ================= 右中：Building 6 大院落（Phase 1 斜线墙） =================
  // 外圈
  hwall(((556, 480), (744, 432), (760, 500), (786, 470), (846, 486), (918, 566), (928, 760),
      (900, 800), (600, 760), (566, 700), (550, 540), (556, 480)), w: 14)
  // 内部横竖墙
  hwall(((606, 494), (612, 740)), w: 11)
  hwall(((690, 478), (700, 740)), w: 11)
  hwall(((756, 474), (776, 720)), w: 11)
  hwall(((560, 560), (800, 546), (918, 606)), w: 10)
  hwall(((600, 640), (820, 620), (920, 680)), w: 10)
  hwall(((604, 700), (800, 690), (904, 744)), w: 10)
  hwall(((830, 520), (930, 600)), w: 10)
  hwall(((840, 640), (926, 724)), w: 10)
  // 上缘突出
  hwall(((636, 430), (646, 486)), w: 9)
  hwall(((760, 372), (800, 408), (830, 428)), w: 9)
  // 建筑 6 方框
  draw.rect(P(700, 560), P(718, 580), fill: white, stroke: ln)
  lbl(709, 570, "6", sz: 8pt)
  // 房间标注
  for (x, y, s) in ((580, 512, "507"), (628, 530, "504"), (660, 510, "507"), (700, 508, "508/818"),
      (733, 500, "82"), (776, 512, "5"), (800, 470, "801"), (740, 452, "807"),
      (586, 546, "507"), (590, 586, "505"), (654, 572, "505"), (720, 578, "507"),
      (762, 560, "511/806"), (850, 540, "801N"), (878, 560, "802"),
      (576, 620, "503"), (642, 616, "502"), (712, 596, "501"), (790, 600, "807"),
      (852, 610, "804"), (884, 640, "808"), (896, 700, "810"),
      (616, 664, "606"), (720, 648, "504/703"), (800, 660, "807"), (880, 724, "809"),
      (712, 714, "509"), (712, 742, "501/805"), (800, 700, "807"), (880, 768, "814"),
      (650, 720, "803/813"), (608, 702, "502"), (630, 450, "604"), (790, 390, "804N"),
      (720, 394, "706"), (762, 410, "703"), (790, 418, "702"), (762, 436, "701"),
      (760, 410, "703"), (782, 438, "807"), (778, 454, "801")) {
    lbl(x, y, s, sz: 5.6pt)
  }
  draw.rect(P(692, 560), P(712, 580), fill: white, stroke: ln)
  lbl(702, 570, "6", sz: 8pt)
  // Heat 小圆（801N）
  for (hx, hy) in ((850, 556), (800, 702), (620, 730)) {
    draw.circle(P(hx, hy), radius: 8 * u, fill: rgb("#bdbdbd"), stroke: ink)
    lbl(hx + 26, hy, "受热", sz: 5pt)
  }
  // Cobble Pavement 区域（斜网格小块）
  for k in range(7) { for j in range(4) {
    let cx = 736 + k * 9 + j * 4
    let cy = 664 + j * 10
    draw.rect(P(cx, cy), P(cx + 7, cy + 8), fill: rgb("#d0d0d0"), stroke: (paint: rgb("#666666"), thickness: 0.35pt))
  } }
  lbl(820, 660, "卵石铺面", sz: 5.8pt)
  // Kiln
  draw.line(P(830, 452), P(852, 444), P(860, 462), P(846, 480), P(826, 472), close: true,
    fill: rgb("#d8d8d8"), stroke: ink)
  lbl(848, 492, "窑", sz: 5pt)
  // 椭圆坑（804N 附近）
  draw.line(P(700, 352), P(724, 344), P(746, 352), P(744, 370), P(718, 376), P(700, 366), close: true,
    stroke: ink)
  lbl(820, 360, "706", sz: 5.6pt)
  // 高程值
  for (x, y, s) in ((590, 500, "79.55"), (714, 458, "79.73"), (706, 478, "79.46"),
      (770, 352, "78.39"), (742, 330, "78.20"), (820, 372, "78.65"), (906, 676, "78.30"),
      (886, 770, "78.20"), (796, 700, "79.58"), (806, 720, "79.00"), (794, 610, "79.81"),
      (808, 632, "79.42"), (760, 576, "79.54"), (650, 592, "79.24"), (686, 630, "79.32"),
      (598, 650, "79.24"), (560, 640, "79.55"), (906, 764, "78.20"), (742, 462, "79.11"),
      (760, 600, "79.11"), (960, 640, "78.50")) {
    elev(x, y, s)
  }

  // ================= 右下：Building 7、8、9 区域 =================
  // Building 7（中部方框）
  draw.rect(P(770, 490), P(790, 508), fill: white, stroke: ln)
  lbl(780, 498, "7", sz: 8pt)
  // Building 8 区域（右下大建筑，Phase 2 黑墙）
  bwall(((648, 780), (900, 770), (940, 840), (980, 900), (980, 1000), (660, 980), (640, 860), (648, 780)), w: 14)
  bwall(((648, 840), (916, 830), (956, 884)), w: 11)
  bwall(((650, 900), (950, 890), (990, 950)), w: 11)
  bwall(((710, 776), (716, 976)), w: 11)
  bwall(((806, 772), (812, 976)), w: 11)
  bwall(((900, 774), (906, 986)), w: 11)
  draw.rect(P(690, 878), P(708, 898), fill: white, stroke: ln)
  lbl(699, 888, "8", sz: 8pt)
  for (x, y, s) in ((684, 806, "820"), (752, 806, "821"), (760, 846, "821"),
      (884, 806, "824"), (892, 846, "823"), (742, 916, "802"), (704, 922, "827"),
      (772, 922, "828"), (862, 910, "828"), (922, 920, "825"), (906, 814, "823"),
      (906, 862, "823"), (764, 846, "78.90"), (760, 866, "78.46"), (686, 842, "78.68"),
      (842, 874, "79.00")) {
    lbl(x, y, s, sz: 5.6pt)
  }
  // Building 9（右中下，小建筑）
  gwall(((862, 752), (940, 742), (952, 800), (884, 812), (862, 752)), w: 9)
  draw.rect(P(928, 690), P(948, 710), fill: white, stroke: ln)
  lbl(938, 700, "9", sz: 8pt)
  // 右侧零散结构与干沟
  draw.line(P(890, 772), P(940, 768), P(990, 790), P(1000, 850), P(970, 900), stroke: (paint: ink, thickness: 2pt))
  // 605/702/701 小间（下部中左）
  gwall(((580, 662), (624, 656), (628, 726), (584, 732), (580, 662)), w: 9)
  for (x, y, s) in ((600, 686, "502/605/701"), (596, 722, "811"), (614, 750, "502")) {
    lbl(x, y, s, sz: 5.2pt)
  }
  // 标石柱网（中部小干沟）
  bwall(((350, 650), (410, 646), (412, 700), (352, 704), (350, 650)), w: 11)
  // 底部中左：建筑基础（长条格栅，801S）
  bwall(((546, 780), (552, 900), (562, 960), (628, 960), (624, 900), (600, 782), (546, 780)), w: 10)
  for k in range(10) {
    draw.line(P(556 + k * 5, 786 + k * 16), P(608 + k * 1, 794 + k * 16), stroke: (paint: ink, thickness: 1.6pt))
  }
  lbl(560, 760, "801S", sz: 5.6pt)
  lbl(580, 980, "80.34", sz: 4.8pt)
  lbl(520, 782, "601", sz: 5.6pt)
  lbl(600, 972, "601", sz: 5.6pt)

  // ================= 左缘散落墙段与编号 =================
  bwall(((206, 732), (256, 736), (258, 760), (210, 756), (206, 732)), w: 12)
  lbl(300, 772, "603", sz: 5.6pt)
  lbl(266, 798, "607", sz: 5.6pt)
  lbl(168, 762, "605", sz: 5.6pt)
  lbl(270, 878, "603", sz: 5.6pt)
  lbl(458, 830, "606W", sz: 5.6pt)
  lbl(444, 862, "601", sz: 5.6pt)
  // 左侧断线
  for (x, y) in ((206, 806), (300, 900), (230, 960), (470, 760)) {
    draw.line(P(x, y), P(x + 28, y - 4), stroke: (paint: ink, thickness: 1.2pt))
  }
  lbl(480, 520, "P22", sz: 4.8pt)
  lbl(452, 640, "探沟 XXI", sz: 7pt)

  // ================= 图例 =================
  let ly = 884
  let lx = 40
  // Middle Susiana
  draw.rect(P(lx, ly), P(lx + 36, ly + 16), fill: rgb("#c8c8c8"), stroke: ln)
  for k in range(6) { draw.circle(P(lx + 4 + k * 6, ly + 5), radius: 1 * u, fill: rgb("#666666"), stroke: none) }
  lbl(lx + 46, ly + 8, "苏西亚纳中期", sz: 7.5pt)
  // Early Susiana Phase 2
  draw.rect(P(lx, ly + 26), P(lx + 36, ly + 42), fill: ink, stroke: ln)
  lbl(lx + 46, ly + 34, "苏西亚纳早期, 第 2 期", sz: 7.5pt)
  // Early Susiana Phase 1
  draw.rect(P(lx, ly + 52), P(lx + 36, ly + 68), fill: rgb("#f0f0f0"), stroke: ln)
  for k in range(4) { draw.line(P(lx + 4 + k * 9, ly + 66), P(lx + 12 + k * 9, ly + 54), stroke: hatchc) }
  lbl(lx + 46, ly + 60, "苏西亚纳早期, 第 1 期", sz: 7.5pt)
  // Archaic Susiana 3
  draw.rect(P(lx, ly + 78), P(lx + 36, ly + 94), fill: rgb("#dcdcdc"), stroke: ln)
  for k in range(4) {
    draw.line(P(lx + 4 + k * 9, ly + 80), P(lx + 4 + k * 9, ly + 92), stroke: rgb("#555555"))
    draw.line(P(lx, ly + 84 + k * 3), P(lx + 36, ly + 84 + k * 3), stroke: rgb("#555555"))
  }
  lbl(lx + 46, ly + 86, "苏西亚纳古风期 3", sz: 7.5pt)
  // Building Designation
  draw.rect(P(lx, ly + 104), P(lx + 16, ly + 120), fill: white, stroke: ln)
  lbl(lx + 8, ly + 112, "1", sz: 8pt)
  lbl(lx + 34, ly + 112, "建筑 Designation", sz: 7.5pt)

  // 图题
  draw.content(P(384, 930), text(size: 11pt)[探沟 XXI], anchor: "center")
  draw.content(P(384, 958), text(size: 9pt)[苏西亚纳古风期至中期], anchor: "center")
  draw.content(P(384, 982), text(size: 9pt)[建筑], anchor: "center")

  // 比例尺 0–5 m
  let sx0 = 350
  let sy = 1026
  draw.line(P(sx0, sy), P(sx0 + 180, sy), stroke: (paint: ink, thickness: 1.5pt))
  for k in range(4) {
    draw.line(P(sx0 + k * 45, sy - 8), P(sx0 + k * 45, sy + 8), stroke: (paint: ink, thickness: 1pt))
  }
  draw.rect(P(sx0 + 90, sy - 4), P(sx0 + 135, sy + 4), fill: ink, stroke: none)
  lbl(sx0, sy + 18, "0", sz: 7pt)
  lbl(sx0 + 180, sy + 18, "5 m", sz: 7pt)

  // ================= 指北针 =================
  draw.line(P(922, 120), P(922, 40), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(922, 40), P(912, 70), P(922, 62), P(932, 70), close: true, fill: ink, stroke: none)
  lbl(922, 26, "N", sz: 10pt)
})
