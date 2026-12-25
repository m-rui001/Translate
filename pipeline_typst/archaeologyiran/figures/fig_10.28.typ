// =====================================================================
// 图 10.28 —— 伊朗西北部某遗址（哈桑卢/亚尼克遗址）五期聚落平面图
// 原图：figures/fig_10.28.jpg（607×1494）
// 说明：自上而下五期平面：A XI（ca. 1440–1380 BC）、A XII（ca. 1500–1440 BC）、
//       A XIII（ca. 1570–1500 BC）、A XIV（ca. 1640–1570 BC）、A XV
//       （ca. 1700–1640 BC）。每幅为土丘上院落式（ courtyard house）墙体平面，
//       右侧有现代探沟灰色带，局部灰色铺地房间与阴影椭圆（窑/仓）。
//       此处以简化矢量平面示意：保留土丘轮廓、房间墙网、灰色房间、阴影椭圆、
//       右侧灰带以及各期题名与年代；底部保留指北针与 0–25 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 607
#let H = 1494
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let wall = rgb("#161616")
#let rock = rgb("#5a5a5a")
#let greyfill = rgb("#d2d2d2")

// ---------- 点是否在多边形内（射线法） ----------
#let inside(poly, x, y) = {
  let c = false
  let n = poly.len()
  for i in range(n) {
    let p1 = poly.at(i)
    let p2 = poly.at(calc.rem(i + 1, n))
    let x1 = p1.at(0)
    let y1 = p1.at(1)
    let x2 = p2.at(0)
    let y2 = p2.at(1)
    if (y1 > y) != (y2 > y) {
      let xint = (x2 - x1) * (y - y1) / (y2 - y1) + x1
      if x < xint { c = not c }
    }
  }
  c
}
// 简单确定性伪随机
#let rnd(i, j, seed) = {
  calc.rem(i * 37 + j * 53 + seed * 11 + i * j * 7, 29)
}
// 阴影椭圆（同心三层，模拟原图灰阶渐变）
#let oval3(cx, cy, rx, ry) = {
  draw.line(close: true, ..range(24).map(k => {
    let a = k * 15deg
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  }), fill: rgb("#cfcfcf"), stroke: (paint: rgb("#b0b0b0"), thickness: 0.4pt))
  draw.line(close: true, ..range(24).map(k => {
    let a = k * 15deg
    P(cx + rx * 0.72 * calc.cos(a), cy + ry * 0.72 * calc.sin(a))
  }), fill: rgb("#e4e4e4"), stroke: none)
  draw.line(close: true, ..range(24).map(k => {
    let a = k * 15deg
    P(cx + rx * 0.42 * calc.cos(a), cy + ry * 0.42 * calc.sin(a))
  }), fill: rgb("#f4f4f4"), stroke: none)
}
// 灰色铺地矩形
#let greyroom(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: greyfill, stroke: (paint: rgb("#8a8a8a"), thickness: 0.5pt))
}
// 粗墙
#let wl(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: wall, thickness: 2.0pt))
}

