// =====================================================================
// 图 16.5 —— 按发育阶段与组织划分的食性比例（Diet proportion）箱线图
// 原图：figures/fig16_5.png（1250 × 943 px）
//   · 横轴：5 个发育阶段（Adult female、Adult male、Larvae、Subadult female、
//     Subadult male），每个阶段 5 个组织来源箱线并排：
//     Algae（红）、Blood（黄）、Fins（青绿）、Muscle（浅青白）、Skin（深蓝）。
//   · 纵轴：Diet proportion，刻度 0.0、0.2、0.4。
//   · 每个箱体给出四分位范围与中位线，须线给出上下界；数据按原图逐箱量取。
//   · 右侧为 Tissue 图例（5 个组织色块与名称）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 943
#let u = 12.0 / W
#let S(x) = x * u * 1cm
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(26), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(26), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 组织定义：名称、填充色
#let tissues = (
  ("藻类",  rgb("#eb6d6c")),
  ("血液",  rgb("#f9d58a")),
  ("鳍",   rgb("#59c9c2")),
  ("肌肉", rgb("#cfe6e6")),
  ("皮肤",   rgb("#42618c")),
)
// 每个箱体：(x0, x1, box_top, median, box_bottom, whisker_top, whisker_bottom)
// 数据按原图逐箱量取（像素坐标）
#let boxes = (
  // Algae
  (146, 170, 738, 788, 811, 686, 821), (332, 356, 744, 790, 811, 699, 821),
  (519, 543, 731, 788, 811, 676, 821), (704, 728, 739, 788, 811, 690, 821),
  (891, 915, 742, 788, 811, 696, 821),
  // Blood
  (174, 198, 354, 497, 626, 246, 712), (360, 384, 358, 501, 633, 246, 716),
  (546, 570, 288, 460, 606, 136, 702), (733, 757, 321, 469, 608, 203, 701),
  (920, 944, 332, 477, 612, 221, 703),
  // Fins
  (202, 225, 354, 497, 626, 246, 712), (388, 411, 158, 311, 445, 33, 545),
  (574, 598, 226, 359, 500, 120, 608), (760, 784, 216, 343, 468, 119, 562),
  (947, 971, 203, 331, 455, 102, 553),
  // Muscle
  (229, 252, 436, 568, 691, 316, 764), (418, 442, 452, 581, 695, 338, 767),
  (602, 626, 437, 574, 695, 315, 764), (788, 812, 450, 575, 689, 346, 765),
  (976, 999, 456, 579, 695, 355, 765),
  // Skin
  (256, 281, 331, 479, 613, 219, 700), (445, 470, 333, 483, 621, 213, 706),
  (629, 653, 340, 485, 623, 224, 711), (815, 840, 344, 483, 614, 243, 697),
  (1002, 1027, 344, 485, 614, 234, 703),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 绘制箱线 =====================
  for i in range(0, boxes.len()) {
    let b = boxes.at(i)
    let col = tissues.at(calc.quo(i, 5)).at(1)
    let x0 = b.at(0); let x1 = b.at(1); let bt = b.at(2); let med = b.at(3)
    let bb = b.at(4); let wt = b.at(5); let wb = b.at(6)
    let cx = (x0 + x1) / 2
    // 须线
    draw.line(P(cx, bt), P(cx, wt), stroke: (paint: black, thickness: S(2.2)))
    draw.line(P(cx, bb), P(cx, wb), stroke: (paint: black, thickness: S(2.2)))
    draw.line(P(cx - 7, wt), P(cx + 7, wt), stroke: (paint: black, thickness: S(2.6)))
    draw.line(P(cx - 7, wb), P(cx + 7, wb), stroke: (paint: black, thickness: S(2.6)))
    // 箱体
    draw.rect(P(x0, bt), P(x1, bb), fill: col, stroke: (paint: black, thickness: S(2.4)))
    // 中位线
    draw.line(P(x0, med), P(x1, med), stroke: (paint: black, thickness: S(4.5)))
  }

  // ===================== 坐标框与刻度 =====================
  draw.rect(P(102, 4), P(1070, 857), fill: none, stroke: (paint: black, thickness: S(4)))
  // 纵轴刻度与标签（0.0 → y=822，0.2 → 530，0.4 → 236）
  for (val, y) in (("0.0", 822), ("0.2", 530), ("0.4", 236)) {
    draw.line(P(102, y), P(88, y), stroke: (paint: black, thickness: S(4)))
    T(84, y, val, size: S(22), anchor: "east", weight: "bold")
  }
  T(32, 454, [食物比例], size: S(34), ang: -90deg, weight: "bold")

  // 横轴刻度与发育阶段标签
  let groups = (
    (214, "成年雌性"), (400, "成年雄性"), (587, "幼虫"),
    (773, "亚成体雌性"), (959, "亚成体雄性"),
  )
  for g in groups {
    draw.line(P(g.at(0), 857), P(g.at(0), 872), stroke: (paint: black, thickness: S(4)))
    T(g.at(0), 890, g.at(1), size: S(22), weight: "bold")
  }
  T(556, 914, [发育阶段], size: S(30), weight: "bold")

  // ===================== 右侧 Tissue 图例 =====================
  T(1128, 232, [组织], size: S(32), weight: "bold")
  let leg_y = (328, 385, 443, 500, 556)
  for i in range(0, 5) {
    let y = leg_y.at(i)
    draw.rect(P(1110, y - 18), P(1153, y + 18), fill: tissues.at(i).at(1), stroke: (paint: black, thickness: S(2.4)))
    draw.line(P(1110, y), P(1153, y), stroke: (paint: black, thickness: S(3.6)))
    T(1162, y, tissues.at(i).at(0), size: S(25), anchor: "west", weight: "bold")
  }
})
