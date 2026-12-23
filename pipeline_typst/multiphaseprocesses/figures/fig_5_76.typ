// =====================================================================
// 图 5.76 —— RTO 实验输入（温度/CO 摩尔分数）与十三醛收率双图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_76.png（943×988 px）
//
// 画面构成（自上而下）：
//   1. 上图：双纵轴阶梯图——左轴温度 Temperature [°C]（80–110，青蓝实线），
//      右轴 CO 摩尔分数（0.2–0.8，红色虚线）；15–50 h 区间标注 Iterative Optimization，
//      底部 ①–⑥ 标出六个优化阶段，x=15 h 处有黑色竖虚线；
//   2. 中间原图图注：“Figure 5.75: Experimental result: … RTO scheme [68].”；
//   3. 下图：十三醛收率 Yield of Tridecanal [%]（72–78）随 Time [h] 变化：
//      黑色折线 + 白芯方形数据点；两条红色水平虚线（76.45 与 73.2）；
//      15 h 竖虚线、Iterative Optimization 双箭头；Process optimum 与
//      Model optimum 两处文字及向下箭头。
//
// 绘制约定：全部 CeTZ 手工绘制；坐标沿用原图像素（左上原点），P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 画布：按原图比例 943 : 988，宽 18 cm ----------
#let u = 18 / 943
#set page(width: 18cm, height: 439 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, if y < 549 { -(10000 + 549 - y) * u } else { -(y - 549) * u })

// ---------- 调色板（取自原图） ----------
#let c-black  = rgb("#000000") // 图注文字
#let c-ink    = rgb("#221F20") // 坐标框、刻度、普通文字
#let c-grid   = rgb("#BBBDC0") // 灰色网格
#let c-cyan   = rgb("#0EAEE5") // 温度曲线 / 左轴文字
#let c-red    = rgb("#ED1C24") // CO 摩尔分数曲线 / 右轴文字 / 红色参考线
#let c-white  = rgb("#FFFFFF")

// ---------- 线型 ----------
#let frame-stroke = stroke(paint: c-ink, thickness: 1.0pt)
#let grid-stroke  = stroke(paint: c-grid, thickness: 0.85pt)
#let tick-stroke  = stroke(paint: c-ink, thickness: 1.0pt)
#let cyan-line    = stroke(paint: c-cyan, thickness: 2.1pt, join: "round")
#let red-dash = stroke(
  paint: c-red,
  thickness: 1.9pt,
  cap: "butt",
  dash: (array: (7.5pt, 3.5pt)),
)
#let black-dashdot = stroke(
  paint: c-ink,
  thickness: 1.1pt,
  cap: "butt",
  dash: (array: (7.6pt, 3.8pt)),
)
#let arrow-stroke = stroke(paint: c-ink, thickness: 1.1pt, cap: "round")

// 箭头助手：在 (x, y) 沿水平或竖直方向画开口箭头
#let harrow(tip-x, tip-y, dir, len, spread) = {
  // dir = -1 表示箭头指向左，+1 指向右
  draw.line(P(tip-x, tip-y), P(tip-x - dir * len, tip-y - spread), stroke: arrow-stroke)
  draw.line(P(tip-x, tip-y), P(tip-x - dir * len, tip-y + spread), stroke: arrow-stroke)
}
#let varrow(tip-x, tip-y, dir, len, spread) = {
  // dir = -1 表示箭头指向上，+1 指向下
  draw.line(P(tip-x, tip-y), P(tip-x - spread, tip-y - dir * len), stroke: arrow-stroke)
  draw.line(P(tip-x, tip-y), P(tip-x + spread, tip-y - dir * len), stroke: arrow-stroke)
}

// 带圈数字（①–⑥）：黑色圆环 + 居中数字
#let circled-number(cx, cy, n) = {
  draw.circle(P(cx, cy), radius: 13 * u, fill: c-white, stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.content(P(cx, cy), anchor: "center", text(size: 11pt, fill: c-ink, str(n)))
}

