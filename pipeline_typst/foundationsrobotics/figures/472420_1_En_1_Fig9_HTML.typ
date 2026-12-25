#import "@preview/cetz:0.5.3": draw
// 图 1.9  特斯拉「移动船只控制机构」美国专利 613,809 图 2（原图 1181×776）
// 语义：专利图纸页面：中央为船体纵向剖面图（Fig. 2），内部有电机/泵/储罐/螺旋桨与
//       各处引线字母标号；左右两侧边缘为旋转 90° 的专利题头、日期与签名文字。
#import "_kit.typ": *

#fig(1181, 776, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, arc, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.arc, h.txt, h.curve)
  rect(0, 0, 1181, 776, fill: white)
  let inkc = rgb("#111111")
  let thin = st(inkc, 2pt)
  let hatch = st(rgb("#333333"), 0.7pt)

  // ---------- 船体外形 ----------
  // 甲板与外壳
  let hull = ((150, 300), (150, 380), (210, 420), (250, 470), (290, 610), (360, 660), (520, 686),
              (760, 690), (900, 686), (1010, 660), (1060, 600), (1090, 520), (1100, 450), (1100, 380),
              (1040, 372), (1010, 400), (900, 410), (720, 414), (520, 412), (360, 404), (270, 388), (210, 372), (150, 372))
  curve(hull, fill: white, stroke: thin, close: true)
  // 船壳剖面斜线（底部厚层）
  let hullband = ((230, 430), (290, 610), (360, 660), (520, 686), (760, 690), (900, 686), (1010, 660),
                  (1060, 600), (1080, 530), (1060, 540), (1020, 610), (900, 634), (760, 640), (540, 636),
                  (400, 612), (340, 560), (296, 452))
  curve(hullband, fill: white, stroke: thin, close: true)
  for i in range(0, 26) {
    let x = 320 + i * 28
    ln((x, 626 + calc.rem(i, 4) * 3), (x + 14, 676 + calc.rem(i, 3) * 3), stroke: hatch)
  }
  // 船首斜线区（左侧船首）
  for i in range(0, 10) {
    ln((188 + i * 8, 310 + i * 2), (174 + i * 8, 362 + i * 2), stroke: hatch)
  }
  // 船尾斜线区（右侧）
  for i in range(0, 14) {
    ln((1030 - i * 3, 384 + i * 5), (1054 - i * 3, 390 + i * 5), stroke: hatch)
  }

  // ---------- 甲板上方穹顶/船舱与三根桅杆 ----------
  // 中央圆顶船楼
  let dome = ((300, 300), (340, 250), (420, 226), (520, 224), (620, 236), (700, 268), (760, 300),
              (780, 320), (760, 344), (620, 334), (480, 330), (360, 334), (306, 326))
  curve(dome, fill: white, stroke: thin, close: true)
  for i in range(0, 30) {
    let x = 320 + i * 15
    let y = 300 - calc.sin((i / 30) * 180deg) * 66
    ln((x, y + 6), (x + 8, 330), stroke: hatch)
  }
  // 桅杆 r（左）、r'（右）与中间三根带球形顶的杆 P, P', P''
  ln((214, 140), (214, 306), stroke: thin)
  txt(188, 252, [$r$], size: 11pt)
  ln((1046, 132), (1046, 292), stroke: thin)
  txt(1054, 260, [$r$], size: 11pt)
  // 中间杆（带小圆球）
  for (x, y0) in ((420, 110), (620, 134), (790, 150)) {
    ln((x, y0 + 20), (x, 306), stroke: st(inkc, 1.6pt))
    circle(x, y0, 8, fill: white, stroke: thin)
  }
  txt(392, 84, [$P$], size: 11pt)
  txt(596, 106, [$P'$], size: 11pt)
  txt(770, 126, [$P''$], size: 11pt)
  // 中央管 D'（顶部横杆 + 竖管）
  ln((540, 46), (608, 46), stroke: thin)
  ln((568, 46), (568, 248), stroke: thin)
  txt(576, 170, [$D'$], size: 11pt)
  txt(572, 34, [$D''$], size: 11pt)
  ln((568, 248), (568, 302), stroke: thin)

  // ---------- 船舱内部机械 ----------
  // 竖直大管 D 与左右隔舱
  rect(470, 350, 560, 648, fill: white, stroke: thin)
  ellipse(515, 520, 64, 136, fill: white, stroke: thin)
  // 隔板
  for x in (400, 430, 590, 616, 636, 660, 686, 850, 874) {
    ln((x, 380), (x, 560), stroke: thin)
  }
  // 左侧泵/电机箱 G 等
  rect(300, 360, 388, 552, fill: white, stroke: thin)
  rect(330, 390, 386, 470, fill: white, stroke: thin)
  rect(310, 474, 380, 540, fill: white, stroke: thin)
  // 上方小轮与泵
  rect(388, 286, 446, 326, fill: white, stroke: thin)
  rect(330, 286, 380, 318, fill: white, stroke: thin)
  // 中部控制箱
  rect(560, 270, 646, 350, fill: white, stroke: thin)
  rect(574, 288, 624, 342, fill: white, stroke: thin)
  // 中央电机组 D（带圆盘）
  circle(606, 444, 54, fill: white, stroke: thin)
  circle(606, 444, 42, fill: white, stroke: thin)
  for i in range(0, 12) {
    let a = (i * 30) * 1deg
    ln((606 + 28 * calc.cos(a), 444 + 28 * calc.sin(a)), (606 + 42 * calc.cos(a), 444 + 42 * calc.sin(a)), stroke: st(inkc, 1.4pt))
  }
  // 水平传动轴
  ln((386, 500), (520, 520), stroke: st(inkc, 5pt))
  ln((560, 520), (840, 530), stroke: st(inkc, 5pt))
  // 右侧泵组 E、E'
  for x in (650, 700, 760) {
    ln((x, 420), (x, 560), stroke: thin)
  }
  // 螺旋桨区 B（左侧船尾外）
  pl(((52, 374), (150, 360), (164, 388), (150, 416), (52, 404)), fill: white, stroke: thin, close: true)
  txt(100, 380, [$F'$], size: 11pt)
  // 轴与螺旋桨
  ln((72, 420), (150, 420), stroke: thin)
  ln((72, 420), (96, 388), stroke: thin)
  ln((72, 420), (96, 452), stroke: thin)
  circle(72, 420, 10, fill: white, stroke: thin)
  // 右侧网格/散热器
  rect(880, 420, 990, 560, fill: white, stroke: thin)
  for i in range(0, 9) {
    ln((888 + i * 12, 426), (888 + i * 12, 554), stroke: st(inkc, 1.2pt))
  }
  // 右侧水箱/舱室 B
  rect(990, 420, 1044, 560, fill: white, stroke: thin)
  // 水波纹（船底）
  for i in range(0, 9) {
    curve(((470 + i * 22, 600), (482 + i * 22, 590), (494 + i * 22, 600), (506 + i * 22, 590)), stroke: st(inkc, 1pt))
    curve(((630 + i * 22, 600), (642 + i * 22, 590), (654 + i * 22, 600), (666 + i * 22, 590)), stroke: st(inkc, 1pt))
  }

  // ---------- 部件字母标注 ----------
  let lab(x, y, s, sz: 11pt) = { txt(x, y, s, size: sz, fill: inkc, font: "Times New Roman") }
  lab(258, 346, [L])
  lab(372, 338, [$F'$])
  lab(366, 306, [$A'$])
  lab(272, 300, [$F$])
  lab(238, 450, [$G'$])
  lab(178, 394, [$r$])
  lab(382, 440, [$H$])
  lab(292, 480, [G])
  lab(420, 402, [$A$])
  lab(336, 238, [$F'$])
  lab(300, 328, [$E$])
  lab(436, 482, [$B$])
  lab(508, 352, [A])
  lab(560, 352, [$K'$])
  lab(592, 430, [$C$])
  lab(536, 462, [$M$])
  lab(512, 570, [D])
  lab(632, 372, [$M'$])
  lab(704, 352, [$E$])
  lab(700, 500, [$E$])
  lab(824, 352, [C])
  lab(930, 352, [$K$])
  lab(986, 470, [$G$])
  lab(1060, 452, [$A$])
  lab(1046, 486, [B])
  lab(1006, 600, [$B$])
  lab(524, 712, [$P$])
  lab(516, 64, [$L$])
  lab(354, 272, [$L$])
  lab(588, 452, [$A$])

  // Fig. 2
  txt(300, 96, [图 2.], size: 17pt, fill: inkc, font: "Times New Roman", style: "italic")

  // ---------- 右缘竖排专利题头（顺时针旋转 90°，自上而下阅读） ----------
  let vtxt(x, y, s, sz: 11pt, weight: "bold") = {
    draw.content(P(x, y), anchor: "center", rotate(90deg, reflow: true, text(size: sz, fill: inkc, font: "Times New Roman", weight: weight, s)))
  }
  vtxt(1110, 40, [（第 613,809 号。）], sz: 10pt)
  vtxt(1136, 250, [N. 特斯拉。], sz: 12pt)
  vtxt(1162, 330, [用于控制运动船舶机构的控制方法和装置], sz: 10pt)
  vtxt(1186, 310, [或车辆。], sz: 10pt)
  vtxt(1150, 690, [（无模型。）], sz: 10pt, weight: "regular")
  vtxt(1126, 690, [共 6 页——第 2 页。], sz: 10pt, weight: "regular")
  vtxt(1044, 16, [1898 年 11 月 8 日获得专利。], sz: 10pt, weight: "regular")

  // ---------- 左缘竖排签名（逆时针旋转 -90°，自下而上阅读） ----------
  let htxt(x, y, s, sz: 9pt, style: "normal") = {
    draw.content(P(x, y), anchor: "center", rotate(-90deg, reflow: true, text(size: sz, fill: inkc, font: "Times New Roman", style: style, s)))
  }
  htxt(34, 90, [见证人：], sz: 9.5pt)
  htxt(58, 100, [M. H. Moore], sz: 12pt, style: "italic")
  htxt(88, 72, [Geo. H. Strong.], sz: 12pt, style: "italic")
  htxt(30, 600, [发明人：], sz: 9.5pt)
  htxt(48, 690, [Nikola Tesla], sz: 12pt, style: "italic")
  htxt(76, 640, [代表：], sz: 9pt)
  htxt(96, 650, [G. W. Sheffield], sz: 11pt, style: "italic")
  htxt(118, 690, [代理人。], sz: 9.5pt)
})