// ---------- 单个聚落平面：轮廓 + 房间墙网 + 阴影椭圆 ----------
#let settlement(poly, seed, ovals, greys: ()) = {
  // 土丘轮廓与浅灰底
  draw.line(close: true, ..poly.map(p => P(p.at(0), p.at(1))),
    fill: rgb("#fafafa"), stroke: (paint: rock, thickness: 0.7pt))
  // 计算外包框
  let x0 = 1000; let y0 = 1000; let x1 = 0; let y1 = 0
  for p in poly {
    x0 = calc.min(x0, p.at(0)); y0 = calc.min(y0, p.at(1))
    x1 = calc.max(x1, p.at(0)); y1 = calc.max(y1, p.at(1))
  }
  // 墙体网格：横向步长 21、竖向步长 16（高密度房间墙网）
  let nx = int((x1 - x0) / 21)
  let ny = int((y1 - y0) / 16)
  for j in range(ny) {
    for i in range(nx) {
      let cx = x0 + (i + 0.5) * 21
      let cy = y0 + (j + 0.5) * 16
      if inside(poly, cx, cy) {
        let r = rnd(i, j, seed)
        let hw = 10
        if r < 9 {
          // 横墙
          if inside(poly, cx - hw, cy) and inside(poly, cx + hw, cy) { wl(cx - hw, cy, cx + hw, cy) }
        } else if r < 18 {
          // 竖墙
          if inside(poly, cx, cy - 8) and inside(poly, cx, cy + 8) { wl(cx, cy - 8, cx, cy + 8) }
        } else if r < 23 {
          // L 形墙（房间转角）
          if inside(poly, cx - hw, cy) and inside(poly, cx + 2, cy - 8) {
            wl(cx - hw, cy, cx + 2, cy)
            wl(cx + 2, cy, cx + 2, cy - 8)
          }
        } else if r < 26 {
          // 小灰房间
          if inside(poly, cx - 6, cy - 5) and inside(poly, cx + 6, cy + 5) {
            draw.rect(P(cx - 6, cy - 5), P(cx + 6, cy + 5), fill: greyfill, stroke: (paint: wall, thickness: 1.4pt))
          }
        } else {
          // 短横墙（断续）
          if inside(poly, cx - 6, cy + 4) and inside(poly, cx + 8, cy + 4) { wl(cx - 6, cy + 4, cx + 8, cy + 4) }
        }
      }
    }
  }
  // 灰色铺地大房间
  for g in greys {
    draw.rect(P(g.at(0), g.at(1)), P(g.at(2), g.at(3)), fill: greyfill, stroke: (paint: rgb("#7a7a7a"), thickness: 0.6pt))
  }
  // 阴影椭圆（窑/仓）
  for ov in ovals {
    oval3(ov.at(0), ov.at(1), ov.at(2), ov.at(3))
  }
}
// 右侧现代探沟灰带
#let trench(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#c8c8c8"), stroke: none)
}
// 题名与年代
#let title(x, y, s) = {
  draw.content(P(x, y), text(size: 10.5pt)[#s], anchor: "west")
}
#let date(x, y, s) = {
  draw.content(P(x, y), text(size: 7.6pt)[#s], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== A XI（ca. 1440–1380 BC） ====================
  let p11 = ((10, 175), (12, 95), (45, 42), (110, 26), (160, 12), (260, 8), (340, 8),
    (362, 40), (350, 92), (392, 108), (400, 58), (452, 28), (520, 20), (566, 48),
    (596, 96), (603, 150), (598, 215), (560, 258), (515, 272), (470, 290), (438, 286),
    (412, 260), (392, 220), (360, 175), (328, 150), (280, 150), (200, 160), (110, 178), (45, 188))
  settlement(p11, 3, ((76, 106, 20, 15), (452, 112, 18, 22), (536, 186, 20, 16)),
    greys: ((146, 44, 182, 72), (180, 60, 214, 84)))
  // 顶部左侧加粗黑墙
  draw.line(P(112, 28), P(160, 16), stroke: (paint: wall, thickness: 3pt))
  title(36, 233, [A XI])
  date(36, 258, "约 1440-1380 公元前")

  // ==================== A XII（ca. 1500–1440 BC） ====================
  let p12 = ((6, 458), (10, 384), (44, 342), (108, 324), (200, 316), (320, 316),
    (356, 350), (344, 402), (388, 420), (364, 470), (374, 520), (394, 562),
    (446, 580), (500, 590), (560, 570), (602, 546), (605, 470), (598, 404),
    (590, 370), (562, 344), (534, 334), (506, 360), (470, 370), (420, 362),
    (380, 402), (350, 416), (300, 400), (240, 410), (160, 426), (80, 442), (40, 454))
  trench(518, 336, 560, 350)
  trench(566, 380, 604, 430)
  settlement(p12, 7, ((74, 398, 18, 16), (446, 468, 30, 36), (392, 548, 16, 12)),
    greys: ((110, 372, 150, 410), (250, 370, 280, 400), (470, 500, 540, 560)))
  title(36, 538, [A XII])
  date(36, 562, "约 1500-1440 公元前")

  // ==================== A XIII（ca. 1570–1500 BC） ====================
  let p13 = ((5, 742), (10, 692), (44, 662), (110, 648), (200, 638), (300, 636),
    (340, 642), (360, 682), (344, 722), (390, 742), (400, 790), (420, 805),
    (376, 812), (364, 860), (372, 906), (430, 916), (500, 904), (560, 890),
    (604, 868), (602, 790), (598, 722), (580, 680), (552, 670), (530, 692),
    (506, 740), (470, 760), (430, 778), (398, 794), (350, 814), (300, 812),
    (250, 800), (200, 792), (140, 772), (80, 752), (40, 752))
  trench(520, 640, 566, 660)
  trench(574, 700, 604, 760)
  settlement(p13, 11, ((100, 726, 18, 14), (438, 838, 26, 34), (488, 780, 14, 12)),
    greys: ((116, 700, 152, 740), (450, 860, 540, 900)))
  title(36, 835, [A XIII])
  date(36, 858, "约 1570-1500 公元前")

  // ==================== A XIV（ca. 1640–1570 BC） ====================
  let p14 = ((5, 1046), (10, 984), (42, 946), (110, 936), (180, 950), (250, 932),
    (300, 930), (342, 934), (352, 962), (336, 1002), (346, 1042), (390, 1062),
    (402, 1102), (432, 1122), (470, 1132), (520, 1152), (560, 1172), (592, 1204),
    (604, 1214), (602, 1160), (592, 1100), (562, 1050), (542, 1022), (512, 1022),
    (482, 1042), (462, 1082), (422, 1092), (382, 1082), (340, 1102), (310, 1122),
    (250, 1130), (180, 1122), (100, 1102), (40, 1082))
  trench(512, 942, 560, 962)
  trench(566, 1010, 604, 1080)
  settlement(p14, 13, ((34, 1064, 14, 22), (478, 1160, 20, 18)),
    greys: ((120, 1010, 200, 1040), (360, 1080, 430, 1150), (460, 1170, 540, 1210)))
  title(36, 1124, [A XIV])
  date(36, 1150, "约 1640-1570 公元前")

  // ==================== A XV（ca. 1700–1640 BC） ====================
  let p15 = ((5, 1336), (10, 1286), (46, 1258), (110, 1238), (200, 1230), (280, 1238),
    (332, 1244), (352, 1274), (340, 1314), (352, 1352), (392, 1364), (402, 1402),
    (442, 1418), (482, 1428), (522, 1432), (562, 1432), (588, 1420), (592, 1372),
    (582, 1324), (562, 1292), (532, 1296), (502, 1312), (472, 1332), (432, 1342),
    (392, 1364), (352, 1374), (312, 1402), (272, 1418), (200, 1426), (120, 1420), (60, 1402))
  trench(512, 1244, 560, 1264)
  trench(566, 1320, 604, 1390)
  settlement(p15, 17, ((72, 1298, 16, 14), (438, 1350, 20, 22)),
    greys: ((110, 1300, 150, 1340), (180, 1260, 260, 1300), (470, 1400, 540, 1428)))
  title(36, 1420, [A XV])
  date(36, 1445, "约 1700-1640 公元前")

  // ==================== 底部：指北针与比例尺 ====================
  // 指北针（箭头 + N）
  draw.line(close: true, P(175, 1476), P(196, 1442), P(206, 1478), P(191, 1468),
    fill: black, stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(197, 1438), text(size: 9pt)[N], anchor: "center")
  // 比例尺：黑白相间 4 段（0–25 m）
  let bx = 232
  let bw = 33
  for i in range(4) {
    draw.rect(P(bx + i * bw, 1478), P(bx + (i + 1) * bw, 1486),
      fill: if calc.even(i) { black } else { white }, stroke: (paint: black, thickness: 0.8pt))
    draw.line(P(bx + i * bw, 1472), P(bx + i * bw, 1486), stroke: (paint: black, thickness: 0.8pt))
  }
  draw.line(P(bx + 4 * bw, 1472), P(bx + 4 * bw, 1486), stroke: (paint: black, thickness: 0.8pt))
  draw.rect(P(bx, 1478), P(bx + 4 * bw, 1486), fill: none, stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(226, 1462), text(size: 9pt)[0], anchor: "center")
  draw.content(P(340, 1462), text(size: 9pt)[25 m], anchor: "center")
})