// =====================================================================
// 上图数据（原图像素坐标，均从图中实测）
// =====================================================================
// 温度阶梯：每段 (x0, x1, y) —— y 对应左轴温度
#let temp-segments = (
  (90, 257.5, 179.5),   // 95 °C
  (257.5, 409.5, 128.5), // 100 °C
  (409.5, 530.5, 179.5), // 95 °C
  (530.5, 652.5, 107.5), // 102 °C
  (652.5, 713.5, 159.5), // 97 °C
  (713.5, 849, 76.5),   // 105 °C
)
// CO 摩尔分数阶梯（红色虚线）
#let co-segments = (
  (90, 409.5, 191.5),
  (409.5, 530.5, 239.5),
  (530.5, 652.5, 282),
  (652.5, 713.5, 272.5),
  (713.5, 789.5, 196.5),
  (789.5, 849, 151.5),
)

// 下图收率折线（原图逐列提取；每 8 px 一个数据点，同时作为方形标记位置）
#let yield-pts = (
  (95, 844), (103, 846), (111, 845), (119, 846), (127, 846), (135, 845),
  (143, 844), (151, 845), (159, 847), (167, 846), (175, 845), (183, 836),
  (191, 834), (199, 833), (207, 832), (215, 834), (223, 835), (231, 835),
  (239, 836), (247, 836), (255, 835), (263, 836), (271, 837), (279, 846),
  (287, 852), (295, 829), (303, 811), (311, 790), (319, 772), (327, 758),
  (335, 746), (343, 747), (351, 746), (359, 743), (367, 742), (375, 736),
  (383, 732), (391, 732), (399, 732), (407, 731), (415, 730), (423, 731),
  (431, 729), (439, 730), (447, 729), (455, 731), (463, 732), (471, 732),
  (479, 733), (487, 735), (495, 739), (503, 739), (511, 738), (519, 739),
  (527, 739), (535, 739), (543, 739), (551, 740), (559, 743), (567, 746),
  (575, 746), (583, 748), (591, 751), (599, 752), (607, 750), (615, 748),
  (623, 753), (631, 758), (639, 758), (647, 748), (655, 752), (663, 778),
  (671, 784), (679, 779), (687, 790), (695, 806), (703, 811), (711, 792),
  (719, 770), (727, 764), (735, 763), (743, 760), (751, 756), (759, 750),
  (767, 736), (775, 712), (783, 668), (791, 662), (799, 668), (807, 674),
  (815, 680), (823, 686), (831, 692), (839, 695), (847, 696), (855, 680),
  (863, 652), (871, 647), (879, 649), (887, 650), (895, 650), (903, 648),
  (911, 652), (917, 660),
)

