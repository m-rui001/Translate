// 图 18.10　反冲离子动量谱仪装置示意
// 上半：立体剖视透视图（从靶室经五极透镜、永久磁铁、后门阳极到微通道板系统）；
// 下半：装配剖视图（进气口、内/外圆筒、ΔX 间距、准直器、五极透镜、永久磁铁、微通道板探测系统）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1370
#let H = 2004
#let w-cm = 15
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
// 像素坐标 → 画布坐标（左上原点，y 向下）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
// 多边形快捷画法（坐标以 P 给出）
#let poly(fill: none, stroke: none, ..pts) = draw.line(..pts.pos(), close: true, fill: fill, stroke: stroke)

// 在矩形内绘制斜线阴影（方向 1：x+y 常数；方向 2：x-y 常数）
#let hatch(x0, y0, x1, y1, sp: 20, diag: 1, sw: 0.38pt, col: ink) = {
  if diag == 1 {
    let c = x0 + y0 + sp
    while c < x1 + y1 {
      let xa = calc.max(x0, c - y1)
      let xb = calc.min(x1, c - y0)
      if xa < xb {
        draw.line(P(xa, c - xa), P(xb, c - xb), stroke: sw + col)
      }
      c += sp
    }
  } else {
    let c = x0 - y1 + sp
    while c < x1 - y0 {
      let xa = calc.max(x0, c + y0)
      let xb = calc.min(x1, c + y1)
      if xa < xb {
        draw.line(P(xa, xa - c), P(xb, xb - c), stroke: sw + col)
      }
      c += sp
    }
  }
}

