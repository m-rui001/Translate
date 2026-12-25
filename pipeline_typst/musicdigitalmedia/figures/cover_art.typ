// =====================================================================
// 封面图 —— 图形乐谱/舞台装置风格插画（Music and Digital Media 封面）
// 原图：figures/cover_art.png（1542×1188 px）
// 语义：浅灰底上铺满规则排列的白色小圆孔（穿孔卡片/舞台网格），
//   叠加白色流动带状笔触、红色横条、橄榄绿圆环与圆点、紫色方框、
//   叉号、圆圈与细线等记号；构图与元素位置按原图逐一对应（矢量近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1542
#let H = 1188
#let u = 16.0 / W
#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let red = rgb("#d81f1f")
#let olive = rgb("#a9b81f")
#let purple = rgb("#7a4b8c")
#let graybg = rgb("#dcdcdc")
#let ring-g = rgb("#9aa0a6")

#let circ(x, y, r, fill: none, stroke: none, t: 1.2pt) = draw.circle(P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: t) })
#let redbar(x0, x1, y, t: 15) = draw.line(P(x0, y), P(x1, y), stroke: (paint: red, thickness: t * u * 1cm))
#let pbox(x0, y0, x1, y1, t: 2.0pt) = draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: purple, thickness: t))
#let pxmark(x, y, s: 12) = {
  draw.line(P(x - s, y - s), P(x + s, y + s), stroke: (paint: purple, thickness: 3.2pt))
  draw.line(P(x - s, y + s), P(x + s, y - s), stroke: (paint: purple, thickness: 3.2pt))
}
#let pcirc(x, y, r, t: 2.4pt) = draw.circle(P(x, y), radius: r * u, fill: none, stroke: (paint: purple, thickness: t))
#let ocirc(x, y, r: 18, t: 5.5pt) = draw.circle(P(x, y), radius: r * u, fill: none, stroke: (paint: olive, thickness: t))
#let pplus(x, y) = {
  draw.line(P(x - 8, y), P(x + 8, y), stroke: (paint: purple, thickness: 2.4pt))
  draw.line(P(x, y - 8), P(x, y + 8), stroke: (paint: purple, thickness: 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 浅灰底板 ----------
  draw.rect(P(30, 6), P(1512, 1146), fill: graybg, stroke: none)

  // ---------- 白色流动带（撕裂/飘带效果，切出灰底中的白区） ----------
  let ribbon(pts, wpt) = draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: wpt))
  ribbon(((150, -20), (260, 250), (200, 520), (300, 780), (360, 1000), (240, 1180)), 44pt)
  ribbon(((470, 40), (560, 280), (440, 560), (520, 840), (470, 1120)), 52pt)
  ribbon(((700, 20), (640, 360), (720, 660), (640, 960), (690, 1160)), 46pt)
  ribbon(((860, 0), (980, 320), (880, 640), (960, 920), (900, 1150)), 56pt)
  ribbon(((1130, 10), (1050, 380), (1160, 640), (1100, 960), (1140, 1170)), 46pt)
  ribbon(((1330, 0), (1260, 360), (1380, 680), (1300, 1000), (1330, 1180)), 48pt)
  // 左上大白圆
  circ(105, 85, 50, fill: white)
  // 大块白色云状区域
  draw.circle(P(400, 1000), radius: (120 * u, 100 * u), fill: white, stroke: none)
  draw.circle(P(1040, 1080), radius: (180 * u, 90 * u), fill: white, stroke: none)
  // 灰色暗块（局部加深）
  draw.circle(P(780, 700), radius: (90 * u, 70 * u), fill: rgb("#c9c9c9"), stroke: none)
  draw.circle(P(1080, 560), radius: (70 * u, 80 * u), fill: rgb("#c9c9c9"), stroke: none)
  draw.circle(P(250, 1010), radius: (80 * u, 60 * u), fill: rgb("#c9c9c9"), stroke: none)

  // ---------- 规则排列的小圆孔（白色填充、灰色描边） ----------
  for iy in range(0, 18) {
    for ix in range(0, 24) {
      let cx = 66 + ix * 62
      let cy = 88 + iy * 62
      if cx < 1518 and cy < 1138 {
        draw.circle(P(cx, cy), radius: 13 * u, fill: white, stroke: (paint: ring-g, thickness: 1.4pt))
      }
    }
  }

  // ---------- 红色横条 ----------
  redbar(265, 840, 44)
  redbar(890, 1010, 40)
  redbar(1050, 1240, 40)
  redbar(1222, 1270, 112)
  redbar(1300, 1352, 275)
  redbar(900, 935, 288)
  redbar(455, 640, 432)
  redbar(1000, 1492, 428)
  redbar(590, 1488, 525)
  redbar(545, 1490, 625)
  redbar(170, 790, 720)
  redbar(455, 640, 700)
  redbar(70, 810, 882)
  redbar(160, 800, 868)

  // ---------- 大橄榄绿圆环（第二排，行 y≈895） ----------
  for cx in (112, 285, 470, 650, 820) {
    draw.circle(P(cx, 895), radius: 38 * u, fill: white, stroke: (paint: olive, thickness: 14 * u * 1cm))
    // 白心内再画一层细环（保持原图圆环的同心层次）
    draw.circle(P(cx, 895), radius: 24 * u, fill: white, stroke: none)
  }
  // 大圆之间的红色短条重新覆盖（圆环之间可见红色）
  redbar(150, 247, 895, t: 14)
  redbar(323, 432, 895, t: 14)
  redbar(508, 612, 895, t: 14)
  redbar(688, 782, 895, t: 14)
  redbar(70, 80, 895, t: 14)

  // ---------- 中等橄榄绿圆环阵列 ----------
  // 左侧方框组
  ocirc(240, 245); ocirc(300, 245); ocirc(240, 445); ocirc(300, 445)
  // 中部方框组
  for cx in (620, 665, 710, 755) { ocirc(cx, 248); ocirc(cx, 388) }
  ocirc(790, 185)
  // 顶部小方框组
  for cx in (640, 680, 722, 762) { ocirc(cx, 88, r: 16) }
  for cx in (888, 940, 1005, 1065) { ocirc(cx, 88, r: 16) }
  // 右上及右侧群
  for cx in (1340, 1420, 1490) { ocirc(cx, 80) }
  for cx in (1360, 1430, 1490) { ocirc(cx, 180) }
  for cx in (1300, 1370) { ocirc(cx, 245) }
  ocirc(1315, 245); ocirc(1380, 248)
  // 中部右侧
  ocirc(900, 175); ocirc(960, 175); ocirc(1055, 175); ocirc(1110, 175)
  ocirc(1120, 250); ocirc(1180, 250); ocirc(1240, 250); ocirc(1300, 250)
  ocirc(1240, 430); ocirc(1310, 430); ocirc(1380, 430)
  ocirc(1240, 545); ocirc(1310, 545); ocirc(1380, 545)
  // 底部左侧
  for cx in (195, 250, 305) { ocirc(cx, 775) }
  for cx in (620, 675, 730) { ocirc(cx, 775) }
  for cx in (150, 205, 260) { ocirc(cx, 1080) }
  for cx in (630, 685, 740) { ocirc(cx, 1080) }
  // 底部右侧
  ocirc(1090, 780); ocirc(1140, 780)
  ocirc(1225, 665); ocirc(1295, 665)
  ocirc(1370, 780); ocirc(1430, 780)
  ocirc(1435, 665); ocirc(1435, 725); ocirc(1435, 785); ocirc(1435, 845)
  ocirc(1210, 880); ocirc(1270, 880)
  ocirc(1365, 880); ocirc(1425, 880)

  // ---------- 紫色方框 ----------
  pbox(302, 210, 480, 392, t: 2.2pt)
  pbox(600, 165, 830, 390, t: 2.2pt)
  pbox(545, 90, 700, 150)
  pbox(615, 75, 720, 135)
  pbox(870, 100, 960, 160)
  pbox(1050, 940, 1100, 980)
  pbox(1190, 650, 1355, 680)
  pbox(150, 1062, 360, 1138)
  pbox(600, 1060, 740, 1138)
  pbox(1390, 560, 1480, 840)
  pbox(1395, 240, 1480, 395)
  pbox(1200, 90, 1235, 140)
  pbox(1050, 320, 1120, 390)

  // ---------- 紫色圆圈 / 半实心圆 ----------
  pcirc(390, 300, 44, t: 2.6pt)
  pcirc(430, 895, 55, t: 2.4pt)
  pcirc(720, 895, 55, t: 2.4pt)
  pcirc(1005, 350, 36, t: 2.2pt)
  pcirc(1005, 555, 40, t: 2.4pt)
  // 两处半实心紫圆（带白色槽口）
  circ(1155, 295, 40, fill: purple)
  draw.rect(P(1135, 285), P(1175, 305), fill: white, stroke: none)
  circ(1005, 510, 38, fill: purple)
  draw.rect(P(985, 500), P(1025, 520), fill: white, stroke: none)

  // ---------- 紫色叉号 ----------
  for (mx, my) in ((640, 322), (684, 322), (728, 322), (806, 286), (1362, 246), (1375, 224), (1268, 428), (1278, 452), (626, 512), (716, 512), (225, 852), (424, 852), (288, 852), (588, 852), (820, 852), (1100, 250), (1420, 90), (1465, 430), (1225, 430)) {
    pxmark(mx, my, s: 13)
  }
  // ---------- 紫色细线与加号、箭头 ----------
  draw.line(P(80, 1150), P(1470, 1150), stroke: (paint: purple, thickness: 1.6pt))
  draw.line(P(860, 400), P(1010, 392), P(1120, 420), stroke: (paint: purple, thickness: 1.8pt))
  pplus(1315, 878); pplus(1115, 965); pplus(1378, 858)
  // 底部紫色上箭头
  for ax in (188, 682) {
    draw.line(P(ax - 10, 1176), P(ax, 1160), P(ax + 10, 1176), stroke: (paint: purple, thickness: 2.2pt))
    draw.line(P(ax, 1160), P(ax, 1178), stroke: (paint: purple, thickness: 2.2pt))
  }
  // 右上角紫色加号与圆圈
  pcirc(1310, 500, 22, t: 2.0pt)
})
