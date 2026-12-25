// =====================================================================
// 图 5.10  绦虫（Cestoda）形态解剖信息图
// 原图 2323 x 1525 px；坐标沿用原图像素（左上原点，y 向下）。
// 主体：连带（strobila）自宿主小肠壁上的头节（scolex）经增殖区（颈部）
// 向后依次形成未成熟、成熟（雌雄生殖器官）与孕节（子宫充满受精卵）。
// 三个圆形放大图：头节（scolex，吸盘/顶突）、中段成熟节片、孕节。
// 四周 6 个浅蓝圆角说明框，配引线指向相应结构。
// 全部为手写 CeTZ 矢量，无位图引用。
// =====================================================================
#set page(width: 20cm, height: 13.129cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 2323
#let H = 1525
#let u = 20cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 6.4pt, fill: black, anchor: "center", ang: 0deg, bold: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" },
    rotate(ang, reflow: true, body)), anchor: anchor)
#let circ(cx, cy, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(cx, cy), radius: r * u, fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, sw: 1pt, ang: 0deg) = draw.circle(
  P(cx, cy), radius: (rx * u, ry * u), angle: ang, fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let smooth(pts, closed: true, n: 10) = {
  let m = pts.len()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  let out = ()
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
#let blob(pts, fill: none, stroke: none, sw: 1pt, n: 10) = {
  let s = smooth(pts, closed: true, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true, fill: fill,
    stroke: if stroke == none { none } else { sw + stroke })
}
#let curve(pts, stroke: 1pt, n: 10) = {
  let s = smooth(pts, closed: false, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}