// 带边界的剖面块：矩形 + 两向斜线阴影
#let section(x0, y0, x1, y1, sp: 22, sw: 0.38pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + ink)
  hatch(x0, y0, x1, y1, sp: sp, diag: 1, sw: sw)
  hatch(x0, y0, x1, y1, sp: sp * 1.6, diag: 2, sw: sw)
}
// 点状填充块（仅浅灰底 + 细点）
#let stipple(x0, y0, x1, y1, sp: 11) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e8e8e8"), stroke: 0.8pt + ink)
  let yy = y0 + sp
  while yy < y1 {
    let xx = x0 + sp
    while xx < x1 {
      draw.circle(P(xx, yy), radius: 0.9 * u, fill: rgb("#555555"), stroke: none)
      xx += sp
    }
    yy += sp
  }
}
// 引线标注：文字 + 从文字旁引到目标的细线
#let label(txt, tx, ty, lx, ly, anchor: "west", size: 8pt) = {
  draw.content(P(tx, ty), text(size: size, weight: "bold")[#txt], anchor: anchor)
  if lx != none {
    draw.line(P(lx, ly), P(tx, ty), stroke: 0.7pt + ink)
  }
}

#context canvas({
  // 满幅白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 上半：立体剖视图 =====================
  // ---- 微通道板系统：左侧圆柱鼓 ----
  // 前端八边形法兰面（近似为圆）与筒身
  draw.circle(P(170, 668), radius: 112 * u, stroke: 1.3pt + ink, fill: white)
  draw.circle(P(345, 655), radius: (95 * u, 92 * u), stroke: 1.3pt + ink, fill: rgb("#f4f4f4"))
  draw.line(P(170, 556), P(345, 563), stroke: 1.3pt + ink)
  draw.line(P(170, 780), P(345, 747), stroke: 1.3pt + ink)
  // 筒身点纹
  for k in range(0, 10) {
    let y = 575 + k * 18
    draw.line(P(215, y), P(330, 563 + k * 17), stroke: 0.4pt + rgb("#888888"), dash: "dotted")
  }
  // 后门阳极：锯齿形“backgammon”电极（梯形板上锯齿）
  poly(fill: rgb("#fafafa"), stroke: 1.2pt + ink,
    P(100, 625), P(232, 592), P(240, 690), P(105, 750))
  let zig = ((112, 735), (140, 632), (155, 720), (175, 618), (190, 705), (212, 600), (226, 688))
  draw.line(..zig.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + ink)
  // 环状电极
  draw.circle(P(320, 672), radius: (26 * u, 74 * u), stroke: 1.1pt + ink, fill: white)
  draw.circle(P(335, 668), radius: (20 * u, 66 * u), stroke: 1.1pt + ink, fill: none)

  // ---- 反冲离子飞行轨迹（由磁铁出口收敛到微通道板）----
  for k in range(0, 7) {
    let y0 = 608 + k * 9
    let y1 = 648 + k * 4.2
    draw.line(P(745, y0), P(392, y1), stroke: 0.8pt + ink)
  }
  poly(fill: ink, stroke: none, P(388, 654), P(404, 646), P(400, 660))

  // ---- 永久磁铁：三块错叠的斜置板 ----
  // 底板
  poly(fill: rgb("#fafafa"), stroke: 1.2pt + ink,
    P(520, 640), P(770, 545), P(880, 620), P(790, 740), P(800, 770), P(525, 700))
  // 中层板
  poly(fill: rgb("#f7f7f7"), stroke: 1.2pt + ink,
    P(520, 590), P(760, 505), P(875, 568), P(790, 690), P(790, 715), P(525, 640))
  // 顶板（带波浪形通光孔）
  poly(fill: rgb("#ffffff"), stroke: 1.2pt + ink,
    P(520, 508), P(625, 442), P(880, 528), P(785, 608), P(785, 632), P(520, 545))
  // 顶板中央波浪孔
  let wv = ((612, 560), (620, 535), (640, 520), (662, 525), (680, 540), (700, 548), (722, 558), (738, 585), (760, 600), (748, 628), (728, 632), (710, 612), (690, 588), (662, 570), (638, 578))
  draw.line(..wv.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + ink, close: true, fill: rgb("#f2f2f2"))

  // ---- 五极透镜：两组同轴环筒 ----
  // 第一组环
  draw.circle(P(845, 507), radius: (70 * u, 88 * u), stroke: 1.2pt + ink, fill: rgb("#fafafa"))
  draw.circle(P(850, 507), radius: (52 * u, 68 * u), stroke: 1.0pt + ink, fill: white)
  draw.circle(P(945, 472), radius: (68 * u, 86 * u), stroke: 1.2pt + ink, fill: rgb("#f5f5f5"))
  draw.circle(P(950, 472), radius: (50 * u, 66 * u), stroke: 1.0pt + ink, fill: white)
  // 两环之间的连接筒
  draw.line(P(845, 419), P(945, 386), stroke: 1.2pt + ink)
  draw.line(P(845, 595), P(945, 558), stroke: 1.2pt + ink)
  // 透镜内极板
  draw.line(P(905, 440), P(985, 415), stroke: 1.0pt + ink)
  draw.line(P(905, 535), P(985, 510), stroke: 1.0pt + ink)

  // ---- 靶室：右侧大圆筒 + 端面 ----
  draw.circle(P(1140, 333), radius: (66 * u, 72 * u), stroke: 1.3pt + ink, fill: rgb("#fbfbfb"))
  draw.circle(P(1128, 338), radius: (40 * u, 44 * u), stroke: 1.0pt + ink, fill: white)
  draw.circle(P(1128, 338), radius: (14 * u, 15 * u), stroke: 1.0pt + ink, fill: rgb("#e0e0e0"))
  // 圆筒筒身
  draw.line(P(1075, 262), P(945, 292), stroke: 1.3pt + ink)
  draw.line(P(1080, 410), P(948, 452), stroke: 1.3pt + ink)
  draw.arc(P(1005, 305), start: 160deg, stop: 200deg, radius: 60 * u, stroke: 1.2pt + ink)
  // 靶室上的小孔与接口
  draw.circle(P(1078, 320), radius: 14 * u, stroke: 1.0pt + ink, fill: white)
  draw.rect(P(1058, 420), P(1082, 445), stroke: 1.0pt + ink, fill: rgb("#dcdcdc"))
  // 束流管道（左上出口）
  draw.line(P(945, 292), P(872, 196), stroke: 2.2pt + ink)
  draw.line(P(948, 452), P(948, 452), stroke: 2.2pt + ink)
  draw.line(P(1005, 440), P(950, 470), stroke: 1.2pt + ink)

  // ---- 靶气进气管与针阀 ----
  draw.line(P(1090, 132), P(1090, 248), stroke: 1.6pt + ink)
  draw.circle(P(1090, 252), radius: 5 * u, fill: ink, stroke: none)
  draw.line(P(1090, 60), P(1090, 122), stroke: 1.4pt + ink, dash: "dashed")
  poly(fill: ink, stroke: none, P(1084, 122), P(1096, 122), P(1090, 136))
  draw.content(P(1085, 24), text(size: 8.6pt, weight: "bold")[靶气体], anchor: "north")

  // ---- 离子束：斜穿靶室的箭头（右上入，左上出）----
  draw.line(P(1345, 440), P(840, 192), stroke: 1.1pt + ink)
  poly(fill: ink, stroke: none, P(836, 190), P(856, 190), P(848, 202))
  draw.content(P(1215, 472), text(size: 8.4pt, weight: "bold")[离子束], anchor: "west")

  // ---- +700V 偏压馈通与接地 ----
  draw.line(P(1190, 370), P(1245, 352), stroke: 1.0pt + ink)
  draw.line(P(1245, 352), P(1245, 380), stroke: 1.0pt + ink)
  draw.line(P(1292, 300), P(1292, 355), stroke: 1.0pt + ink)
  draw.line(P(1275, 322), P(1292, 322), stroke: 1.0pt + ink)
  draw.line(P(1292, 345), P(1312, 345), stroke: 1.0pt + ink)
  draw.line(P(1292, 352), P(1312, 352), stroke: 1.0pt + ink)
  draw.line(P(1292, 359), P(1312, 359), stroke: 1.0pt + ink)
  draw.content(P(1272, 388), text(size: 8.4pt, weight: "bold")[+700V], anchor: "west")

  // ---- 上半图引线标注 ----
  label("单透镜", 700, 263, 930, 425, anchor: "west")
  label("永磁体", 420, 322, 610, 448, anchor: "west")
  label("微通道板系统", 95, 385, 290, 475, anchor: "west", size: 7.6pt)
  label("\"BACKGAMMON\"", 6, 440, 100, 560, anchor: "west", size: 7.6pt)

  // ===================== 下半：装配剖视图 =====================
  // ---- 顶部靶室法兰与立管 ----
  // 法兰盘
  section(148, 978, 420, 1002, sp: 12)
  // 立管（筒壁剖面）
  section(168, 1002, 198, 1192, sp: 11)
  section(388, 1002, 418, 1192, sp: 11)
  draw.line(P(200, 1002), P(200, 1190), stroke: 0.7pt + ink)
  draw.line(P(386, 1002), P(386, 1190), stroke: 0.7pt + ink)
  // 顶部外壳横块（左右延伸）
  section(68, 1192, 168, 1258, sp: 12)
  section(418, 1192, 508, 1258, sp: 12)
  section(168, 1192, 418, 1228, sp: 12)
  // 小螺钉/压环
  draw.rect(P(248, 1212), P(322, 1226), stroke: 0.8pt + ink, fill: rgb("#e6e6e6"))
  // 下压环
  section(124, 1258, 434, 1282, sp: 12)
  // 内腔顶板
  draw.rect(P(140, 1282), P(420, 1302), stroke: 1.0pt + ink, fill: white)
  draw.line(P(178, 1302), P(178, 1378), stroke: 1.0pt + ink)
  draw.line(P(382, 1302), P(382, 1378), stroke: 1.0pt + ink)
  // 内腔上法兰（带竖纹）
  section(172, 1366, 388, 1384, sp: 10)
  for k in range(0, 12) {
    let x = 190 + k * 17
    draw.line(P(x, 1332), P(x, 1366), stroke: 0.8pt + ink)
  }
  draw.rect(P(160, 1320), P(400, 1334), stroke: 0.8pt + ink, fill: rgb("#e8e8e8"))

  // ---- 内圆筒（两根竖剖面壁）----
  section(208, 1384, 226, 1672, sp: 10)
  section(300, 1384, 318, 1672, sp: 10)
  // 内圆筒内壁线
  draw.line(P(228, 1384), P(228, 1670), stroke: 0.6pt + ink)
  draw.line(P(298, 1384), P(298, 1670), stroke: 0.6pt + ink)
  // 内圆筒顶部横向连接（法兰）
  draw.rect(P(160, 1378), P(400, 1392), stroke: 0.9pt + ink, fill: white)

  // ---- 外圆筒（外壳壁）----
  // 左竖壁
  section(68, 1258, 92, 1855, sp: 12)
  // 底部横壁
  section(68, 1832, 520, 1856, sp: 12)
  // 右侧阶梯壁
  section(500, 1258, 530, 1806, sp: 12)
  section(462, 1802, 520, 1855, sp: 12)
  // 右端台阶（进磁铁区前的凸台）
  section(418, 1258, 530, 1282, sp: 12)

  // ---- 进气口 GASINLET ----
  draw.line(P(55, 1556), P(152, 1556), stroke: 1.2pt + ink)
  poly(fill: ink, stroke: none, P(152, 1556), P(136, 1548), P(136, 1564))
  draw.line(P(95, 1556), P(205, 1556), stroke: 0.8pt + ink)
  draw.content(P(96, 1494), text(size: 7.6pt, weight: "bold")[进气口], anchor: "west")
  // 进气斜管
  draw.line(P(108, 1548), P(208, 1450), stroke: 1.4pt + ink)

  // ---- 中心轴线（点划线）----
  draw.line(P(68, 1556), P(1330, 1556), stroke: 0.8pt + ink, dash: (10pt, 3pt, 2pt, 3pt))
  draw.line(P(268, 978), P(268, 1990), stroke: 0.8pt + ink, dash: (10pt, 3pt, 2pt, 3pt))

  // ---- 五极透镜（Einzel lens）----
  // 上下灰色点状极块
  stipple(412, 1318, 620, 1398, sp: 14)
  stipple(412, 1700, 620, 1778, sp: 14)
  // 中央上下极板（剖面阴影）
  section(432, 1428, 620, 1462, sp: 11)
  section(432, 1612, 620, 1646, sp: 11)
  // 电极内侧间隙面
  draw.line(P(432, 1462), P(620, 1462), stroke: 0.8pt + ink)
  draw.line(P(432, 1612), P(620, 1612), stroke: 0.8pt + ink)
  // 左侧入口小极片
  section(398, 1438, 432, 1470, sp: 9)
  section(398, 1604, 432, 1636, sp: 9)
  // 右侧竖支撑板
  section(590, 1398, 618, 1700, sp: 10)
  // 透镜内腔框线
  draw.line(P(432, 1462), P(432, 1612), stroke: 0.8pt + ink)
  draw.line(P(455, 1470), P(455, 1604), stroke: 0.6pt + ink)
  draw.line(P(580, 1470), P(580, 1604), stroke: 0.6pt + ink)
  // 反冲离子束箭头（沿轴向右）
  draw.line(P(432, 1556), P(580, 1556), stroke: 1.2pt + ink)
  poly(fill: ink, stroke: none, P(580, 1556), P(562, 1548), P(562, 1564))
  draw.content(P(520, 1462), text(size: 7.2pt, weight: "bold")[反冲离子], anchor: "center")
  // 电极引出线（细斜线）
  draw.line(P(548, 1646), P(560, 1700), stroke: 0.7pt + ink)
  draw.line(P(505, 1462), P(515, 1420), stroke: 0.7pt + ink)

  // ---- 永久磁铁（交叉网纹块，上下各一）----
  // 上磁铁
  draw.rect(P(600, 1410), P(740, 1498), fill: rgb("#e4e4e4"), stroke: 1.0pt + ink)
  hatch(600, 1410, 740, 1498, sp: 10, diag: 1, sw: 0.55pt)
  hatch(600, 1410, 740, 1498, sp: 10, diag: 2, sw: 0.55pt)
  // 下磁铁
  draw.rect(P(600, 1630), P(740, 1718), fill: rgb("#e4e4e4"), stroke: 1.0pt + ink)
  hatch(600, 1630, 740, 1718, sp: 10, diag: 1, sw: 0.55pt)
  hatch(600, 1630, 740, 1718, sp: 10, diag: 2, sw: 0.55pt)
  // 磁铁之间通道，及左侧磁铁压块
  section(568, 1498, 600, 1630, sp: 10)
  section(540, 1410, 568, 1498, sp: 10)
  section(540, 1630, 568, 1718, sp: 10)
  // 磁铁左侧支撑
  section(530, 1498, 600, 1512, sp: 9)
  section(530, 1618, 600, 1630, sp: 9)

  // ---- 右侧真空室外壳 ----
  // 左壁（上下两段，中间留束流通道）
  section(716, 1268, 742, 1502, sp: 11)
  section(716, 1628, 742, 1874, sp: 11)
  // 顶/底/右壁
  section(716, 1268, 1332, 1292, sp: 11)
  section(716, 1850, 1332, 1874, sp: 11)
  section(1308, 1268, 1332, 1874, sp: 11)
  // 右侧室内壁线
  
  // 磁铁外护套（右侧壁外）
  section(742, 1268, 806, 1292, sp: 11)

  // ---- 微通道板探测系统（右侧室内部件）----
  // 外框
  draw.rect(P(980, 1332), P(1136, 1796), stroke: 1.0pt + ink, fill: white)
  section(980, 1332, 1136, 1360, sp: 9)
  section(980, 1768, 1136, 1796, sp: 9)
  draw.line(P(1136, 1360), P(1136, 1768), stroke: 0.7pt + ink)
  draw.line(P(1018, 1360), P(1018, 1768), stroke: 0.9pt + ink)
  draw.line(P(1092, 1360), P(1092, 1768), stroke: 0.9pt + ink)
  // 顶部小块与格栅
  section(1000, 1360, 1092, 1392, sp: 8)
  draw.rect(P(1020, 1400), P(1090, 1428), stroke: 0.8pt + ink, fill: white)
  for k in range(0, 9) {
    let x = 1026 + k * 8
    draw.line(P(x, 1402), P(x, 1426), stroke: 0.8pt + ink)
  }
  // 中央通道
  draw.line(P(1020, 1428), P(1090, 1428), stroke: 0.8pt + ink)
  draw.line(P(1020, 1688), P(1090, 1688), stroke: 0.8pt + ink)
  // 底部格栅与收集极
  draw.rect(P(1020, 1690), P(1090, 1720), stroke: 0.8pt + ink, fill: white)
  for k in range(0, 9) {
    let x = 1026 + k * 8
    draw.line(P(x, 1692), P(x, 1718), stroke: 0.8pt + ink)
  }
  section(1000, 1720, 1092, 1768, sp: 8)
  // 后门阳极（上部阳极条）
  draw.rect(P(1040, 1430), P(1092, 1440), stroke: 0.6pt + ink, fill: ink)
  // 电位栅（下部栅极）
  draw.rect(P(1000, 1688), P(1020, 1700), stroke: 0.8pt + ink, fill: ink)
  // 透视导线（斜线）
  draw.line(P(990, 1796), P(1018, 1730), stroke: 0.6pt + ink, dash: "dashed")
  draw.line(P(1008, 1400), P(1022, 1500), stroke: 0.6pt + ink, dash: "dashed")

  // ---- 下部图引线标注 ----
  draw.content(P(640, 1210), text(size: 7.8pt, weight: "bold")[永磁体], anchor: "west")
  draw.line(P(700, 1236), P(670, 1410), stroke: 0.7pt + ink)
  draw.content(P(1148, 1468), text(size: 7.6pt, weight: "bold")[BACKGAMMON], anchor: "west")
  draw.content(P(1148, 1500), text(size: 7.6pt, weight: "bold")[阳极], anchor: "west")
  draw.line(P(1146, 1490), P(1092, 1500), stroke: 0.7pt + ink)
  draw.content(P(812, 1715), text(size: 7.6pt, weight: "bold")[电势], anchor: "west")
  draw.content(P(812, 1748), text(size: 7.6pt, weight: "bold")[栅极], anchor: "west")
  draw.line(P(898, 1730), P(1010, 1688), stroke: 0.7pt + ink)
  draw.content(P(820, 1812), text(size: 7.4pt, weight: "bold")[微通道板系统], anchor: "west")
  draw.line(P(898, 1832), P(1005, 1790), stroke: 0.7pt + ink)
  draw.content(P(98, 1588), text(size: 7.6pt, weight: "bold")[内筒], anchor: "west")
  draw.content(P(98, 1618), text(size: 7.6pt, weight: "bold")[], anchor: "west")
  draw.line(P(175, 1608), P(208, 1610), stroke: 0.7pt + ink)
  draw.content(P(98, 1698), text(size: 7.6pt, weight: "bold")[外筒], anchor: "west")
  draw.line(P(210, 1716), P(150, 1830), stroke: 0.7pt + ink)
  // ΔX 间距标注
  draw.line(P(226, 1728), P(300, 1728), stroke: 0.9pt + ink)
  poly(fill: ink, stroke: none, P(226, 1728), P(240, 1722), P(240, 1734))
  poly(fill: ink, stroke: none, P(300, 1728), P(286, 1722), P(286, 1734))
  draw.content(P(263, 1702), text(size: 8.4pt)[$Delta X$], anchor: "north")
  // 五极透镜引线
  draw.content(P(620, 1905), text(size: 7.8pt, weight: "bold")[单透镜], anchor: "west")
  draw.line(P(618, 1922), P(540, 1640), stroke: 0.7pt + ink)
  // 准直器
  section(190, 1902, 248, 1918, sp: 8)
  section(282, 1902, 338, 1918, sp: 8)
  draw.line(P(190, 1900), P(140, 1916), stroke: 0.7pt + ink)
  draw.line(P(338, 1900), P(350, 1918), stroke: 0.7pt + ink)
  draw.content(P(90, 1982), text(size: 7.8pt, weight: "bold")[准直器], anchor: "west")
  draw.line(P(186, 1968), P(212, 1922), stroke: 0.7pt + ink)
})
