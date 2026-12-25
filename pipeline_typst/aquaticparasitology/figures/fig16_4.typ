// =====================================================================
// 图 16.4 —— 鱼类寄生虫与宿主 Δ¹⁵N 的 jitter 散点图（16 类宿主/寄生虫）
// 原图：figures/fig16_4.png（1250 × 1770 px）
//   · 纵轴：Δ¹⁵N（‰），范围 −8 至 10，每 1 单位为短刻度，每 2 单位标数字；
//     红横线为 Δ¹⁵N = 0 参考线（位于 y = 776 px）。
//   · 横轴：16 个寄生生物类别（Acathocephala、Cestoda、Trematoda larv.、
//     Trematoda adult、Nematoda larv.、Copepoda、Isopoda、Amphipoda、
//     Cirripedia、Bivalvia、Gastropoda、Monogenea、Insecta、
//     Nematoda adult、Arachnida、Pisces），标签竖排，每类在标签下方
//     附一个与数据点同色的菱形图例。
//   · 每类数据点以彩色菱形绘出，横向做小幅 jitter；点位置按原图逐点量取
//     （y = 775 − 76.25 × Δ¹⁵N）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1770
#let u = 12.0 / W
#let S(x) = x * u * 1cm
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(30), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(30), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 菱形数据点（半对角线 11 px）
#let diamond(x, y, col, r: 11) = draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
  close: true, fill: col, stroke: none)

// 类别定义：名称、列中心 x、颜色、图例菱形 y（按原图量取）
#let cats = (
  ("Acanthocephala", 171, rgb("#141414"), 1754),
  ("Cestoda",        229, rgb("#4ab868"), 1635),
  ("Trematoda 幼虫", 293, rgb("#cd9914"), 1744),
  ("Trematoda 成虫", 356, rgb("#7e4b48"), 1757),
  ("Nematoda 幼虫", 416, rgb("#e95e0d"), 1737),
  ("Copepoda",       477, rgb("#79c10b"), 1664),
  ("Isopoda",        540, rgb("#e44339"), 1629),
  ("Amphipoda",      601, rgb("#484ea7"), 1684),
  ("Cirripedia",     663, rgb("#831d17"), 1644),
  ("Bivalvia",       724, rgb("#0e8634"), 1627),
  ("Gastropoda",     785, rgb("#8c8c8c"), 1651),
  ("Monogenea",      848, rgb("#64a3cf"), 1685),
  ("Insecta",        910, rgb("#d92e1d"), 1619),
  ("Nematoda 成虫", 971, rgb("#49b764"), 1751),
  ("Arachnida",      1032, rgb("#3c3387"), 1664),
  ("Pisces",         1095, rgb("#84832a"), 1603),
)
// 数据点：每行 (类别索引, x, y)；y 为原图像素坐标，逐点量取
#let pts = (
  // 0 Acanthocephala
  (0, 171, 888), (0, 171, 952), (0, 171, 1211),
  // 1 Cestoda
  (1, 229, 759), (1, 232, 802), (1, 229, 838), (1, 229, 881), (1, 229, 897),
  (1, 229, 929), (1, 229, 945), (1, 229, 962), (1, 228, 982), (1, 230, 999),
  (1, 229, 1016), (1, 229, 1031), (1, 228, 1075), (1, 230, 1089), (1, 230, 1114),
  // 2 Trematoda larv.
  (2, 293, 686), (2, 292, 739), (2, 295, 823), (2, 293, 846), (2, 292, 876),
  (2, 292, 899), (2, 293, 932), (2, 294, 942), (2, 292, 1028),
  // 3 Trematoda adult
  (3, 356, 947),
  // 4 Nematoda larv.
  (4, 416, 640), (4, 416, 711), (4, 416, 861), (4, 416, 880), (4, 416, 893),
  (4, 416, 903), (4, 416, 914), (4, 416, 934), (4, 415, 962), (4, 414, 1026),
  (4, 415, 1041), (4, 415, 1068), (4, 415, 1100), (4, 416, 1130), (4, 416, 1176),
  (4, 416, 1228), (4, 416, 1260), (4, 416, 1289),
  // 5 Copepoda
  (5, 476, 290), (5, 478, 496), (5, 475, 562), (5, 477, 602), (5, 478, 618),
  (5, 475, 654), (5, 476, 694), (5, 478, 732), (5, 479, 795), (5, 477, 839),
  (5, 474, 875), (5, 478, 976), (5, 476, 1099),
  // 6 Isopoda
  (6, 541, 710), (6, 540, 722), (6, 540, 792), (6, 540, 806), (6, 539, 828),
  (6, 539, 842), (6, 539, 855),
  // 7 Amphipoda
  (7, 600, 620), (7, 600, 656), (7, 602, 716), (7, 600, 853), (7, 601, 959),
  // 8 Cirripedia
  (8, 664, 792), (8, 665, 846),
  // 9 Bivalvia
  (9, 724, 477), (9, 724, 643), (9, 727, 707), (9, 724, 880), (9, 724, 922), (9, 723, 1243),
  // 10 Gastropoda
  (10, 785, 790),
  // 11 Monogenea
  (11, 848, 602), (11, 848, 621),
  // 12 Insecta
  (12, 910, 420), (12, 910, 473), (12, 909, 502), (12, 909, 530), (12, 910, 553),
  (12, 911, 569), (12, 910, 598), (12, 910, 610), (12, 910, 633), (12, 912, 706),
  // 13 Nematoda adult
  (13, 970, 199), (13, 971, 481),
  // 14 Arachnida
  (14, 1033, 267), (14, 1034, 344), (14, 1034, 374), (14, 1036, 405), (14, 1032, 434),
  (14, 1033, 543), (14, 1032, 701), (14, 1028, 862),
  // 15 Pisces
  (15, 1094, 229), (15, 1095, 374),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 坐标轴 =====================
  // 纵轴（x = 124，y 从 12 到 1464）
  draw.line(P(124, 12), P(124, 1464), stroke: (paint: black, thickness: S(5)))
  for k in range(-8, 11) {
    let y = 775 - k * 76.25
    draw.line(P(106, y), P(124, y), stroke: (paint: black, thickness: S(4)))
    if calc.rem(k, 2) == 0 {
      T(96, y, str(k), size: S(32), anchor: "east", weight: "bold")
    }
  }
  // 横轴（y = 1464，x 从 124 到 1158）与类别分界刻度
  draw.line(P(124, 1464), P(1158, 1464), stroke: (paint: black, thickness: S(5)))
  for k in range(0, 17) {
    let x = 140 + k * 62
    draw.line(P(x, 1464), P(x, 1482), stroke: (paint: black, thickness: S(4)))
  }

  // Δ¹⁵N = 0 红色参考线及右端“Host”标签
  draw.line(P(127, 776), P(1116, 776), stroke: (paint: rgb("#e02020"), thickness: S(7)))
  T(1148, 774, [宿主], size: S(44), anchor: "west", weight: "bold")

  // ===================== 数据点 =====================
  for p in pts {
    let c = cats.at(p.at(0))
    diamond(p.at(1), p.at(2), c.at(2))
  }

  // ===================== 竖排类别标签与图例菱形 =====================
  for c in cats {
    let cx = c.at(1)
    draw.content(P(cx, 1484), text(size: S(27), weight: "bold", rotate(-90deg, reflow: true, c.at(0))), anchor: "north")
    diamond(cx, c.at(3), c.at(2), r: 12)
  }
})
