// 图 7.3：小鼠发育过程中 5-甲基胞嘧啶（5mC）的动态变化
// 全 CeTZ 重绘（简化示意图）：a 卵裂与着床前发育；b 原肠胚/器官发生期胚胎；c 配子发生；
// 下方为相对 5mC 含量曲线、从头甲基化时相及关键事件框。
#set page(width: 13cm, height: (13 * 807 / 1524) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1524
#let H = 807
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let blue = rgb("#4a7ab5")
#let red = rgb("#d95a5a")
#let green = rgb("#2f8a4a")
#let band-col = rgb("#1f4e79")

// ===== 颜色 =====
#let egg-fill = rgb("#f2d8d0")
#let egg-edge = rgb("#9a6a5a")
#let emb-fill = rgb("#d8c8d8")
#let emb-edge = rgb("#8a7a8a")
#let pri-fill = rgb("#e8b0a8")

// ===== 图元 =====
// 圆形细胞（可含多个小卵裂球）
#let cell(x, y, r, n: 0, fill: egg-fill, edge: egg-edge, inner-fill: rgb("#f8e8e0")) = {
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: 1.5pt + edge)
  if n == 2 {
    for (dx, dy) in ((-r * 0.42, 0), (r * 0.42, 0)) {
      draw.circle(P(x + dx, y + dy), radius: r * 0.44 * u, fill: inner-fill, stroke: 1.2pt + edge)
    }
  } else if n == 4 {
    for (dx, dy) in ((-r * 0.4, -r * 0.35), (r * 0.4, -r * 0.35), (-r * 0.4, r * 0.4), (r * 0.4, r * 0.4)) {
      draw.circle(P(x + dx, y + dy), radius: r * 0.36 * u, fill: inner-fill, stroke: 1.2pt + edge)
    }
  } else if n == 8 {
    for (dx, dy) in ((-r * 0.46, -r * 0.2), (-r * 0.2, -r * 0.46), (r * 0.2, -r * 0.46), (r * 0.46, -r * 0.2), (-r * 0.42, r * 0.32), (r * 0.42, r * 0.32), (0, 0), (0, r * 0.46)) {
      draw.circle(P(x + dx, y + dy), radius: r * 0.24 * u, fill: inner-fill, stroke: 1.1pt + edge)
    }
  } else if n == 16 {
    for i in range(14) {
      let a = 360deg * i / 14
      draw.circle(P(x + r * 0.58 * calc.cos(a), y + r * 0.58 * calc.sin(a)), radius: r * 0.25 * u, fill: inner-fill, stroke: 1pt + edge)
    }
    draw.circle(P(x, y), radius: r * 0.3 * u, fill: inner-fill, stroke: 1pt + edge)
  }
}

// 类豆形胚胎
#let bean(x, y, w, h, fill: emb-fill, edge: emb-edge, inner: none) = {
  let pts = ()
  for i in range(48) {
    let t = 360deg * i / 48
    let cx = calc.cos(t)
    let xx = x + (w / 2) * (cx - 0.30 * (1 + cx) * cx)
    let yy = y + (h / 2) * calc.sin(t)
    pts.push(P(xx, yy))
  }
  draw.line(..pts, close: true, fill: fill, stroke: 1.4pt + edge)
  if inner != none {
    draw.circle(P(x - w * 0.14, y), radius: ((w * 0.19) * u, (h * 0.32) * u), fill: inner, stroke: 1pt + edge)
  }
}

// 绿色 PGC 小点
#let pgc(x, y, r: 3.5) = {
  draw.circle(P(x, y), radius: r * u, fill: rgb("#2f9a3a"), stroke: none)
}

// 图内文字
#let lab(x, y, s, size: 6.5pt, anchor: "center", fill: ink, weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight, s), anchor: anchor)
}

// 事件框
#let ebox(x0, y0, x1, y1, s, bg: white, tcol: white, edge: none, tsize: 6.2pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: bg, stroke: if edge == none { none } else { 1.3pt + edge }, radius: 0.03)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: tsize, fill: tcol, s), anchor: "center")
}

