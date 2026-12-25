// =====================================================================
// 图 3.10  粘孢子虫常见孢子形态类型 (a)-(h) 线描图
// 原图 1670 x 842 px；坐标沿用原图像素（左上原点，y 向下）。
// (a) 卵形无尾 (b) 具长尾 (c) 圆形（纵隔明显） (d) 新月形
// (e) 具 4 个极囊 (f) 两端极囊的梭形 (g) 短桶形 (h) 十字四叶形
// =====================================================================
#set page(width: 20cm, height: 10.084cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 842
#let u = 20cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9pt, anchor: "center") = draw.content(
  P(x, y), text(size: size, body), anchor: anchor)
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
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#1e1e1e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.2pt + rgb("#1e1e1e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 极囊：水滴/卵形囊，内部有 4~5 条弯月形极丝
#let capsule(cx, cy, rx, ry, ang: 0deg, turns: 4, flip: false) = {
  ell(cx, cy, rx, ry, fill: rgb("#f4f4f4"), stroke: rgb("#1e1e1e"), sw: 1.5pt, angle: ang)
  let r = ang / 1deg * calc.pi / 180
  let s = if flip { -1 } else { 1 }
  for k in range(turns) {
    let t = (k + 0.5) / turns
    let lx = (t - 0.5) * rx * 1.2
    let lw = rx * 0.42
    // 局部坐标弯月线（沿囊长轴弯向一侧）
    let p1 = (cx + lx * calc.cos(r) - (-ry * 0.55) * calc.sin(r), cy + lx * calc.sin(r) + (-ry * 0.55) * calc.cos(r))
    let p2 = (cx + (lx + s * lw * 0.5) * calc.cos(r) - (ry * 0.05) * calc.sin(r), cy + (lx + s * lw * 0.5) * calc.sin(r) + (ry * 0.05) * calc.cos(r))
    let p3 = (cx + (lx - s * lw * 0.2) * calc.cos(r) - (ry * 0.55) * calc.sin(r), cy + (lx - s * lw * 0.2) * calc.sin(r) + (ry * 0.55) * calc.cos(r))
    curve((p1, p2, p3), stroke: 1.1pt + rgb("#333333"))
  }
  circ(cx + (if flip { -rx * 0.3 } else { rx * 0.3 }), cy - ry * 0.35, rx * 0.16, fill: rgb("#ffffff"), stroke: rgb("#555555"), sw: 0.8pt)
}