// =====================================================================
#canvas({
  // 白色底矩形，固定画布边界
  draw.rect((0pt, 0pt), (18cm, -988 * u * 1cm), fill: c-white, stroke: none)

  // ===================================================================
  // 一、上图：温度 / CO 摩尔分数阶梯图（x 90–849, y 25–334）
  // ===================================================================
  // 1) 灰色网格（x 刻度 5…50 每小时对应 15.18 px；y 每 5 °C）
  for i in range(6) {
    let y = 76.5 + i * 51.5
    draw.line(P(90, y), P(849, y), stroke: grid-stroke)
  }
  for x in (105, 181, 257.5, 333, 409, 485, 561, 637, 713, 789) {
    draw.line(P(x, 25), P(x, 334), stroke: grid-stroke)
  }

  // 2) 黑色外框（右边界为红色右轴）
  draw.rect(P(90, 25), P(849, 334), fill: none, stroke: frame-stroke)

  // 3) x=15 h 处的黑色竖虚线
  draw.line(P(257.5, 25), P(257.5, 334), stroke: black-dashdot)

  // 4) 阶梯曲线：温度（青蓝实线）
  for (a, b, y) in temp-segments {
    draw.line(P(a, y), P(b, y), stroke: cyan-line)
  }
  for (x, y0, y1) in ((257.5, 179.5, 128.5), (409.5, 128.5, 179.5), (530.5, 179.5, 107.5), (652.5, 107.5, 159.5), (713.5, 159.5, 76.5)) {
    draw.line(P(x, y0), P(x, y1), stroke: cyan-line)
  }
  // 5) 阶梯曲线：CO 摩尔分数（红色虚线）
  for (a, b, y) in co-segments {
    draw.line(P(a, y), P(b, y), stroke: red-dash)
  }
  for (x, y0, y1) in ((409.5, 191.5, 239.5), (530.5, 239.5, 282), (652.5, 282, 272.5), (713.5, 272.5, 196.5), (789.5, 196.5, 151.5)) {
    draw.line(P(x, y0), P(x, y1), stroke: red-dash)
  }

  // 6) 刻度短线（四边向内；左轴青色、右轴红色、上下黑色）
  for x in (105, 181, 257.5, 333, 409, 485, 561, 637, 713, 789) {
    draw.line(P(x, 334), P(x, 329), stroke: tick-stroke)
    draw.line(P(x, 25), P(x, 30), stroke: tick-stroke)
  }
  for y in (76.5, 128.5, 179.5, 231, 282.5, 334) {
    draw.line(P(90, y), P(95, y), stroke: stroke(paint: c-cyan, thickness: 1.0pt))
    draw.line(P(849, y), P(844, y), stroke: stroke(paint: c-red, thickness: 1.0pt))
  }

  // 7) Iterative Optimization 双箭头（y=68）
  draw.line(P(257.5, 68), P(849, 68), stroke: arrow-stroke)
  harrow(257.5, 68, -1, 10, 8)
  harrow(849, 68, 1, 10, 8)

  // 8) 六个带圈阶段编号（y=307）
  for (i, x) in ((1, 334), (2, 466), (3, 594), (4, 677), (5, 759), (6, 837)) {
    circled-number(x, 307, i)
  }

  // 9) 上图文字标注
  // 标题
  draw.content(P(550, 52), anchor: "center", text(size: 11.5pt, fill: c-ink, "Iterative Optimization"))
  // 左轴刻度（青蓝）
  for (s, y) in (("110", 25), ("105", 76.5), ("100", 128.5), ("95", 179.5), ("90", 231), ("85", 282.5), ("80", 334)) {
    draw.content(P(82, y), anchor: "east", text(size: 11pt, fill: c-cyan, s))
  }
  // 右轴刻度（红色）
  for (s, y) in (("0.8", 77), ("0.7", 120), ("0.6", 163), ("0.5", 206), ("0.4", 249), ("0.3", 292), ("0.2", 335)) {
    draw.content(P(858, y), anchor: "west", text(size: 11pt, fill: c-red, s))
  }
  // x 轴刻度
  for (s, x) in (("5", 105), ("10", 181), ("15", 257.5), ("20", 333), ("25", 409), ("30", 485), ("35", 561), ("40", 637), ("45", 713), ("50", 789)) {
    draw.content(P(x, 347), anchor: "center", text(size: 11pt, fill: c-ink, s))
  }
  // 轴标题
  draw.content(P(25, 180), anchor: "center", text(size: 11.5pt, fill: c-cyan, "Temperature [°C]"), angle: -90deg)
  draw.content(P(917, 186.5), anchor: "center", text(size: 11.5pt, fill: c-red, "molar fraction of carbon monoxide"), angle: -90deg)
  draw.content(P(469.5, 382), anchor: "center", text(size: 11.5pt, fill: c-ink, "Time [h]"))

  // ===================================================================
  // 二、原图图注（位于两图之间）
  // ===================================================================
  draw.content(
    P(14, 451), anchor: "west",
    text(size: 11pt, weight: "bold", fill: c-black, "Figure 5.75: Experimental result: Inputs for the hydroformylation process computed by the"),
  )
  draw.content(
    P(14, 478), anchor: "west",
    text(size: 11pt, weight: "bold", fill: c-black, "RTO scheme [68]."),
  )

  // ===================================================================
  // 三、下图：三癸醛收率曲线（x 82–917.5, y 572–911.5）
  // ===================================================================
  // 1) 灰色网格（y 每 1 %，x 每 5 h）
  for y in (628, 685, 741, 798, 855) {
    draw.line(P(82, y), P(917.5, y), stroke: grid-stroke)
  }
  for x in (98, 182, 265.5, 349, 433, 516, 600, 683, 767, 851) {
    draw.line(P(x, 572), P(x, 911.5), stroke: grid-stroke)
  }

  // 2) 外框
  draw.rect(P(82, 572), P(917.5, 911.5), fill: none, stroke: frame-stroke)

  // 3) x=15 h 处竖虚线（与上图 x=15 对齐，位于 x≈266）
  draw.line(P(266, 572), P(266, 911.5), stroke: black-dashdot)

  // 4) 两条红色水平虚线（76.46 % 与 73.24 %）
  draw.line(P(82, 659), P(917.5, 659), stroke: red-dash)
  draw.line(P(82, 841), P(917.5, 841), stroke: red-dash)

  // 5) 收率折线 + 方形数据点
  let line-pts = yield-pts.map(((x, y)) => P(x, y))
  draw.line(..line-pts, stroke: stroke(paint: c-ink, thickness: 1.1pt, join: "round"))
  for (x, y) in yield-pts {
    draw.rect(
      P(x - 3.5, y - 3.5), P(x + 3.5, y + 3.5),
      fill: c-white,
      stroke: stroke(paint: c-ink, thickness: 0.9pt),
    )
  }

  // 6) 刻度短线（四边向内）
  for x in (98, 182, 265.5, 349, 433, 516, 600, 683, 767, 851) {
    draw.line(P(x, 911.5), P(x, 906.5), stroke: tick-stroke)
    draw.line(P(x, 572), P(x, 577), stroke: tick-stroke)
  }
  for y in (572, 628, 685, 741, 798, 855, 911.5) {
    draw.line(P(82, y), P(87, y), stroke: tick-stroke)
    draw.line(P(917.5, y), P(912.5, y), stroke: tick-stroke)
  }

  // 7) 下方 Iterative Optimization 双箭头（y=618）
  draw.line(P(266, 618), P(917.5, 618), stroke: arrow-stroke)
  harrow(266, 618, -1, 10, 8)
  harrow(917.5, 618, 1, 10, 8)

  // 8) Process optimum / Model optimum 文字与向下箭头
  draw.content(P(118, 603), anchor: "west", text(size: 11.5pt, fill: c-ink, "Process optimum"))
  draw.line(P(182, 622), P(182, 655), stroke: arrow-stroke)
  varrow(182, 659, 1, 8, 6)

  draw.content(P(100, 775), anchor: "west", text(size: 11.5pt, fill: c-ink, "Model optimum"))
  draw.line(P(182, 794), P(182, 828), stroke: arrow-stroke)
  varrow(182, 832, 1, 8, 6)

  // 9) 下图文字标注
  draw.content(P(600, 604), anchor: "center", text(size: 11.5pt, fill: c-ink, "Iterative Optimization"))
  // y 轴刻度 72–78（右对齐于 x=74）
  for (s, y) in (("78", 572), ("77", 628), ("76", 685), ("75", 741), ("74", 798), ("73", 855), ("72", 911.5)) {
    draw.content(P(74, y), anchor: "east", text(size: 11pt, fill: c-ink, s))
  }
  // x 轴刻度 5–50
  for (s, x) in (("5", 98), ("10", 182), ("15", 265.5), ("20", 349), ("25", 433), ("30", 516), ("35", 600), ("40", 683), ("45", 767), ("50", 851)) {
    draw.content(P(x, 930), anchor: "center", text(size: 11pt, fill: c-ink, s))
  }
  // 轴标题
  draw.content(P(27, 741), anchor: "center", text(size: 11.5pt, fill: c-ink, "Yield of Tridecanal [%]"), angle: -90deg)
  draw.content(P(469, 963), anchor: "center", text(size: 11.5pt, fill: c-ink, "Time [h]"))
})
