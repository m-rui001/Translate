// =====================================================================
// 图 5.8  复殖吸虫成虫解剖结构对比（a 与 b 两种体形）
// 原图 1250 x 930 px；坐标沿用原图像素（左上原点，y 向下）。
// a：长梭形体形（P 咽，VI 卵黄腺，TE 精巢，UT 子宫，OV 卵巢，
//    SD 受精囊管/卵模管，VA 阴道，ED 射精管）；
// b：具边缘分叶的体形（A 顶端吸盘，TE 精巢，VO 卵黄管/卵模区，
//    UT 子宫，VA 阴道，OV 卵巢，R 阴茎囊/受精囊）。
// =====================================================================
#set page(width: 14cm, height: 10.416cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 930
#let u = 14cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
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
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#2e2e2e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.6pt + rgb("#2e2e2e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)
// 标注：水平引线 + 箭头 + 文字
#let lab(x1, y1, x2, y2, txt, size: 11pt, left: false) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 2.2pt + rgb("#1e1e1e"))
  let ang = calc.atan2(y2 - y1, x2 - x1) / 1rad
  let hl = 13
  draw.line(
    P(x2, y2),
    P(x2 - calc.cos(ang * 1deg) * hl - calc.sin(ang * 1deg) * hl * 0.55, y2 - calc.sin(ang * 1deg) * hl + calc.cos(ang * 1deg) * hl * 0.55),
    P(x2 - calc.cos(ang * 1deg) * hl + calc.sin(ang * 1deg) * hl * 0.55, y2 - calc.sin(ang * 1deg) * hl - calc.cos(ang * 1deg) * hl * 0.55),
    close: true, fill: rgb("#1e1e1e"), stroke: none)
  T(if left { x1 - 10 } else { x1 + 10 }, y1, txt, size: size, bold: true, anchor: if left { "east" } else { "west" })
}