#context canvas({
  draw.rect((0pt, 0pt), (20cm, -10.084cm), fill: white, stroke: none)

  // ===================== (a) 卵形无尾 =====================
  T(20, 34, [(a)], size: 11pt)
  let a-out = ((160, 22), (238, 48), (286, 118), (298, 190), (280, 264), (228, 314), (160, 332), (92, 316), (44, 266), (24, 194), (36, 120), (82, 50))
  blob(a-out, fill: white, stroke: 2.8pt + rgb("#1a1a1a"))
  let a-in = ((160, 36), (226, 58), (270, 124), (282, 190), (266, 254), (218, 300), (160, 316), (102, 300), (58, 256), (40, 192), (52, 128), (94, 64))
  blob(a-in, fill: rgb("#fbfbfb"), stroke: 1.2pt + rgb("#333333"))
  // 孢原质
  blob(((60, 226), (112, 186), (160, 206), (208, 186), (262, 226), (246, 280), (206, 300), (160, 306), (114, 300), (74, 280)), fill: rgb("#d6d6d6"), stroke: 1.3pt + rgb("#333333"))
  // 2 个极囊（上端并列）
  capsule(130, 108, 36, 62, ang: 8deg, turns: 5)
  capsule(190, 108, 36, 62, ang: -8deg, turns: 5, flip: true)

  // ===================== (b) 具长尾 =====================
  T(346, 34, [(b)], size: 11pt)
  let b-out = ((436, 20), (508, 46), (544, 110), (548, 180), (530, 244), (492, 292), (456, 316), (436, 322), (416, 316), (380, 292), (342, 244), (324, 180), (328, 110), (364, 46))
  blob(b-out, fill: white, stroke: 2.8pt + rgb("#1a1a1a"))
  let b-in = ((436, 34), (496, 58), (530, 116), (534, 180), (518, 238), (484, 282), (452, 304), (436, 310), (420, 304), (388, 282), (354, 238), (338, 180), (342, 116), (376, 58))
  blob(b-in, fill: rgb("#fbfbfb"), stroke: 1.2pt + rgb("#333333"))
  blob(((354, 222), (400, 180), (436, 198), (472, 180), (518, 222), (504, 276), (468, 298), (436, 304), (404, 298), (368, 276)), fill: rgb("#d6d6d6"), stroke: 1.3pt + rgb("#333333"))
  capsule(406, 104, 34, 58, ang: 8deg, turns: 5)
  capsule(466, 104, 34, 58, ang: -8deg, turns: 5, flip: true)
  // 两条长尾（自虫体底端伸出，交叉分开）
  curve(((436, 322), (434, 390), (418, 450), (382, 512)), stroke: 1.8pt + rgb("#1e1e1e"))
  curve(((440, 322), (446, 400), (454, 470), (456, 540)), stroke: 1.8pt + rgb("#1e1e1e"))

  // ===================== (c) 圆形（纵隔） =====================
  T(528, 30, [(c)], size: 11pt)
  circ(760, 156, 148, fill: white, stroke: rgb("#1a1a1a"), sw: 2.8pt)
  circ(760, 156, 132, fill: rgb("#fbfbfb"), stroke: rgb("#333333"), sw: 1.2pt)
  // 中央纵隔
  curve(((766, 26), (762, 100), (758, 200), (752, 286)), stroke: 1.6pt + rgb("#1a1a1a"))
  // 两个圆形极囊
  for cap in ((678, 130, -1), (842, 130, 1)) {
    let cx = cap.at(0)
    let cy = cap.at(1)
    let s = cap.at(2)
    circ(cx, cy, 57, fill: rgb("#f2f2f2"), stroke: rgb("#1e1e1e"), sw: 1.5pt)
    circ(cx, cy, 45, fill: white, stroke: rgb("#333333"), sw: 1pt)
    for k in range(4) {
      let y = cy - 30 + k * 18
      let w = 36 - k * 3
      curve(((cx - w, y + 8), (cx - w * 0.4, y - 4), (cx + w * 0.4, y - 4), (cx + w, y + 8)), stroke: 1.2pt + rgb("#333333"))
    }
    draw.line(P(cx - s * 20, cy - 46), P(cx + s * 34, cy - 28), stroke: 1.3pt + rgb("#333333"))
  }
  // 孢原质（两叶灰色，位于下半）
  blob(((608, 188), (668, 156), (734, 176), (760, 196), (744, 256), (696, 284), (638, 272), (608, 232)), fill: rgb("#d6d6d6"), stroke: 1.3pt + rgb("#333333"))
  blob(((912, 188), (852, 156), (786, 176), (760, 196), (776, 256), (824, 284), (882, 272), (912, 232)), fill: rgb("#d6d6d6"), stroke: 1.3pt + rgb("#333333"))

  // ===================== (d) 新月形 =====================
  T(992, 246, [(d)], size: 11pt)
  let d-outer = ((700, 430), (760, 392), (840, 344), (940, 300), (1060, 258), (1190, 224), (1320, 226), (1450, 274), (1560, 348), (1640, 428), (1656, 456), (1620, 450), (1520, 392), (1400, 352), (1280, 332), (1190, 336), (1190, 396), (1080, 372), (950, 386), (840, 424), (760, 458), (706, 456))
  blob(d-outer, fill: white, stroke: 2.8pt + rgb("#1a1a1a"))
  let d-inner = ((724, 430), (800, 384), (900, 332), (1020, 286), (1150, 254), (1290, 246), (1420, 276), (1530, 336), (1616, 404), (1628, 434), (1540, 378), (1420, 336), (1290, 314), (1190, 316), (1178, 370), (1080, 350), (960, 362), (850, 398), (760, 436), (722, 442))
  blob(d-inner, fill: rgb("#fbfbfb"), stroke: 1.2pt + rgb("#333333"))
  // 灰色孢原质（沿内弧的带状）
  blob(((760, 420), (860, 372), (980, 332), (1100, 300), (1180, 292), (1180, 344), (1080, 332), (960, 350), (850, 386), (770, 428)), fill: rgb("#d6d6d6"), stroke: none)
  blob(((1198, 344), (1280, 322), (1400, 330), (1520, 372), (1596, 416), (1520, 390), (1400, 354), (1280, 340), (1198, 348)), fill: rgb("#d6d6d6"), stroke: none)
  // 中央纵隔与一对小极囊
  curve(((1196, 224), (1192, 290), (1190, 360)), stroke: 1.8pt + rgb("#1a1a1a"))
  capsule(1142, 268, 32, 42, ang: 12deg, turns: 4)
  capsule(1242, 266, 32, 42, ang: -14deg, turns: 4, flip: true)

  // ===================== (e) 具 4 个极囊 =====================
  T(1308, 34, [(e)], size: 11pt)
  let e-out = ((1432, 18), (1500, 44), (1536, 100), (1542, 160), (1520, 206), (1470, 232), (1432, 238), (1394, 232), (1344, 206), (1322, 160), (1328, 100), (1364, 44))
  blob(e-out, fill: white, stroke: 2.8pt + rgb("#1a1a1a"))
  let e-in = ((1432, 32), (1488, 56), (1520, 104), (1526, 158), (1506, 196), (1464, 216), (1432, 222), (1400, 216), (1358, 196), (1338, 158), (1344, 104), (1376, 56))
  blob(e-in, fill: rgb("#fbfbfb"), stroke: 1.2pt + rgb("#333333"))
  // 灰色孢原质
  blob(((1362, 150), (1400, 128), (1432, 140), (1464, 128), (1502, 150), (1496, 196), (1464, 216), (1432, 222), (1400, 216), (1368, 196)), fill: rgb("#d6d6d6"), stroke: 1.3pt + rgb("#333333"))
  // 纵隔（下半）
  curve(((1432, 142), (1432, 180), (1432, 222)), stroke: 1.5pt + rgb("#1a1a1a"))
  // 4 个弯曲极囊呈扇形排列在顶端
  capsule(1388, 74, 18, 40, ang: 34deg, turns: 3)
  capsule(1418, 64, 18, 42, ang: 14deg, turns: 3)
  capsule(1448, 64, 18, 42, ang: -14deg, turns: 3, flip: true)
  capsule(1478, 74, 18, 40, ang: -34deg, turns: 3, flip: true)

  // ===================== (f) 两端极囊的梭形 =====================
  T(56, 586, [(f)], size: 11pt)
  let f-out = ((20, 700), (60, 656), (140, 616), (260, 592), (400, 590), (540, 604), (620, 632), (640, 668), (624, 704), (560, 756), (460, 804), (340, 824), (220, 816), (120, 782), (48, 736))
  blob(f-out, fill: white, stroke: 2.8pt + rgb("#1a1a1a"))
  let f-in = ((46, 700), (84, 664), (156, 630), (268, 606), (400, 604), (528, 618), (602, 642), (620, 668), (606, 694), (548, 740), (454, 786), (340, 806), (228, 800), (134, 770), (66, 730))
  blob(f-in, fill: rgb("#fbfbfb"), stroke: 1.2pt + rgb("#333333"))
  // 两端极囊（大，斜置，内部多条极丝弯月）
  blob(((84, 700), (128, 650), (196, 626), (238, 636), (228, 678), (188, 730), (128, 760), (86, 750), (70, 726)), fill: rgb("#f2f2f2"), stroke: 1.5pt + rgb("#1e1e1e"))
  for k in range(5) {
    let x = 96 + k * 24
    curve(((x, 742), (x + 30, 690), (x + 40, 646)), stroke: 1.3pt + rgb("#333333"))
  }
  blob(((566, 646), (588, 690), (580, 724), (540, 736), (480, 720), (430, 692), (422, 664), (452, 642), (510, 636)), fill: rgb("#f2f2f2"), stroke: 1.5pt + rgb("#1e1e1e"))
  for k in range(5) {
    let x = 476 + k * 22
    curve(((x, 650), (x + 22, 694), (x + 54, 724)), stroke: 1.3pt + rgb("#333333"))
  }
  // 中央 H 形灰色孢原质
  blob(((268, 622), (360, 612), (400, 628), (440, 612), (532, 622), (546, 668), (520, 700), (480, 712), (500, 750), (460, 792), (400, 800), (340, 792), (300, 750), (320, 712), (280, 700), (254, 668)), fill: rgb("#d6d6d6"), stroke: 1.2pt + rgb("#555555"))

  // ===================== (g) 短桶形 =====================
  T(766, 586, [(g)], size: 11pt)
  let g-out = ((664, 700), (704, 642), (784, 604), (904, 588), (1024, 588), (1114, 606), (1170, 648), (1176, 690), (1152, 734), (1084, 774), (994, 796), (894, 800), (788, 788), (704, 748), (666, 722))
  blob(g-out, fill: white, stroke: 2.8pt + rgb("#1a1a1a"))
  let g-in = ((690, 700), (726, 652), (798, 620), (908, 604), (1020, 604), (1104, 622), (1154, 656), (1158, 688), (1136, 724), (1074, 760), (990, 780), (894, 784), (794, 772), (720, 736), (692, 718))
  blob(g-in, fill: rgb("#fbfbfb"), stroke: 1.2pt + rgb("#333333"))
  // 左右极囊
  blob(((734, 700), (766, 650), (834, 620), (884, 618), (908, 640), (884, 686), (830, 736), (770, 758), (738, 746), (724, 724)), fill: rgb("#f2f2f2"), stroke: 1.5pt + rgb("#1e1e1e"))
  for k in range(5) {
    let x = 710 + k * 22
    curve(((x, 748), (x + 18, 686), (x + 24, 630)), stroke: 1.3pt + rgb("#333333"))
  }
  blob(((1112, 642), (1128, 684), (1120, 724), (1084, 744), (1028, 744), (988, 706), (988, 664), (1024, 632), (1076, 620)), fill: rgb("#f2f2f2"), stroke: 1.5pt + rgb("#1e1e1e"))
  for k in range(5) {
    let x = 964 + k * 22
    curve(((x, 632), (x + 8, 686), (x + 32, 738)), stroke: 1.3pt + rgb("#333333"))
  }
  // 中央 H 形孢原质
  blob(((914, 604), (970, 608), (992, 636), (988, 690), (970, 716), (948, 724), (958, 756), (934, 786), (892, 788), (856, 762), (854, 720), (880, 692), (868, 664), (880, 624)), fill: rgb("#d6d6d6"), stroke: 1.2pt + rgb("#555555"))
  blob(((928, 724), (1000, 720), (1064, 704), (1104, 686), (1120, 706), (1074, 736), (994, 756), (930, 758)), fill: rgb("#d6d6d6"), stroke: none)

  // ===================== (h) 十字四叶形 =====================
  T(1262, 560, [(h)], size: 11pt)
  let h-out = (
    (1440, 558), (1484, 540), (1512, 556), (1500, 590), (1548, 582), (1590, 604), (1614, 650), (1610, 700), (1580, 734),
    (1552, 750), (1566, 780), (1540, 806), (1490, 814), (1460, 800), (1440, 780), (1420, 800), (1390, 814), (1340, 806),
    (1314, 780), (1328, 750), (1300, 734), (1270, 700), (1266, 650), (1290, 604), (1332, 582), (1380, 590), (1368, 556),
    (1396, 540),
  )
  blob(h-out, fill: white, stroke: 2.8pt + rgb("#1a1a1a"))
  // 内部四个灰色区与 4 个极囊
  let lobes = ((1356, 640), (1524, 640), (1356, 724), (1524, 724))
  for lb in lobes {
    let cx = lb.at(0)
    let cy = lb.at(1)
    blob(((cx - 54, cy), (cx - 34, cy - 42), (cx + 10, cy - 46), (cx + 46, cy - 26), (cx + 54, cy + 8), (cx + 34, cy + 42), (cx - 10, cy + 46), (cx - 44, cy + 28)), fill: rgb("#dcdcdc"), stroke: 1.2pt + rgb("#444444"))
    // 豆形极囊（带波浪极丝）
    let ang = if cy < 680 { (if cx < 1440 { -30deg } else { 30deg }) } else { (if cx < 1440 { 30deg } else { -30deg }) }
    ell(cx, cy, 40, 20, fill: white, stroke: rgb("#1e1e1e"), sw: 1.6pt, angle: ang)
    curve(((cx - 24, cy + (if cx < 1440 { 6 } else { -6 })), (cx - 8, cy - 8), (cx + 4, cy + 8), (cx + 16, cy - 6), (cx + 28, cy + 4)), stroke: 1.3pt + rgb("#333333"))
  }
  // 十字接缝
  draw.line(P(1440, 560), P(1440, 792), stroke: 1.6pt + rgb("#1a1a1a"))
  draw.line(P(1296, 680), P(1580, 680), stroke: 1.6pt + rgb("#1a1a1a"))
})
