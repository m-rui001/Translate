// 图 7.1  合并来自两个对照值不同的独立实验的数据所导致的实验结局误读
// 面板 A：柱状图（两个实验与合并数据）；面板 B：体温-血浆浓度散点与趋势线
// 全部坐标按原图像素量取（1397 × 1000），y 向下换算为 CeTZ 坐标
#set page(width: 15cm, height: 10.74cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1397
#let PXH = 1000
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 配色（自原图取色）
#let c-blue = rgb(68, 108, 180)
#let c-orange = rgb(238, 121, 44)
#let c-gray = rgb(168, 168, 168)
#let c-grid = rgb(238, 238, 238)
#let c-err = rgb(130, 130, 130)
#let c-frame = rgb(232, 232, 232)

// 旋转纵轴标题（在导入 draw 作用域之外生成）
#let ylabel-a = text(size: fs(28), rotate(-90deg, reflow: true)[活动计数])
#let ylabel-b = text(size: fs(28), rotate(-90deg, reflow: true)[体温 (°C)])

#let bar(x0, x1, ytop, color, err-top) = {
  // 柱体
  draw.rect(P(x0, ytop), P(x1, 460), fill: color, stroke: none)
  // 误差线（仅上侧，带水平帽）
  let cx = (x0 + x1) / 2
  draw.line(P(cx, ytop), P(cx, err-top), stroke: (paint: c-err, thickness: 1.4pt))
  draw.line(P(cx - 7, err-top), P(cx + 7, err-top), stroke: (paint: c-err, thickness: 1.4pt))
  // 柱边框
  draw.rect(P(x0, ytop), P(x1, 460), fill: none, stroke: (paint: rgb(110, 110, 110), thickness: 0.5pt))
}

// 面板 B 数据点（自原图逐个量取的中心坐标）
#let pts-exp1 = (
  (166.6, 768.8), (208.7, 723.3), (292.3, 783.7), (292.3, 665.3),
  (348.5, 755.9), (375.8, 677.6), (376.0, 738.0), (488.0, 723.2),
)
#let pts-exp2 = (
  (584.1, 859.5), (638.8, 816.9), (668.0, 855.7), (723.5, 811.1),
  (723.9, 859.5), (723.5, 874.5), (781.1, 791.5), (864.2, 853.6),
)
#let pts-comb-blue = (
  (1013.1, 768.8), (1045.3, 723.3), (1107.9, 783.5), (1107.9, 665.5),
  (1149.5, 755.9), (1170.5, 677.5), (1170.5, 737.8), (1254.0, 723.5),
)
#let pts-comb-red = (
  (1108.7, 859.9), (1149.9, 817.5), (1171.5, 857.1), (1213.1, 811.5),
  (1213.4, 860.2), (1213.1, 875.5), (1254.7, 793.2), (1317.5, 853.9),
)

#context canvas({
  import draw: *
  // 白色满幅底板，固定画布 bbox
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // ============ 面板 A：活性计数柱状图 ============
  // 网格线与纵轴
  for y in (74, 138, 203, 267, 331, 395, 460) {
    line(P(46, y), P(1368, y), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  line(P(46, 74), P(46, 460), stroke: (paint: rgb(60, 60, 60), thickness: 1.1pt))
  content(P(20, 36), text(size: fs(44), weight: "bold", fill: black)[A])
  content(P(310, 50), text(size: fs(29))[实验 1])
  content(P(770, 50), text(size: fs(29))[实验 2])
  content(P(1160, 50), text(size: fs(29))[合并])
  content(P(31, 270), ylabel-a)

  // 柱与误差
  bar(191, 256, 179, c-blue, 141)
  bar(275, 340, 163, c-orange, 129)
  bar(621, 686, 311, c-blue, 279)
  bar(792, 855, 315, c-gray, 283)
  bar(1054, 1119, 247, c-blue, 167)
  bar(1140, 1203, 165, c-orange, 129)
  bar(1222, 1287, 315, c-gray, 283)

  // 横轴分组标签
  for (x, s) in ((224, "溶媒"), (308, "T1"), (654, "溶媒"), (824, "T2"),
                 (1086, "溶媒"), (1172, "T1"), (1255, "T2")) {
    content(P(x, 490), text(size: fs(28))[#s])
  }

  // ============ 面板 B：体温 vs 血浆浓度散点 ============
  // 三个面板的浅灰边框与水平网格线
  for (x0, x1) in ((95, 508), (518, 934), (945, 1368)) {
    rect(P(x0, 617), P(x1, 921), fill: none, stroke: (paint: c-frame, thickness: 1.1pt))
    for y in (647, 678, 708, 738, 768, 798, 828, 860, 890) {
      line(P(x0, y), P(x1, y), stroke: (paint: rgb(243, 243, 243), thickness: 0.6pt))
    }
  }
  content(P(20, 575), text(size: fs(44), weight: "bold")[B])
  content(P(302, 600), text(size: fs(29))[实验 1])
  content(P(770, 600), text(size: fs(29))[实验 2])
  content(P(1160, 600), text(size: fs(29))[合并])
  content(P(31, 752), ylabel-b)
  content(P(700, 987), text(size: fs(28))[血浆浓度])

  // 散点与虚线趋势（面板 B）
  let dots(pts, c) = {
    for p in pts {
      circle(P(p.at(0), p.at(1)), radius: 0.075, fill: c, stroke: none)
    }
  }
  dots(pts-exp1, c-blue)
  dots(pts-exp2, rgb(178, 42, 34))
  dots(pts-comb-blue, c-blue)
  dots(pts-comb-red, rgb(178, 42, 34))

  let trend(a, b, c) = {
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
      stroke: (paint: c, thickness: 1.3pt, dash: "densely-dotted"))
  }
  trend((163, 745), (480, 718), rgb(90, 90, 90))
  trend((585, 866), (865, 850), rgb(90, 90, 90))
  trend((1005, 754), (1292, 721), rgb(60, 100, 170))
  trend((1005, 765), (1322, 834), rgb(165, 45, 38))
})