#context canvas({
  draw.rect((0pt, 0pt), (14cm, -10.416cm), fill: white, stroke: none)
  T(14, 26, [a], size: 15pt, bold: true, anchor: "west")
  T(700, 26, [b], size: 15pt, bold: true, anchor: "west")

  // ===================== a：长梭形虫体 =====================
  let bodya = ((332, 32), (370, 48), (420, 140), (452, 260), (474, 400), (486, 540), (476, 680), (450, 790), (410, 870), (370, 908), (340, 920), (312, 910), (280, 876), (244, 796), (212, 684), (188, 548), (182, 410), (194, 270), (220, 152), (262, 62), (300, 36))
  blob(bodya, fill: rgb("#efe0a8"), stroke: 2.4pt + rgb("#3e3a2e"))
  // 体腔浅色内区
  blob(((332, 60), (392, 110), (432, 230), (452, 370), (458, 500), (450, 630), (424, 740), (386, 830), (350, 876), (334, 884), (304, 860), (268, 782), (240, 678), (218, 548), (212, 418), (224, 290), (252, 176), (288, 88)), fill: rgb("#f6ecc4"), stroke: none)
  // VI：两侧卵黄腺（深灰椭圆，成列）
  for k in range(30) {
    let t = k / 29
    let yy = 92 + t * 690
    let xxl = 200 + t * 60 + 16 * calc.sin(t * 9)
    let xxr = 462 - t * 42 + 14 * calc.sin(t * 9 + 1)
    ell(xxl, yy, 14, 10, fill: rgb("#4e4e48"), stroke: rgb("#2e2e2e"), sw: 1pt, angle: 60deg)
    ell(xxr, yy + 6, 14, 10, fill: rgb("#4e4e48"), stroke: rgb("#2e2e2e"), sw: 1pt, angle: -60deg)
  }
  // P：咽（顶端）
  ell(332, 46, 16, 20, fill: rgb("#d8b048"), stroke: rgb("#3e3a2e"), sw: 1.8pt)
  for k in range(6) {
    draw.line(P(320 + k * 4, 32), P(320 + k * 4, 60), stroke: 1.2pt + rgb("#6e5a20"))
  }
  // 肠道（两条纵行细管，淡色）
  curve(((330, 66), (326, 160), (318, 300), (314, 480), (316, 640), (320, 760), (324, 840)), stroke: 6pt + rgb("#d8c888"))
  curve(((330, 66), (326, 160), (318, 300), (314, 480), (316, 640), (320, 760), (324, 840)), stroke: 1.4pt + rgb("#6e6238"))
  // UT：子宫（黄褐色粗管，S 形盘旋）
  let utp = ((330, 78), (336, 130), (376, 178), (408, 198), (336, 230), (262, 268), (262, 300), (340, 322), (412, 352), (262, 396), (246, 444), (344, 462), (412, 486), (270, 536), (246, 588), (322, 606), (386, 614), (344, 648), (294, 674), (268, 720), (300, 760), (350, 770))
  curve(utp, stroke: 18pt + rgb("#c8a244"))
  curve(utp, stroke: 13pt + rgb("#e2c060"))
  // TE：精巢（散在黑色小体）
  for p in ((322, 200), (356, 232), (290, 262), (368, 300), (300, 330), (252, 366), (344, 402), (382, 426), (300, 452), (262, 500), (350, 522), (398, 548), (306, 580), (270, 616), (352, 650), (300, 690), (264, 734), (364, 712)) {
    circ(p.at(0), p.at(1), 9 - calc.rem(p.at(0), 4), fill: rgb("#141414"))
  }
  // OV：卵巢（粉红分叶，左下）
  blob(((244, 700), (262, 676), (288, 674), (304, 692), (328, 686), (344, 704), (336, 724), (310, 726), (300, 746), (278, 750), (260, 736), (244, 724)), fill: rgb("#e8c0b8"), stroke: 1.6pt + rgb("#5e3a34"))
  for k in range(5) {
    circ(266 + calc.rem(k * 13, 52), 704 + calc.rem(k * 9, 26), 3.6, fill: rgb("#8a4a44"))
  }
  // ED：射精管（下部细管）
  curve(((332, 746), (330, 790), (326, 840), (330, 884)), stroke: 8pt + rgb("#d8c088"))
  curve(((332, 746), (330, 790), (326, 840), (330, 884)), stroke: 1.6pt + rgb("#4e4630"))
  // 下部黄囊（卵模区）
  blob(((296, 762), (330, 750), (358, 768), (356, 804), (330, 818), (300, 804)), fill: rgb("#d8c088"), stroke: 1.4pt + rgb("#4e4630"))
  // SD：受精囊管
  curve(((330, 744), (356, 772), (382, 808), (360, 842), (344, 868)), stroke: 6pt + rgb("#c8c4c0"))
  curve(((330, 744), (356, 772), (382, 808), (360, 842), (344, 868)), stroke: 1.4pt + rgb("#4e4e4e"))
  // VA：阴道（细管，自底部向上）
  curve(((356, 886), (378, 846), (402, 810), (416, 790)), stroke: 6pt + rgb("#c8c4c0"))
  curve(((356, 886), (378, 846), (402, 810), (416, 790)), stroke: 1.4pt + rgb("#4e4e4e"))

  // 标注 a
  lab(560, 52, 350, 46, [P])
  lab(30, 300, 180, 300, [VI], left: true)
  lab(560, 252, 452, 300, [TE])
  lab(610, 468, 460, 476, [UT])
  lab(40, 760, 236, 748, [OV], left: true)
  lab(520, 800, 388, 800, [SD])
  lab(560, 890, 432, 836, [VA])
  lab(50, 890, 300, 880, [ED], left: true)

  // ===================== b：具边缘分叶的虫体 =====================
  // 边缘分叶（两侧指状突起）
  let lobesL = ((860, 120), (820, 140), (800, 180), (830, 210), (790, 250), (786, 300), (826, 330), (790, 380), (784, 430), (828, 460), (794, 510), (790, 560), (832, 590), (804, 640), (806, 690), (848, 710), (824, 750), (830, 800), (880, 800))
  let lobesR = ((1080, 130), (1120, 150), (1144, 190), (1108, 220), (1150, 260), (1154, 310), (1112, 340), (1152, 390), (1156, 440), (1110, 470), (1148, 520), (1152, 570), (1108, 600), (1140, 650), (1136, 700), (1092, 720), (1118, 760), (1110, 810), (1060, 804))
  let bpts = ((965, 36), (1010, 42), (1042, 76), (1060, 120))
  // 主体（含分叶近似）用分层：先波状大轮廓
  let bodyb = (
    (962, 36), (1010, 44), (1046, 84), (1064, 126), (1098, 140), (1142, 178), (1120, 214), (1152, 252), (1156, 300),
    (1126, 332), (1156, 380), (1158, 432), (1126, 462), (1150, 512), (1154, 562), (1124, 592), (1142, 642), (1138, 694),
    (1108, 716), (1108, 754), (1096, 790), (1060, 800), (1036, 814), (1020, 840), (1034, 858), (1032, 880), (1008, 880),
    (1002, 856), (978, 880), (952, 868), (960, 842), (944, 820), (940, 800), (906, 798), (876, 780), (860, 748), (836, 730),
    (834, 692), (808, 668), (810, 630), (838, 604), (806, 572), (800, 530), (836, 502), (802, 464), (796, 424), (832, 394),
    (800, 356), (796, 310), (832, 280), (802, 242), (806, 196), (838, 172), (822, 138), (850, 120), (884, 110), (904, 78), (932, 46),
  )
  blob(bodyb, fill: rgb("#eaddb0"), stroke: 2.4pt + rgb("#3e3a2e"))
  blob(((900, 130), (1040, 122), (1100, 180), (1112, 300), (1114, 440), (1110, 580), (1090, 700), (1040, 772), (980, 800), (928, 790), (880, 740), (856, 680), (852, 560), (848, 430), (850, 300), (864, 200)), fill: rgb("#f6ecc4"), stroke: none)
  // 顶端口吸盘（A）
  ell(968, 56, 16, 24, fill: rgb("#d8c088"), stroke: rgb("#3e3a2e"), sw: 1.8pt)
  draw.line(P(968, 34), P(968, 80), stroke: 1.6pt + rgb("#5e5030"))
  // 前部精巢黑点（TE）两侧
  for k in range(22) {
    circ(886 + calc.rem(k * 37, 42), 126 + calc.rem(k * 29, 110), 4.6, fill: rgb("#1e1e1e"))
    circ(1044 + calc.rem(k * 31, 48), 140 + calc.rem(k * 41, 100), 4.6, fill: rgb("#1e1e1e"))
  }
  // 子宫（中部堆叠的香肠状横环，灰紫）
  for k in range(13) {
    let yy = 226 + k * 34
    let w = 56 - calc.abs(k - 6) * 3
    blob(((980 - w, yy), (980, yy - 13), (980 + w, yy), (980 + w * 0.86, yy + 20), (980, yy + 26), (980 - w * 0.86, yy + 20)), fill: rgb("#c4b8c0"), stroke: 1.4pt + rgb("#4e4650"))
  }
  // 中央粉红管（VA / 子宫管）纵贯
  curve(((980, 140), (982, 220), (982, 420), (982, 600), (978, 662)), stroke: 10pt + rgb("#e0a8b0"))
  curve(((980, 140), (982, 220), (982, 420), (982, 600), (978, 662)), stroke: 1.6pt + rgb("#5e3a40"))
  // VO：右上前部粉红管
  curve(((1012, 140), (1030, 150), (1044, 176), (1040, 204)), stroke: 9pt + rgb("#e0a8b0"))
  curve(((1012, 140), (1030, 150), (1044, 176), (1040, 204)), stroke: 1.4pt + rgb("#5e3a40"))
  // 细的卵黄管（褐色细线，前部至体侧）
  for p in ((800, 150, 850, 176), (800, 152, 900, 140), (1150, 176, 1080, 150), (1150, 190, 1060, 170)) {
    curve(((p.at(0), p.at(1)), ((p.at(0) + p.at(2)) / 2, (p.at(1) + p.at(3)) / 2 + 10), (p.at(2), p.at(3))), stroke: 2pt + rgb("#a07838"))
  }
  // OV：卵巢（下部粉红球 + 灰囊）
  circ(986, 668, 26, fill: rgb("#e8b0b8"), stroke: rgb("#5e3a40"), sw: 1.8pt)
  blob(((962, 688), (984, 678), (1008, 688), (1012, 708), (990, 718), (966, 710)), fill: rgb("#8a8480"), stroke: 1.6pt + rgb("#3e3a2e"))
  // 雌雄管（粉红）向左下延伸
  curve(((986, 694), (986, 726), (966, 752), (934, 764)), stroke: 5pt + rgb("#e0a8b0"))
  // 后部体柄与交配器（R：底部莲座状小突）
  blob(((950, 800), (990, 790), (1004, 812), (980, 832)), fill: rgb("#eaddb0"), stroke: 1.8pt + rgb("#3e3a2e"))
  for k in range(6) {
    let a = (200 + k * 28) * 1deg
    let cx = 976 + calc.cos(a) * 46
    let cy = 852 - calc.sin(a) * 40
    blob(((cx - 12, cy), (cx, cy - 14), (cx + 12, cy), (cx + 8, cy + 14), (cx - 8, cy + 14)), fill: rgb("#eaddb0"), stroke: 1.6pt + rgb("#3e3a2e"))
  }

  // 标注 b
  lab(700, 100, 952, 56, [A])
  lab(676, 186, 882, 186, [TE], left: true)
  lab(1186, 180, 1052, 176, [VO])
  lab(660, 462, 900, 462, [UT], left: true)
  lab(720, 566, 972, 560, [VA], left: true)
  lab(1126, 684, 1014, 676, [OV])
  lab(660, 892, 930, 854, [R], left: true)
})
