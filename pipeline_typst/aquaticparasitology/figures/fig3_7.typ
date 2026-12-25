// =====================================================================
// 图 3.7  粘孢子虫（Myxosporea）系统发生树与主要分支
// 原图 1670 x 1530 px；坐标沿用原图像素（左上原点，y 向下）。
// 背景色块：青绿 = 寡毛类感染谱系；蓝紫 = 多毛类感染谱系；
// 浅橙 = Sphaerospora sensu stricto；粉红 = Malacosporea。
// =====================================================================
#set page(width: 20cm, height: 18.323cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1530
#let u = 20cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9pt, fill: black, bold: false, ang: 0deg, anchor: "center") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, rotate(ang, reflow: true, body)), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: none, n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let branch(pts, w: 3.2 * px) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: w + rgb("#222222"))
#let twig(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 2.6 * px + rgb("#222222"))
// 孢子图标通用：灰白外形 + 白色极囊（带细线）
#let polar(cx, cy, rx, ry, ang: 0deg) = {
  ell(cx, cy, rx, ry, fill: rgb("#fbfbfb"), stroke: rgb("#555555"), sw: 1.1pt, angle: ang)
  ell(cx, cy, rx * 0.62, ry * 0.66, fill: rgb("#e6e6e6"), stroke: none, angle: ang)
  ell(cx, cy, rx * 0.3, ry * 0.34, fill: rgb("#ffffff"), stroke: rgb("#888888"), sw: 0.7pt, angle: ang)
  circ(cx, cy, ry * 0.16, fill: rgb("#c9c9c9"))
}
#let sporebody(pts, fill: rgb("#d9d9d9")) = blob(pts, fill: fill, stroke: 1.4pt + rgb("#444444"))
// 一簇分枝（用于展示末端分枝）
#let twigs(base-x, base-y, dir-x, dir-y, len: 120, n: 6, seed: 0) = {
  for k in range(n) {
    let t = (k + 0.5) / n
    let bx = base-x + dir-x * t * len
    let by = base-y + dir-y * t * len
    let side = if calc.rem(k, 2) == 0 { 1 } else { -1 }
    let l = 26 + calc.rem(k * 13 + seed, 20)
    twig(bx, by, bx - dir-y * side * l * 0.8 + dir-x * l * 0.4, by + dir-x * side * l * 0.8 + dir-y * l * 0.4)
    twig(bx + dir-x * 6, by + dir-y * 6, bx - dir-y * side * l * 0.5 - dir-x * 12, by + dir-x * side * l * 0.5 - dir-y * 12)
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (20cm, -18.323cm), fill: white, stroke: none)

  // ===================== 1. 背景类群色块 =====================
  // 寡毛类感染谱系（青绿大叶）
  blob(((24, 520), (70, 330), (170, 190), (330, 90), (520, 34), (700, 50), (830, 110), (930, 230), (1010, 360), (1060, 520), (1020, 700), (920, 840), (750, 960), (620, 1060), (520, 1080), (470, 1040), (330, 980), (200, 880), (100, 740), (40, 630)), fill: rgb("#a9e0d2"))
  // 内部深色亚叶
  blob(((90, 520), (150, 330), (300, 210), (460, 170), (560, 250), (540, 430), (430, 560), (420, 720), (300, 840), (160, 800), (100, 680)), fill: rgb("#86d2c2"))
  blob(((330, 220), (400, 130), (520, 90), (620, 130), (600, 280), (540, 420), (430, 400), (340, 340)), fill: rgb("#86d2c2"))
  blob(((470, 110), (560, 80), (660, 100), (760, 150), (760, 300), (650, 380), (560, 320), (480, 260)), fill: rgb("#9ad8ca"))
  blob(((470, 760), (560, 740), (660, 760), (700, 840), (640, 920), (540, 920), (470, 860)), fill: rgb("#86d2c2"))
  blob(((810, 340), (880, 280), (980, 300), (1030, 390), (1010, 540), (940, 640), (860, 600), (800, 500)), fill: rgb("#86d2c2"))

  // 多毛类感染谱系（蓝紫大叶）
  blob(((850, 90), (940, 40), (1080, 26), (1250, 34), (1440, 60), (1600, 140), (1662, 280), (1640, 440), (1560, 600), (1420, 720), (1280, 800), (1100, 820), (960, 760), (880, 640), (1000, 500), (960, 340), (860, 220)), fill: rgb("#a8bce8"))
  blob(((920, 90), (1020, 60), (1140, 70), (1180, 160), (1160, 280), (1080, 360), (980, 360), (920, 280)), fill: rgb("#8aa4e0"))
  blob(((1080, 60), (1200, 50), (1300, 70), (1320, 180), (1260, 320), (1160, 380), (1070, 330), (1060, 200)), fill: rgb("#8aa4e0"))
  blob(((1230, 80), (1340, 70), (1420, 100), (1440, 220), (1380, 340), (1290, 380), (1220, 320), (1210, 200)), fill: rgb("#8aa4e0"))
  blob(((1360, 160), (1480, 140), (1620, 180), (1660, 300), (1620, 460), (1520, 580), (1400, 640), (1320, 660), (1280, 520), (1340, 380), (1300, 260)), fill: rgb("#8aa4e0"))
  blob(((1280, 580), (1380, 560), (1480, 590), (1520, 660), (1460, 740), (1350, 760), (1270, 710)), fill: rgb("#8aa4e0"))

  // Sphaerospora sensu stricto（浅橙）
  blob(((930, 980), (1020, 920), (1160, 900), (1300, 920), (1400, 980), (1420, 1080), (1360, 1160), (1220, 1190), (1060, 1170), (960, 1110), (910, 1040)), fill: rgb("#f5dcc0"))
  blob(((1000, 1000), (1100, 950), (1240, 950), (1330, 1000), (1310, 1080), (1200, 1100), (1060, 1080), (990, 1040)), fill: rgb("#efd0ac"))
  // Malacosporea（粉红）
  blob(((860, 1200), (960, 1150), (1100, 1140), (1240, 1160), (1310, 1220), (1300, 1300), (1200, 1360), (1060, 1370), (930, 1340), (860, 1280)), fill: rgb("#f0b0b8"))
  blob(((960, 1210), (1060, 1170), (1180, 1180), (1240, 1240), (1200, 1300), (1080, 1310), (980, 1280)), fill: rgb("#ea9aa8"))

  // ===================== 2. 系统发生树（黑色） =====================
  // 主干
  branch(((555, 1520), (570, 1420), (600, 1300), (630, 1160), (660, 1000), (690, 860), (700, 720), (720, 560), (730, 420), (720, 300), (718, 250)), w: 3.6 * px)
  // Malacosporea 支
  branch(((600, 1280), (680, 1220), (800, 1190), (940, 1196), (1080, 1204)), w: 3 * px)
  twigs(980, 1196, 1, -0.1, len: 90, n: 5, seed: 2)
  // Sphaerospora 支
  branch(((628, 1130), (740, 1060), (860, 1010), (1000, 990), (1150, 985)), w: 3 * px)
  twigs(1010, 992, 0.9, 0.4, len: 80, n: 5, seed: 4)
  // 多毛类感染谱系（Polychaete）主支
  branch(((664, 1004), (800, 920), (940, 810), (1080, 690), (1200, 580), (1330, 480), (1450, 400)), w: 3.2 * px)
  twigs(1000, 760, 0.8, -0.5, len: 70, n: 4, seed: 1)
  // Bipteria 支
  branch(((1060, 700), (1180, 690), (1280, 680), (1380, 650), (1410, 630)), w: 2.8 * px)
  twigs(1230, 684, 1, -0.2, len: 60, n: 3, seed: 3)
  // Ceratomyxa 支（长弯孢子）
  branch(((1290, 500), (1330, 450), (1360, 420)), w: 2.8 * px)
  // 多毛类上部各支（Marine Myxidium / Marine urinary / Ceratonova / Kudoa）
  branch(((960, 790), (1010, 660), (1020, 520), (1010, 400), (990, 300), (985, 250)), w: 2.8 * px)  // Ceratonova
  branch(((1050, 720), (1100, 600), (1160, 470), (1220, 360), (1240, 290)), w: 2.8 * px)  // Marine urinary
  twigs(1210, 340, 0.4, 0.4, len: 60, n: 4, seed: 5)
  branch(((1110, 650), (1200, 540), (1280, 430), (1340, 320), (1352, 270)), w: 2.8 * px)  // Marine Myxidium
  twigs(1320, 340, 0.6, 0.4, len: 60, n: 4, seed: 6)
  branch(((1000, 640), (1020, 500), (1040, 380), (1058, 260), (1070, 210)), w: 2.8 * px)  // Kudoa
  twigs(1062, 220, 0, 1, len: 60, n: 4, seed: 7)

  // 青绿侧各支
  branch(((700, 880), (660, 800), (620, 700), (580, 600), (520, 560), (430, 540), (340, 545)), w: 3 * px)  // Myxobolus
  twigs(430, 540, -1, 0, len: 230, n: 11, seed: 2)
  twigs(360, 540, -0.5, 1, len: 150, n: 7, seed: 4)
  twigs(360, 540, -0.5, -1, len: 130, n: 6, seed: 6)
  branch(((700, 880), (660, 830), (600, 800), (545, 795)), w: 2.8 * px)  // Paramyxidium
  branch(((700, 660), (640, 570), (590, 470), (555, 400), (525, 355)), w: 2.8 * px)  // Freshwater urinary
  twigs(570, 440, -0.8, -0.5, len: 70, n: 4, seed: 1)
  branch(((710, 500), (700, 420), (660, 360), (630, 350)), w: 2.8 * px)  // Myxidium lieberkuehni
  twigs(680, 380, 0.2, -0.9, len: 50, n: 3, seed: 2)
  branch(((722, 300), (710, 220), (705, 160), (705, 250)), w: 2.8 * px)  // Freshwater gall bladder
  twigs(708, 180, -0.7, -0.6, len: 110, n: 5, seed: 3)
  twigs(718, 190, 0.7, -0.6, len: 100, n: 5, seed: 4)
  branch(((740, 880), (800, 800), (840, 720), (860, 600), (862, 500), (860, 445)), w: 2.8 * px)  // Chloromyxum s.l.
  branch(((840, 720), (890, 650), (930, 580), (962, 510), (990, 450)), w: 2.8 * px)  // Chloromyxum s.s.
  twigs(900, 660, 1, -0.1, len: 60, n: 3, seed: 5)

  // ===================== 3. 孢子形态图标 =====================
  // Myxobolus（大卵形，内部两大白叶）
  sporebody(((292, 500), (340, 512), (374, 552), (384, 600), (372, 646), (336, 674), (296, 668), (268, 632), (258, 578), (268, 530)))
  polar(304, 558, 30, 36, ang: -10deg)
  polar(340, 612, 28, 36, ang: 10deg)
  // Paramyxidium（横卵形，4 极囊）
  sporebody(((468, 784), (520, 770), (568, 780), (586, 806), (560, 832), (508, 838), (466, 826), (452, 806)))
  polar(492, 806, 16, 12, ang: -10deg)
  polar(526, 806, 16, 12, ang: 6deg)
  polar(556, 806, 14, 11, ang: 10deg)
  polar(472, 806, 12, 10, ang: 0deg)
  // Freshwater urinary（卵圆，4 极囊 + 细丝）
  sporebody(((440, 280), (490, 270), (540, 290), (556, 326), (534, 356), (486, 362), (444, 344), (428, 310)))
  polar(468, 300, 18, 14, ang: -20deg)
  polar(506, 318, 18, 14, ang: 15deg)
  polar(486, 340, 16, 12, ang: -10deg)
  twig(430, 300, 386, 282); twig(430, 322, 388, 318); twig(440, 344, 398, 354)
  // Myxidium lieberkuehni（梭形，两端极囊）
  sporebody(((575, 330), (615, 318), (660, 340), (664, 368), (628, 384), (590, 378), (568, 356)))
  polar(590, 362, 14, 10, ang: -20deg)
  polar(646, 350, 14, 10, ang: 20deg)
  twig(604, 386, 590, 420); twig(636, 384, 636, 418); twig(660, 360, 690, 360)
  // Freshwater gall bladder（横长，双叶极囊）
  sporebody(((632, 226), (676, 208), (734, 210), (772, 232), (760, 262), (708, 276), (658, 268), (632, 250)))
  polar(676, 242, 24, 16, ang: -6deg)
  polar(720, 240, 24, 16, ang: 4deg)
  // Chloromyxum s.l.（圆形，4 极囊）
  sporebody(((814, 420), (832, 378), (868, 366), (900, 386), (906, 424), (884, 456), (846, 462), (822, 444)))
  polar(844, 392, 14, 12); polar(876, 398, 14, 12); polar(846, 438, 14, 12); polar(880, 434, 14, 12)
  // Chloromyxum s.s.（卵形，4 极囊集中上部）
  sporebody(((958, 412), (974, 384), (996, 380), (1016, 398), (1020, 436), (1006, 464), (982, 470), (962, 452)))
  polar(980, 398, 11, 10); polar(1000, 400, 11, 10); polar(984, 422, 12, 10); polar(1004, 422, 12, 10)
  // Kudoa（四瓣花形）
  for p in ((1052, 150, 24, 18, -30deg), (1090, 150, 24, 18, 30deg), (1056, 190, 24, 18, -140deg), (1092, 190, 24, 18, 140deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#e4e4e4"), stroke: rgb("#555555"), sw: 1.2pt, angle: p.at(4))
    circ(p.at(0), p.at(1), 7, fill: rgb("#ffffff"), stroke: rgb("#888888"), sw: 0.7pt)
  }
  // Ceratonova（小梭形）
  sporebody(((952, 248), (978, 224), (1008, 212), (1012, 228), (990, 248), (964, 262)))
  polar(972, 246, 10, 6, ang: -24deg); polar(996, 228, 10, 6, ang: -24deg)
  // Marine urinary（卵形）
  sporebody(((1198, 230), (1216, 190), (1246, 178), (1270, 198), (1272, 244), (1254, 274), (1222, 280), (1202, 262)))
  polar(1226, 206, 14, 12); polar(1250, 206, 14, 12)
  twig(1240, 280, 1240, 318); twig(1230, 280, 1210, 312); twig(1250, 280, 1268, 310)
  // Marine Myxidium（横梭形）
  sporebody(((1290, 232), (1330, 220), (1380, 224), (1402, 240), (1366, 254), (1320, 252), (1290, 242)))
  polar(1318, 236, 14, 8); polar(1372, 236, 14, 8)
  // Ceratomyxa（长弯月形大孢子）
  sporebody(((1344, 444), (1380, 410), (1440, 372), (1520, 350), (1600, 344), (1642, 354), (1636, 370), (1580, 376), (1508, 386), (1448, 408), (1396, 446), (1358, 474), (1344, 460)))
  polar(1428, 392, 20, 14, ang: -28deg)
  polar(1466, 382, 20, 14, ang: -12deg)
  // Bipteria（圆角三角）
  sporebody(((1348, 622), (1352, 590), (1380, 574), (1410, 584), (1428, 612), (1418, 646), (1390, 664), (1362, 654)))
  polar(1384, 606, 14, 16); polar(1410, 618, 12, 14)
  // Sphaerospora（圆形）
  sporebody(((1098, 966), (1110, 924), (1144, 904), (1186, 906), (1214, 930), (1222, 968), (1206, 1004), (1172, 1018), (1130, 1012), (1104, 994)))
  polar(1140, 958, 20, 22); polar(1182, 958, 20, 22)
  // Malacosporea（圆形，4 黑点 + 中央灰色）
  sporebody(((1084, 1216), (1092, 1180), (1128, 1160), (1172, 1164), (1204, 1190), (1212, 1228), (1198, 1262), (1162, 1276), (1120, 1270), (1092, 1248)))
  circ(1118, 1196, 10, fill: rgb("#2e2e2e")); circ(1146, 1188, 10, fill: rgb("#2e2e2e"))
  circ(1136, 1224, 18, fill: rgb("#b8b8b8")); circ(1136, 1224, 8, fill: rgb("#6e6e6e"))
  circ(1150, 1254, 8, fill: rgb("#2e2e2e")); circ(1112, 1252, 8, fill: rgb("#2e2e2e"))

  // ===================== 4. 分支名称文字 =====================
  T(702, 52, [淡水], size: 9.5pt); T(702, 78, [胆囊], size: 9.5pt); T(702, 104, [分支], size: 9.5pt)
  T(546, 198, [Myxidium], size: 9.5pt); T(540, 224, [lieberkuehni], size: 9.5pt); T(520, 250, [分支], size: 9.5pt)
  T(352, 262, [淡水], size: 9.2pt, ang: -28deg); T(336, 290, [尿道], size: 9.2pt, ang: -28deg); T(320, 318, [分支], size: 9.2pt, ang: -28deg)
  T(806, 326, [Chloromyxum], size: 9.2pt); T(806, 352, [广义], size: 9.2pt); T(806, 378, [分支], size: 9.2pt)
  T(1036, 572, [Chloromyxum], size: 8.8pt, ang: 66deg); T(1056, 552, [狭义], size: 8.8pt, ang: 66deg); T(1076, 536, [分支], size: 8.8pt, ang: 66deg)
  T(340, 762, [Myxobolus 分支], size: 9.2pt, ang: 6deg)
  T(560, 850, [Paramyxidium 分支], size: 9.2pt, ang: 4deg)
  T(452, 926, [感染寡毛类谱系], size: 9.5pt, ang: 20deg)
  T(1148, 792, [感染多毛类谱系], size: 9.6pt, ang: -30deg)
  T(1046, 86, [Kudoa], size: 9.5pt); T(1044, 112, [分支], size: 9.5pt)
  T(1034, 284, [Ceratonova], size: 9.2pt, ang: -30deg)
  T(1196, 104, [海水], size: 9.5pt); T(1196, 130, [尿道], size: 9.5pt); T(1196, 156, [分支], size: 9.5pt)
  T(1348, 110, [海水], size: 9.5pt); T(1352, 136, [Myxidium], size: 9.5pt); T(1356, 162, [分支], size: 9.5pt)
  T(1508, 520, [Ceratomyxa 分支], size: 10pt, ang: 12deg)
  T(1436, 722, [Bipteria 分支], size: 9.2pt, ang: 10deg)
  T(1140, 1072, [Sphaerospora 狭义], size: 10pt, ang: -10deg)
  T(1120, 1312, [Malacosporea], size: 10pt, ang: 12deg)
})