// 引线箭头
#let lead(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.1pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 面板字母 =====================
  lab(125, 58, "a", size: 15pt, weight: "bold")
  lab(525, 58, "b", size: 15pt, weight: "bold")
  lab(1000, 58, "c", size: 15pt, weight: "bold")

  // ===================== 时间轴条带 =====================
  draw.rect(P(38, 264), P(1508, 298), fill: band-col, stroke: none)
  draw.line(P(1506, 256), P(1522, 281), P(1506, 306), close: true, fill: band-col, stroke: none)
  let band-labels = (
    (68, "受精"), (138, "受精卵"), (214, "2 细胞"), (290, "4 细胞"), (366, "8 细胞"), (442, "桑葚胚"), (516, "囊胚"),
    (610, "E6.25"), (675, "E7.25"), (740, "E8.5"), (805, "E9.5"), (870, "E10.5"), (935, "E11.5"), (1000, "E12.5"), (1062, "E13.5~"),
    (1125, "出生"), (1162, "P3"), (1198, "P5"), (1234, "P8"), (1270, "P10"), (1306, "P12"), (1342, "P14"), (1378, "P20"), (1414, "P25"), (1465, "受精"),
  )
  for (x, s) in band-labels {
    draw.content(P(x, 281), text(size: 5.8pt, fill: white, s), anchor: "center")
  }

  // ===================== a：卵裂与着床前发育 =====================
  // 卵母细胞/受精
  cell(70, 196, 25, fill: egg-fill, edge: egg-edge)
  draw.circle(P(70, 196), radius: 35 * u, fill: none, stroke: 1.5pt + egg-edge)
  draw.circle(P(42, 168), radius: 7.5 * u, fill: egg-fill, stroke: 1.2pt + egg-edge)
  draw.bezier(P(112, 134), P(100, 152), P(90, 166), P(80, 178), stroke: 2pt + rgb("#555555"))
  draw.line(P(112, 134), P(118, 128), stroke: 2pt + rgb("#555555"))
  lab(38, 158, "PB", size: 6.2pt)
  lab(104, 166, "ZP", size: 6.2pt)
  lead(45, 163, 54, 174)
  lead(108, 170, 105, 186)
  // 受精卵
  cell(138, 196, 24)
  draw.circle(P(130, 190), radius: 8 * u, fill: rgb("#f8e8e0"), stroke: 1.2pt + egg-edge)
  draw.circle(P(147, 201), radius: 8 * u, fill: rgb("#f8e8e0"), stroke: 1.2pt + egg-edge)
  // 2、4、8 细胞
  cell(214, 196, 25, n: 2)
  cell(290, 196, 25, n: 4)
  cell(366, 196, 26, n: 8)
  // 桑葚胚
  cell(442, 196, 27, n: 16)
  // 囊胚
  draw.circle(P(516, 196), radius: 30 * u, fill: egg-fill, stroke: 1.5pt + egg-edge)
  draw.circle(P(522, 199), radius: 20 * u, fill: white, stroke: 1pt + egg-edge)
  for (dx, dy) in ((-13, -12), (-3, -16), (-12, -2), (-3, -5)) {
    draw.circle(P(516 + dx, 196 + dy), radius: 7 * u, fill: pri-fill, stroke: 1.1pt + egg-edge)
  }
  lab(494, 152, "ICM", size: 6.2pt)
  lab(550, 162, "TE", size: 6.2pt)
  lead(500, 158, 504, 176)
  lead(544, 168, 534, 184)

  // ===================== b：胚胎发育（E6.25–E13.5~） =====================
  // E6.25：圆柱形卵柱
  draw.circle(P(610, 185), radius: (24 * u, 50 * u), fill: emb-fill, stroke: 1.4pt + emb-edge)
  draw.circle(P(614, 180), radius: (10 * u, 38 * u), fill: pri-fill, stroke: 1.1pt + emb-edge)
  lab(462, 100, "胚外外胚层", size: 6.2pt, anchor: "west")
  lead(560, 106, 596, 148)
  lab(612, 122, "外胚层", size: 6.2pt, anchor: "west")
  lead(620, 128, 612, 165)
  lab(446, 238, "脏壁内胚层", size: 6.0pt, anchor: "west")
  lead(572, 234, 601, 218)

  // E7.25：卵形杯状胚胎
  draw.circle(P(675, 185), radius: (29 * u, 46 * u), fill: emb-fill, stroke: 1.4pt + emb-edge)
  draw.circle(P(670, 190), radius: (17 * u, 33 * u), fill: rgb("#f2e2e8"), stroke: 1.1pt + emb-edge)
  lab(690, 96, "PGC 前体", size: 6.4pt)
  lead(672, 102, 668, 148)
  lead(700, 102, 680, 168)

  // E8.5：伸长的胚胎，具尿囊与迁移中的 PGC
  bean(735, 188, 44, 96, fill: emb-fill, edge: emb-edge, inner: pri-fill)
  draw.circle(P(762, 138), radius: (12 * u, 19 * u), fill: pri-fill, stroke: 1.2pt + emb-edge)
  pgc(748, 198); pgc(754, 210); pgc(760, 222)
  lab(772, 92, "尿囊", size: 6.2pt)
  lead(766, 98, 764, 120)
  lab(790, 242, "体节", size: 6.2pt)
  lead(782, 236, 762, 216)

  // E9.5：C 形胚胎
  bean(812, 185, 38, 90, fill: emb-fill, edge: emb-edge, inner: rgb("#e8d0d8"))
  draw.circle(P(805, 150), radius: 10 * u, fill: emb-fill, stroke: 1.2pt + emb-edge)
  for (gx, gy) in ((819, 190), (812, 205), (804, 220), (826, 215)) { pgc(gx, gy) }
  lab(834, 122, "迁移 PGC", size: 6.2pt)
  lead(804, 116, 760, 140)
  lead(848, 116, 824, 166)

  // E10.5：PGC 抵达生殖嵴
  bean(875, 180, 42, 98, fill: emb-fill, edge: emb-edge, inner: pri-fill)
  draw.circle(P(865, 146), radius: 11 * u, fill: emb-fill, stroke: 1.2pt + emb-edge)
  for (gx, gy) in ((890, 180), (896, 190), (888, 196)) { pgc(gx, gy) }
  lab(886, 92, "PGC（生殖嵴）", size: 6.2pt)
  lead(890, 98, 886, 166)

  // E11.5：PGC 进入性腺
  bean(945, 178, 42, 100, fill: emb-fill, edge: emb-edge, inner: pri-fill)
  draw.circle(P(935, 144), radius: 11 * u, fill: emb-fill, stroke: 1.2pt + emb-edge)
  for (gx, gy) in ((935, 182), (941, 188), (933, 192)) { pgc(gx, gy) }
  lab(946, 242, "PGC（性腺）", size: 6.2pt)
  lead(940, 234, 936, 198)

  // E12.5
  bean(1012, 180, 44, 102, fill: emb-fill, edge: emb-edge, inner: pri-fill)
  draw.circle(P(1000, 144), radius: 12 * u, fill: emb-fill, stroke: 1.2pt + emb-edge)
  for (gx, gy) in ((1002, 185), (1008, 190)) { pgc(gx, gy) }

  // E13.5~
  bean(1080, 185, 42, 108, fill: emb-fill, edge: emb-edge, inner: pri-fill)
  draw.circle(P(1070, 142), radius: 14 * u, fill: emb-fill, stroke: 1.2pt + emb-edge)
  draw.line(P(1063, 140), P(1072, 143), stroke: 1.1pt + ink)

  // ===================== c：配子发生 =====================
  // 雄性
  draw.content(P(1106, 86), text(size: 7.4pt, fill: rgb("#3a5fa8"), weight: "bold", "♂ 雄性"), anchor: "center")
  for (cx, rr) in ((1168, 10), (1208, 10), (1250, 11), (1294, 12), (1338, 12), (1380, 9)) {
    draw.circle(P(cx, 98), radius: rr * u, fill: rgb("#7a9ac8"), stroke: 1.2pt + rgb("#3a5a8a"))
  }
  for (sx, ty) in ((1425, 48), (1472, 44)) {
    draw.bezier(P(sx, 96), P(sx - 3, 78), P(sx + 4, 62), P(sx + 2, ty), stroke: 1.6pt + rgb("#3a5a8a"))
    draw.circle(P(sx, 94), radius: 7 * u, fill: rgb("#7a9ac8"), stroke: 1.2pt + rgb("#3a5a8a"))
  }
  // 雌性
  draw.content(P(1110, 165), text(size: 7.4pt, fill: rgb("#c04a3a"), weight: "bold", "♀ 雌性"), anchor: "center")
  for (cx, rr) in ((1140, 13), (1184, 13), (1232, 17), (1284, 21), (1338, 27)) {
    draw.circle(P(cx, 198), radius: rr * u, fill: egg-fill, stroke: 1.4pt + egg-edge)
    draw.circle(P(cx, 198), radius: rr * 0.45 * u, fill: rgb("#f8e8e0"), stroke: 1pt + egg-edge)
  }
  // 有腔卵泡
  draw.circle(P(1400, 190), radius: 38 * u, fill: egg-fill, stroke: 1.5pt + egg-edge)
  draw.circle(P(1400, 190), radius: 26 * u, fill: rgb("#fbf2ee"), stroke: 1pt + egg-edge)
  draw.circle(P(1388, 197), radius: 13 * u, fill: egg-fill, stroke: 1.2pt + egg-edge)
  draw.circle(P(1388, 197), radius: 6 * u, fill: rgb("#f8e8e0"), stroke: 1pt + egg-edge)
  // 排卵后卵母细胞
  draw.circle(P(1482, 198), radius: 14 * u, fill: egg-fill, stroke: 1.4pt + egg-edge)
  draw.circle(P(1482, 198), radius: 6 * u, fill: rgb("#f8e8e0"), stroke: 1pt + egg-edge)
  // 初级/次级卵母细胞标注
  draw.line(P(1168, 232), P(1310, 232), stroke: 1.4pt + ink)
  draw.line(P(1168, 232), P(1168, 239), stroke: 1.4pt + ink)
  draw.line(P(1310, 232), P(1310, 239), stroke: 1.4pt + ink)
  lab(1239, 247, "初级卵母细胞", size: 6.3pt)
  draw.line(P(1345, 232), P(1468, 232), stroke: 1.4pt + ink)
  draw.line(P(1345, 232), P(1345, 239), stroke: 1.4pt + ink)
  draw.line(P(1468, 232), P(1468, 239), stroke: 1.4pt + ink)
  lab(1406, 247, "次级卵母细胞", size: 6.3pt)

  // ===================== 下方：相对 5mC 含量 =====================
  // 坐标轴
  draw.line(P(150, 682), P(150, 360), stroke: 2.4pt + ink, mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.content(P(96, 520), text(size: 8pt, fill: ink, rotate(-90deg, reflow: true)[相对 5mC 含量]), anchor: "center")

  // 从头甲基化时相（虚线 + 竖排标注）
  draw.line(P(470, 360), P(470, 682), stroke: (paint: rgb("#555555"), thickness: 1.3pt, dash: "dashed"))
  draw.content(P(452, 520), text(size: 7.8pt, fill: ink, rotate(-90deg, reflow: true)[从头甲基化]), anchor: "center")

  // ----- 曲线 -----
  // 公鼠（蓝）
  draw.line(P(170, 432), P(252, 432), stroke: 2.6pt + blue)
  draw.bezier(P(252, 432), P(262, 560), P(274, 630), P(312, 630), stroke: 2.6pt + blue)
  draw.line(P(312, 630), P(472, 630), stroke: 2.6pt + blue)
  // 母鼠（红）
  draw.line(P(170, 472), P(252, 472), stroke: 2.6pt + red)
  draw.bezier(P(252, 472), P(268, 565), P(292, 630), P(332, 630), stroke: 2.6pt + red)
  draw.line(P(332, 630), P(472, 630), stroke: 2.6pt + blue)
  // 黑线：从头甲基化
  draw.line(P(472, 630), P(612, 432), stroke: 2.6pt + rgb("#222222"))
  // 绿线
  draw.line(P(612, 432), P(722, 438), P(1002, 630), P(1052, 630), stroke: 2.6pt + green)
  // 公鼠：父源印记建立后上升，高平台
  draw.bezier(P(1052, 630), P(1100, 560), P(1140, 470), P(1172, 432), stroke: 2.6pt + blue)
  draw.line(P(1172, 432), P(1470, 432), stroke: 2.6pt + blue)
  // 母鼠：缓慢上升至较高平台
  draw.line(P(1052, 630), P(1200, 582), P(1330, 515), P(1440, 472), P(1470, 472), stroke: 2.6pt + red)

  // 性别标注
  draw.content(P(178, 414), text(size: 7.2pt, fill: blue, "♂ 雄性"), anchor: "west")
  draw.content(P(178, 454), text(size: 7.2pt, fill: red, "♀ 雌性"), anchor: "west")

  // ----- 关键事件框 -----
  // PGC 特化（绿）
  ebox(558, 374, 680, 412, "PGC 特化", bg: rgb("#1a7a3a"), tsize: 7.2pt)
  // 全基因组 DNA 去甲基化、X 染色体再激活、印记擦除（红）
  ebox(690, 370, 944, 396, "全基因组 DNA 去甲基化", bg: rgb("#d92b22"), tsize: 5.9pt)
  ebox(690, 400, 944, 424, "X 染色体再激活", bg: rgb("#d92b22"), tsize: 6.0pt)
  ebox(838, 428, 940, 450, "印记擦除", bg: rgb("#d92b22"), tsize: 5.9pt)
  // 体细胞程序抑制、多能性重建（橄榄绿）
  ebox(552, 470, 758, 506, "体细胞程序抑制", bg: rgb("#6b8e23"), tsize: 6.5pt)
  ebox(552, 512, 758, 548, "多能性潜能重建", bg: rgb("#6b8e23"), tsize: 6.5pt)
  // 组蛋白修饰动态变化（红）
  ebox(640, 582, 972, 608, "组蛋白修饰的动态变化", bg: rgb("#d92b22"), tsize: 6.7pt)
  // G2 期阻滞（黄）、活跃增殖（粉）
  ebox(640, 690, 780, 718, "G2 期阻滞", bg: rgb("#f5c518"), tcol: ink, tsize: 6.8pt)
  ebox(792, 690, 952, 718, "活跃增殖", bg: rgb("#f2b6b6"), tcol: ink, tsize: 7.0pt)
  // 性别决定（紫）
  ebox(848, 490, 974, 516, "性别决定", bg: rgb("#b9a6d9"), tcol: ink, tsize: 6.8pt)
  // 父源印记建立（深蓝）
  draw.rect(P(976, 464), P(1108, 524), fill: rgb("#2a4a9a"), stroke: none, radius: 0.03)
  draw.content(P(1042, 482), text(size: 7.4pt, fill: white, "父源印记"), anchor: "center")
  draw.content(P(1042, 506), text(size: 7.4pt, fill: white, "建立"), anchor: "center")
  // 母源印记建立（浅粉）
  ebox(1115, 550, 1372, 578, "母源印记建立", bg: rgb("#f2b6b6"), tcol: ink, tsize: 7.2pt)

  // ----- 雄性生殖细胞事件框（蓝框白底蓝字） -----
  let bc = rgb("#3a7abf")
  ebox(900, 330, 1066, 354, "减数分裂阻滞", bg: white, tcol: bc, edge: bc, tsize: 5.5pt)
  ebox(1074, 330, 1184, 354, "活跃增殖", bg: white, tcol: bc, edge: bc, tsize: 5.5pt)
  ebox(1192, 330, 1302, 354, "减数分裂", bg: white, tcol: bc, edge: bc, tsize: 5.5pt)
  ebox(1310, 330, 1422, 354, "精子形成", bg: white, tcol: bc, edge: bc, tsize: 5.5pt)
  ebox(1080, 360, 1295, 384, "减数分裂同源重组", bg: white, tcol: bc, edge: bc, tsize: 5.5pt)
  ebox(1303, 360, 1514, 384, "精蛋白替换组蛋白", bg: white, tcol: bc, edge: bc, tsize: 5.5pt)
  ebox(1080, 390, 1360, 414, "组蛋白变体替换组蛋白", bg: white, tcol: bc, edge: bc, tsize: 5.5pt)

  // ----- 雌性生殖细胞事件框（粉框白底粉字） -----
  let pc = rgb("#d97a8a")
  ebox(1000, 640, 1155, 666, "减数分裂阻滞", bg: white, tcol: pc, edge: pc, tsize: 5.5pt)
  ebox(1163, 640, 1377, 666, "减数分裂同源重组", bg: white, tcol: pc, edge: pc, tsize: 5.5pt)
  ebox(1385, 640, 1493, 666, "卵泡发生", bg: white, tcol: pc, edge: pc, tsize: 5.5pt)
  ebox(1000, 674, 1155, 700, "减数分裂启动", bg: white, tcol: pc, edge: pc, tsize: 5.5pt)
  ebox(1163, 674, 1375, 700, "获得减数分裂能力", bg: white, tcol: pc, edge: pc, tsize: 5.5pt)
  ebox(1000, 708, 1235, 734, "第一次减数分裂完成", bg: white, tcol: pc, edge: pc, tsize: 5.5pt)
  ebox(1243, 708, 1478, 734, "第二次减数分裂完成", bg: white, tcol: pc, edge: pc, tsize: 5.5pt)
  ebox(1000, 744, 1090, 776, "♀ 雌性", bg: white, tcol: rgb("#c04a3a"), edge: rgb("#c04a3a"), tsize: 7.2pt)
})