// 说明框（浅蓝填充、蓝灰圆角边框、内嵌多行文字）
#let callout(x0, y0, x1, y1, body, size: 6.2pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 14pt, fill: rgb("#e9eff6"), stroke: rgb("#9aa9bb"), sw: 1.2pt)
  draw.content(P(x0 + 22, y0 + 18), text(size: size, fill: rgb("#1c1c1c"), body), anchor: "north-west")
}
// 蓝灰色引线（指向结构，无箭头）
#let leader(pts) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#8291c4"), thickness: 2.4pt))
}
// 旋转的圆角矩形（用于节片 / 孕节 / 熟节）
#let rrect(cx, cy, L, Wd, ang, fill, stroke, sw: 1pt, n: 8) = {
  let a = ang * calc.pi / 180
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  let hl = L / 2
  let hw = Wd / 2
  let rc = calc.min(hl, hw) * 0.32
  let loc = ((-(hl - rc), -hw), ((hl - rc), -hw), (hl, -(hw - rc)), (hl, (hw - rc)),
             ((hl - rc), hw), (-(hl - rc), hw), (-hl, (hw - rc)), (-hl, -(hw - rc)))
  let pts = ()
  for p in loc {
    pts.push((cx + p.at(0) * ca - p.at(1) * sa, cy + p.at(0) * sa + p.at(1) * ca))
  }
  let s = smooth(pts, closed: true, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: sw + stroke)
}
// 沿路径按弧长生成连续节片链：每步前进量随节片长度变化，使相邻节片首尾相接
#let chain(pts, l0: 24.0, l1: 96.0, power: 1.5, wRatio: 0.58) = {
  let s = smooth(pts, closed: false, n: 40)
  let m = s.len()
  let cum = (0.0,)
  for i in range(1, m) {
    let dx = s.at(i).at(0) - s.at(i - 1).at(0)
    let dy = s.at(i).at(1) - s.at(i - 1).at(1)
    cum.push(cum.at(i - 1) + calc.sqrt(dx * dx + dy * dy))
  }
  let total = cum.at(m - 1)
  let findIdx(dist) = {
    let j = 0
    while j < m - 1 and cum.at(j) < dist { j += 1 }
    calc.max(1, j)
  }
  let pos = 0.0
  let idx = 0
  while pos < total - 2 {
    let t = pos / total
    let j = findIdx(pos)
    let p0 = s.at(j - 1)
    let p1 = s.at(j)
    let seg = calc.max(0.001, cum.at(j) - cum.at(j - 1))
    let fr = (pos - cum.at(j - 1)) / seg
    let px = p0.at(0) + (p1.at(0) - p0.at(0)) * fr
    let py = p0.at(1) + (p1.at(1) - p0.at(1)) * fr
    let ang = calc.atan2(p1.at(1) - p0.at(1), p1.at(0) - p0.at(0)) * 180 / calc.pi
    let L = l0 + (l1 - l0) * calc.pow(t, power)
    let wd = L * wRatio
    let fill = if calc.rem(idx, 2) == 0 { rgb("#e8c9a4") } else { rgb("#dfbd92") }
    rrect(px, py, L * 1.04, wd, ang, fill, rgb("#8a5a34"), sw: 1.0pt, n: 6)
    rrect(px, py, L * 0.66, wd * 0.5, ang, rgb("#f2dfc2"), rgb("#c9a070"), sw: 0.45pt, n: 5)
    pos += L * 0.84
    idx += 1
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ==================================================================
  // 一、主体连带（strobila）：自头节经两次回折下行至孕节
  // ==================================================================
  let chainPts = (
    (1090, 300), (1030, 298), (960, 295), (880, 294), (800, 295), (730, 300),
    (678, 310), (648, 328), (643, 356), (664, 382), (712, 398), (790, 410),
    (880, 420), (970, 432), (1060, 448), (1140, 470), (1210, 500), (1270, 540),
    (1325, 588), (1372, 640), (1410, 698), (1426, 742), (1400, 770), (1340, 782),
    (1270, 786), (1190, 796), (1110, 814), (1040, 846), (994, 884), (1004, 918),
    (1054, 944), (1110, 966), (1150, 990),
    (1200, 1320), (1228, 1366), (1244, 1410), (1212, 1452), (1150, 1478), (1080, 1488), (1040, 1480),
  )
  chain(chainPts, l0: 24.0, l1: 94.0, power: 1.45, wRatio: 0.58)

  // ==================================================================
  // 二、宿主小肠壁与附着其上的头节（顶部中央）
  // ==================================================================
  // 深红褐色肠壁组织块（右侧，被膜面朝左）
  blob(((1052, 56), (1100, 66), (1150, 90), (1180, 140), (1186, 220), (1180, 300),
        (1160, 370), (1128, 424), (1084, 432), (1056, 408), (1042, 360), (1034, 300),
        (1030, 230), (1032, 160), (1040, 96)), fill: rgb("#7d4a52"), stroke: rgb("#4c2a30"), sw: 2pt)
  // 肠壁内浅色黏膜纹
  curve(((1070, 80), (1110, 120), (1140, 180), (1148, 250), (1134, 330), (1110, 390)),
        stroke: (paint: rgb("#a06a72"), thickness: 5pt))
  curve(((1096, 150), (1124, 210), (1128, 290), (1108, 360)), stroke: (paint: rgb("#a06a72"), thickness: 3pt))
  // 指状/弯曲的肠绒毛（自肠壁向左伸入肠腔，多个 C 形皱襞）
  let villusLoop(cx, cy, rx, ry, ang, w: 14pt) = {
    let a = ang * calc.pi / 180
    let ca = calc.cos(a)
    let sa = calc.sin(a)
    // 椭圆环状皱襞（只画朝向肠腔的 C 形，开口朝肠壁）
    let pts = ()
    for k in range(13) {
      let t = (140 + k * 20) * calc.pi / 180
      pts.push((cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
    }
    let rp = ()
    for p in pts {
      rp.push((cx + (p.at(0) - cx) * ca - (p.at(1) - cy) * sa, cy + (p.at(0) - cx) * sa + (p.at(1) - cy) * ca))
    }
    curve(rp, stroke: (paint: rgb("#c98a92"), thickness: w))
    curve(rp, stroke: (paint: rgb("#e8bcc2"), thickness: w * 0.42))
  }
  // 上部大皱襞
  villusLoop(968, 156, 96, 60, 20, w: 13pt)
  // 中部大皱襞
  villusLoop(958, 306, 102, 66, -8, w: 14pt)
  // 下部皱襞
  villusLoop(972, 414, 80, 36, -22, w: 12pt)
  // 皱襞表面的小指状突起（用短粗线在 C 形外缘示意，增强黏膜质感）
  for k in range(12) {
    let tt = (150 + k * 20) * calc.pi / 180
    let bx = 968 + 96 * calc.cos(tt) - 10 * calc.sin(tt)
    let by = 156 + 60 * calc.sin(tt) + 4 * calc.cos(tt)
    draw.line(P(bx, by), P(bx - 16, by - 8 + 2 * calc.sin(k)), stroke: (paint: rgb("#c98a92"), thickness: 7pt), line-cap: "round")
  }
  // 附着的小头节（位于肠壁表面，具顶突小钩与吸盘点）
  ell(1088, 302, 22, 26, fill: rgb("#d9b98c"), stroke: rgb("#7a5a34"), sw: 1.6pt)
  circ(1078, 292, 3.6, fill: rgb("#4d2f1c"))
  circ(1098, 292, 3.6, fill: rgb("#4d2f1c"))
  circ(1078, 312, 3.2, fill: rgb("#4d2f1c"))
  circ(1098, 312, 3.2, fill: rgb("#4d2f1c"))
  curve(((1078, 282), (1088, 274), (1098, 282)), stroke: (paint: rgb("#4d2f1c"), thickness: 2pt))
  T(832, 92, [小肠壁], size: 8pt, bold: true)

  // ==================================================================
  // 三、头节（scolex）放大图：灰色圆盘 圆心 (1395,318)，r 198
  // ==================================================================
  circ(1395, 318, 198, fill: rgb("#d5d7d2"), stroke: rgb("#b7b9b4"), sw: 1.5pt)
  // 颈部（米色圆柱，带横纹，向下延伸至盘底）
  blob(((1290, 466), (1326, 462), (1360, 470), (1372, 514), (1326, 516), (1286, 512)),
       fill: rgb("#d9b98c"), stroke: rgb("#8a6a44"), sw: 2pt)
  for k in range(3) {
    curve(((1292, 482 + k * 11), (1328, 488 + k * 11), (1366, 484 + k * 11)),
          stroke: (paint: rgb("#b99464"), thickness: 1.4pt))
  }
  // 头节主体（球状，上窄下宽）
  blob(((1322, 188), (1338, 162), (1362, 146), (1392, 142), (1422, 150), (1446, 170),
        (1462, 210), (1474, 262), (1484, 316), (1486, 372), (1474, 416), (1448, 450),
        (1412, 474), (1370, 482), (1330, 474), (1298, 454), (1274, 422), (1262, 380),
        (1260, 330), (1268, 278), (1284, 232), (1304, 204)), fill: rgb("#e2c294"), stroke: rgb("#8a6a44"), sw: 2pt)
  // 立体明暗：左上高光、右下阴影
  blob(((1336, 192), (1364, 160), (1398, 158), (1430, 172), (1446, 204), (1418, 190),
        (1384, 184), (1354, 198)), fill: rgb("#f0d5aa"), stroke: none)
  blob(((1452, 362), (1480, 390), (1464, 428), (1430, 462), (1384, 478), (1418, 446),
        (1444, 414)), fill: rgb("#c9a470"), stroke: none)

  // 顶突（rostrum）与一圈小钩
  blob(((1326, 186), (1330, 150), (1352, 138), (1378, 146), (1386, 180), (1360, 194)),
       fill: rgb("#c9a470"), stroke: rgb("#6f4f2c"), sw: 1.6pt)
  for k in range(12) {
    let a = (196 + k * 13) * calc.pi / 180
    let bx = 1352 + 26 * calc.cos(a)
    let by = 166 + 20 * calc.sin(a)
    draw.line(P(bx, by), P(1352 + 40 * calc.cos(a), 166 + 34 * calc.sin(a)),
      stroke: (paint: rgb("#4d2f1c"), thickness: 2.6pt), line-cap: "round")
    draw.line(P(1352 + 40 * calc.cos(a), 166 + 34 * calc.sin(a)),
              P(1352 + 46 * calc.cos(a + 0.16), 166 + 42 * calc.sin(a + 0.16)),
              stroke: (paint: rgb("#4d2f1c"), thickness: 1.8pt))
  }
  // 两个正面吸盘（深褐杯状，带放射纹）
  let sucker(cx, cy, r) = {
    circ(cx, cy, r, fill: rgb("#8a6040"), stroke: rgb("#4d2f1c"), sw: 2pt)
    for k in range(14) {
      let a = k * 2 * calc.pi / 14
      draw.line(P(cx + r * 0.55 * calc.cos(a), cy + r * 0.55 * calc.sin(a)),
                P(cx + r * 0.9 * calc.cos(a), cy + r * 0.9 * calc.sin(a)),
                stroke: (paint: rgb("#5f3e28"), thickness: 1pt))
    }
    circ(cx, cy, r * 0.62, fill: rgb("#5f3e28"), stroke: rgb("#3e2616"), sw: 1.4pt)
    circ(cx - r * 0.14, cy - r * 0.16, r * 0.2, fill: rgb("#8a6040"), stroke: none)
  }
  sucker(1248, 310, 32)
  sucker(1360, 304, 32)
  // 两侧吸盘（侧视椭圆）
  ell(1186, 298, 16, 34, fill: rgb("#8a6040"), stroke: rgb("#4d2f1c"), sw: 1.6pt)
  ell(1432, 302, 16, 34, fill: rgb("#8a6040"), stroke: rgb("#4d2f1c"), sw: 1.6pt)

  // 头节标注
  T(1356, 44, [头节], size: 9pt, bold: true)
  T(1228, 88, [顶突], size: 7.6pt)
  draw.line(P(1240, 106), P(1318, 178), stroke: (paint: rgb("#1c1c1c"), thickness: 2.4pt),
    mark: (end: "stealth", fill: rgb("#1c1c1c"), scale: 1.2))
  T(1520, 88, [吸盘], size: 7.6pt)
  draw.line(P(1506, 108), P(1474, 244), stroke: (paint: rgb("#1c1c1c"), thickness: 2.4pt),
    mark: (end: "stealth", fill: rgb("#1c1c1c"), scale: 1.2))
  T(1482, 592, [增殖], size: 8.4pt, bold: true)
  T(1482, 634, [区], size: 8.4pt, bold: true)
  draw.line(P(1452, 556), P(1352, 504), stroke: (paint: rgb("#1c1c1c"), thickness: 2.4pt),
    mark: (end: "stealth", fill: rgb("#1c1c1c"), scale: 1.2))

  // 连带标签
  T(1012, 736, [链体], size: 8.8pt, bold: true)

  // ==================================================================
  // 四、中段成熟节片（medial proglottid）：圆盘 圆心 (1330,1105)，r 228
  // ==================================================================
  circ(1330, 1105, 228, fill: rgb("#d5d7d2"), stroke: rgb("#b7b9b4"), sw: 1.5pt)
  // 节片外形（倾斜的圆角方块）
  rrect(1290, 1108, 344, 336, -16, rgb("#e3c49e"), rgb("#8a5a34"), sw: 2pt, n: 10)
  rrect(1290, 1108, 306, 300, -16, rgb("#ecc9c6"), rgb("#b08080"), sw: 1.2pt, n: 10)
  // 卵黄腺/卵巢（绿色点状细胞团，两处）
  let greenCluster(cx, cy, rx, ry, n: 15) = {
    for k in range(n) {
      let a = k * 2.39996
      let rr = calc.sqrt(calc.rem(k * 37 + 5, 100) / 100)
      circ(cx + rx * rr * calc.cos(a), cy + ry * rr * calc.sin(a), 8, fill: rgb("#9fbf8a"), stroke: rgb("#5f7a50"), sw: 0.9pt)
      circ(cx + rx * rr * calc.cos(a), cy + ry * rr * calc.sin(a), 2.6, fill: rgb("#5f7a50"), stroke: none)
    }
  }
  greenCluster(1244, 962, 26, 22, n: 13)
  greenCluster(1198, 1026, 26, 22, n: 13)
  // 卵巢（粉褐色辐射分叶器官，位于中部偏下）
  let ox = 1232
  let oy = 1158
  for k in range(9) {
    let a = (k * 40 + 5) * calc.pi / 180
    draw.line(P(ox, oy), P(ox + 46 * calc.cos(a), oy + 46 * calc.sin(a)),
      stroke: (paint: rgb("#b05a62"), thickness: 6pt), line-cap: "round")
    circ(ox + 46 * calc.cos(a), oy + 46 * calc.sin(a), 8, fill: rgb("#c97880"), stroke: rgb("#8f4a54"), sw: 1pt)
  }
  circ(ox, oy, 22, fill: rgb("#c97880"), stroke: rgb("#8f4a54"), sw: 1.2pt)
  circ(ox, oy, 9, fill: rgb("#8f4a54"), stroke: none)
  // 睾丸（多个小粉球，散布于上半部）
  for p in ((1270, 938), (1318, 918), (1366, 912), (1410, 928), (1330, 980),
            (1382, 964), (1428, 982), (1262, 1000), (1448, 1028), (1302, 1030)) {
    circ(p.at(0), p.at(1), 10, fill: rgb("#e2b0b4"), stroke: rgb("#a06068"), sw: 1pt)
  }
  // 输精管（vas deferens）：暗红褐色粗管，自左上盘绕后斜向右下
  curve(((1140, 1004), (1196, 992), (1250, 1002), (1292, 1040), (1318, 1090),
         (1338, 1152), (1348, 1218), (1362, 1268), (1394, 1274)),
        stroke: (paint: rgb("#7d3038"), thickness: 22pt))
  curve(((1140, 1004), (1196, 992), (1250, 1002), (1292, 1040), (1318, 1090),
         (1338, 1152), (1348, 1218), (1362, 1268), (1394, 1274)),
        stroke: (paint: rgb("#b05660"), thickness: 10pt))
  // 阴道（vagina）：细管，自右缘生殖孔斜向左上至卵黄腺/受精囊区
  curve(((1436, 1052), (1400, 1028), (1360, 1010), (1322, 1002), (1284, 1000)),
        stroke: (paint: rgb("#8a7a6a"), thickness: 5pt))
  curve(((1436, 1052), (1400, 1028), (1360, 1010), (1322, 1002), (1284, 1000)),
        stroke: (paint: rgb("#e4d6b8"), thickness: 2pt))
  // 生殖乳突（右缘深色小突起）
  ell(1438, 1054, 15, 19, fill: rgb("#8a5a34"), stroke: rgb("#4d2f1c"), sw: 1.4pt, ang: -18deg)
  circ(1438, 1054, 5, fill: rgb("#3e2616"))
  // 子宫/卵黄管细分支（淡粉细线，填充中下部）
  for k in range(7) {
    let yy = 1070 + k * 22
    curve(((1190 + k * 4, yy), (1240, yy + 8), (1300, yy + 4), (1370 + k * 3, yy - 6)),
          stroke: (paint: rgb("#d59aa0"), thickness: 2pt))
  }

  // 中段节片标注与引线
  T(1408, 876, [阴道], size: 7.4pt)
  draw.line(P(1400, 900), P(1352, 1020), stroke: (paint: rgb("#1c1c1c"), thickness: 2.2pt),
    mark: (end: "stealth", fill: rgb("#1c1c1c"), scale: 1.1))
  T(1562, 976, [生殖], size: 7.4pt)
  T(1562, 1018, [乳突], size: 7.4pt)
  draw.line(P(1536, 998), P(1454, 1048), stroke: (paint: rgb("#1c1c1c"), thickness: 2.2pt),
    mark: (end: "stealth", fill: rgb("#1c1c1c"), scale: 1.1))
  T(1562, 1116, [输精管], size: 7.4pt)
  T(1562, 1156, [], size: 7.4pt)
  draw.line(P(1540, 1138), P(1338, 1096), stroke: (paint: rgb("#1c1c1c"), thickness: 2.2pt),
    mark: (end: "stealth", fill: rgb("#1c1c1c"), scale: 1.1))
  T(876, 1006, [卵黄腺], size: 7.4pt)
  draw.line(P(1012, 1010), P(1182, 1014), stroke: (paint: rgb("#1c1c1c"), thickness: 2.2pt),
    mark: (end: "stealth", fill: rgb("#1c1c1c"), scale: 1.1))
  T(1018, 1086, [卵巢], size: 7.4pt)
  draw.line(P(1092, 1092), P(1200, 1108), stroke: (paint: rgb("#1c1c1c"), thickness: 2.2pt),
    mark: (end: "stealth", fill: rgb("#1c1c1c"), scale: 1.1))

  // ==================================================================
  // 五、孕节（"mature" proglottid）：圆盘 圆心 (866,1295)，r 206
  // ==================================================================
  circ(866, 1295, 206, fill: rgb("#d5d7d2"), stroke: rgb("#b7b9b4"), sw: 1.5pt)
  // 节片外形（大圆角方形，倾斜）
  rrect(842, 1296, 376, 340, -17, rgb("#e3c49e"), rgb("#8a5a34"), sw: 2.2pt, n: 10)
  rrect(842, 1296, 340, 304, -17, rgb("#ecc9c6"), rgb("#b08080"), sw: 1.4pt, n: 10)
  // 充满受精卵的子宫（深红褐色树枝状/梳状分支）
  let ux = 840
  let uy = 1296
  // 中央主干（沿节片长轴斜置）
  curve(((ux - 100, uy + 48), (ux - 34, uy + 14), (ux + 34, uy - 20), (ux + 104, uy - 52)),
        stroke: (paint: rgb("#7d3b40"), thickness: 12pt))
  // 两侧交替的子宫侧枝（梳齿状，末端圆钝）
  for k in range(7) {
    let t = -0.82 + k * 0.27
    let bx = ux + t * 98
    let by = uy - t * 50
    // 上侧枝
    curve(((bx, by), (bx - 12, by - 28), (bx + 6, by - 52), (bx - 10, by - 72)),
          stroke: (paint: rgb("#7d3b40"), thickness: 5.6pt))
    curve(((bx + 8, by - 16), (bx + 32, by - 32), (bx + 36, by - 56)),
          stroke: (paint: rgb("#7d3b40"), thickness: 3.6pt))
    // 下侧枝
    curve(((bx + 8, by + 6), (bx + 14, by + 34), (bx - 2, by + 56), (bx + 12, by + 76)),
          stroke: (paint: rgb("#7d3b40"), thickness: 5.6pt))
    curve(((bx - 4, by + 22), (bx - 28, by + 38), (bx - 36, by + 62)),
          stroke: (paint: rgb("#7d3b40"), thickness: 3.6pt))
  }
  // 两端的小子宫盲囊（左上、右下）
  curve(((ux - 104, uy + 20), (ux - 124, uy - 12), (ux - 132, uy - 46)), stroke: (paint: rgb("#7d3b40"), thickness: 10pt))
  curve(((ux + 100, uy - 30), (ux + 124, uy - 2), (ux + 132, uy + 34)), stroke: (paint: rgb("#7d3b40"), thickness: 10pt))
  // 子宫内受精卵（深色细小点）
  for i in range(60) {
    let a = i * 2.39996
    let rr = 10 + 84 * calc.rem(i * 37, 100) / 100
    circ(ux + rr * calc.cos(a) * 0.98, uy - 4 + rr * calc.sin(a) * 0.7, 2.4, fill: rgb("#5e2428"), stroke: none)
  }
  // 生殖孔小乳突（节片上缘中点）
  ell(966, 1160, 12, 8, fill: rgb("#7d3b40"), stroke: rgb("#4d2024"), sw: 1pt, ang: 20deg)

  // ==================================================================
  // 六、说明框与引线
  // ==================================================================
  // 1 左上：增殖区
  callout(88, 86, 598, 310,
    [在随后的颈部（增殖区）形成新的节片，\
     由前向后呈现不同的成熟状态。], size: 6.6pt)
  leader(((600, 266), (790, 292), (960, 304)))

  // 2 左中：连带
  callout(0, 563, 690, 852,
    [链体由节片组成：绦虫没有自身的肠，必须经皮层\
     直接吸收营养。贯穿节片的结构仅有神经索和\
     排泄管，节片之间并无真正的分隔壁。], size: 6.6pt)
  leader(((690, 618), (780, 660), (852, 700)))

  // 3 右上：头节固着器官
  callout(1652, 4, 2205, 208,
    [头节具固着器官（吸盘、钩、吸凹），\
     使虫体能够附着于宿主的肠壁。], size: 6.6pt)
  leader(((1660, 192), (1620, 232), (1596, 258)))

  // 4 右中：雌雄同体
  callout(1770, 476, 2312, 986,
    [多数绦虫为雄性先熟的雌雄同体：\
     前端节片先成熟雄性生殖产物，\
     后端节片成熟雌性生殖产物。\
     每个节片通常同时至少有一套\
     雌、雄生殖器官。越靠后端的\
     节片通常仅含充满成熟虫卵的子宫。], size: 6.6pt)
  leader(((1770, 648), (1652, 806), (1560, 906)))

  // 5 左下：孕节
  callout(112, 1250, 536, 1402,
    [“成熟”节片，子宫内充满受精卵。], size: 6.8pt)
  leader(((536, 1296), (606, 1252), (676, 1218)))

  // 6 右下：熟节
  callout(1570, 1310, 2108, 1436,
    [中部节片，具雌、雄生殖器官。], size: 6.8pt)
  leader(((1360, 1324), (1456, 1338), (1568, 1352)))
})
