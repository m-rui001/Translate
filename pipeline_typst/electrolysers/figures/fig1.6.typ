// 图 1.6：Butler–Volmer 电流密度 j⊥ 与活化过电位 η 的关系
// 左：线性坐标（蓝色实线为 BV 曲线，蓝色虚线为各渐近/单指数项）；
// 右：半对数图（η 对 ln j⊥），虚线为 Tafel 线性段，并标出斜率 b_a、b_c 与 ln j*。原图 1679 × 676 px
#set page(width: 16cm, height: 16 * 676 / 1679 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1679
#let H = 676
#let CW = 16
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")

// 实心箭头线段
#let _arrow(a, b, thickness: 2.6pt, scale: 0.95) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

// 将像素点列转换为 CeTZ 坐标
#let pts(list) = list.map(((x, y)) => P(x, y))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图：线性坐标 j⊥–η =================
  _arrow(P(46, 356), P(800, 356), thickness: 2.6pt)          // 横轴 η
  _arrow(P(420, 642), P(420, 70), thickness: 2.6pt)          // 纵轴 j⊥

  // BV 曲线（粗蓝实线）
  let bv = ((35, 610), (55, 575), (75, 543), (95, 516), (115, 493),
    (135, 474), (155, 457), (175, 442), (195, 431), (215, 421),
    (235, 413), (255, 406), (275, 399), (295, 392), (315, 384),
    (335, 380), (355, 373), (375, 368), (395, 363), (420, 356),
    (445, 347), (465, 341), (485, 333), (505, 328), (525, 322),
    (545, 316), (565, 308), (585, 301), (605, 294), (625, 286),
    (645, 278), (665, 268), (685, 257), (705, 243), (725, 227),
    (745, 205), (765, 177), (785, 140), (796, 119), (804, 103))
  draw.line(..pts(bv), stroke: 3.0pt + c-blue)

  // 浅蓝虚线：左上近水平渐近线、左下过原点直线、右侧阴极项、右侧阳极 Tafel 线
  draw.line(..pts(((47, 351), (200, 344.5), (350, 341), (450, 336), (485, 331))),
    stroke: (paint: c-blue, thickness: 1.6pt, dash: (5.5pt, 5pt)))
  draw.line(..pts(((42, 453), (420, 356))),
    stroke: (paint: c-blue, thickness: 1.6pt, dash: (5.5pt, 5pt)))
  draw.line(..pts(((405, 374), (520, 373), (650, 370), (772, 363))),
    stroke: (paint: c-blue, thickness: 1.6pt, dash: (5.5pt, 5pt)))
  draw.line(..pts(((420, 356), (500, 335), (616, 302), (700, 281), (815, 251))),
    stroke: (paint: c-blue, thickness: 1.6pt, dash: (5.5pt, 5pt)))

  // 左图轴标
  draw.content(P(288, 89), text(size: 13pt)[$j_perp$], anchor: "center")
  draw.content(P(720, 424), text(size: 13pt)[$eta$], anchor: "center")

  // ================= 右图：半对数坐标 η–ln j⊥ =================
  _arrow(P(962, 356), P(1620, 356), thickness: 2.6pt)        // 横轴 ln j⊥
  _arrow(P(1291, 651), P(1291, 63), thickness: 2.6pt)        // 纵轴 η

  // S 形 BV 曲线（粗蓝实线）
  let bvlog = ((985, 650), (996, 628), (1011, 600), (1026, 575),
    (1041, 552), (1056, 531), (1071, 513), (1086, 495),
    (1101, 480), (1116, 466), (1131, 453), (1146, 441),
    (1161, 431), (1176, 422), (1191, 414), (1206, 405),
    (1221, 397), (1236, 388), (1251, 379), (1266, 370),
    (1281, 363), (1291, 356), (1309, 343), (1324, 333),
    (1339, 323), (1354, 313), (1369, 303), (1384, 293),
    (1399, 282), (1414, 270), (1429, 258), (1444, 244),
    (1459, 230), (1474, 214), (1489, 197), (1504, 178),
    (1519, 158), (1534, 137), (1549, 114), (1564, 88),
    (1579, 60), (1595, 41))
  draw.line(..pts(bvlog), stroke: 3.0pt + c-blue)

  // Tafel 线性段的蓝色虚线
  draw.line(..pts(((1062, 512), (1152, 356))),
    stroke: (paint: c-blue, thickness: 2.0pt, dash: (8pt, 7pt)))
  draw.line(..pts(((1414, 356), (1500, 208))),
    stroke: (paint: c-blue, thickness: 2.0pt, dash: (8pt, 7pt)))

  // 斜率角的水平参考线与四分之一圆弧
  draw.line(P(1039, 547), P(1145, 547), stroke: 2.2pt + c-blue)
  draw.arc(P(1072, 517), start: 90deg, stop: 0deg,
    radius: (26 * u, 30 * u), stroke: 2.2pt + c-blue)
  draw.line(P(1519, 150), P(1619, 150), stroke: 2.2pt + c-blue)
  draw.arc(P(1558, 120), start: 90deg, stop: 0deg,
    radius: (15 * u, 28 * u), stroke: 2.2pt + c-blue)

  // 右图文字
  draw.content(P(1154, 65), text(size: 13pt)[$eta$], anchor: "center")
  draw.content(P(1442, 68), text(size: 13pt)[$frac(d eta, d ln j_perp) = b_"a"$], anchor: "center")
  draw.content(P(1138, 301), text(size: 13pt)[$-ln j_(*)$], anchor: "center")
  draw.content(P(1390, 430), text(size: 13pt)[$ln j_(*)$], anchor: "center")
  draw.content(P(1591, 407), text(size: 13pt)[$ln j_perp$], anchor: "center")
  draw.content(P(1138, 604), text(size: 13pt)[$frac(d eta, d ln -j_perp) = b_"c"$], anchor: "center")
})
