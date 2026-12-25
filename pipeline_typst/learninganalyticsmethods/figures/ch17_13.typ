// 原图：figures/ch17_13.png（914×798px）。上半部为 R 控制台代码截图（tsna 包 tSnaStats 调用，
// 含语法高亮：函数/标识符蓝、字符串绿、数字红），下半部为三幅 base R 小图：
// (a) Reciprocity 折线；(b) Dyad.census 三联（Mut / Asym / Null）；(c) 另一条 Mut 曲线。
// 大片空白与原图保持一致（原图为控制台 + 图形输出的合页截图）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 914
#let H = 798
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 798 / 914 * 1cm, margin: 0pt, fill: white)

#let MONO = "Consolas"
#let BLUE = rgb("#3d4ab0")
#let GREEN = rgb("#237a54")
#let REDC = rgb("#b0281c")
#let BLACK = rgb("#1a1a1a")

// 代码行：(基线 y, 片段数组[(x, 文本, 颜色)])
#let code = (
  (60, ((165, "  <- tSnaStats(", BLUE),)),
  (92, ((82, "nd=Dynamic_network,", BLACK),)),
  (124, ((82, "snafun = ", BLACK), (155, "\"grecip\"", GREEN), (218, " ,", BLACK))),
  (156, ((82, "start = ", BLACK), (152, "1", REDC), (163, ",", BLACK))),
  (188, ((82, "end = ", BLACK), (136, "73", REDC), (160, ",", BLACK))),
  (220, ((82, "measure = ", BLACK), (170, "\"edgewise\"", GREEN), (262, ",", BLACK))),
  (252, ((82, "time.interval = ", BLACK), (218, "1", REDC), (228, ",", BLACK))),
  (284, ((82, "aggregate.dur = ", BLACK), (228, "1", REDC), (238, ")", BLACK))),
  (317, ((42, "plot", BLUE), (80, "(Reciprocity)", BLACK))),
  (380, ((42, "Dyad.census", BLACK), (140, " <- tSnaStats(Active_Network,", BLACK))),
  (412, ((290, "snafun = ", BLACK), (362, "\"dyad.census\"", GREEN), (428, ")", BLACK))),
  (444, ((42, "plot", BLUE), (80, "(Dyad.census)", BLACK))),
)

// 折线数据：Reciprocity（t=1..73）
#let rec = (
  (1,0.080),(3,0.075),(5,0.088),(7,0.082),(9,0.092),(11,0.085),(13,0.105),(15,0.112),
  (17,0.118),(19,0.126),(21,0.170),(23,0.175),(25,0.184),(27,0.176),(29,0.182),(31,0.188),
  (33,0.178),(35,0.185),(37,0.190),(39,0.188),(41,0.180),(43,0.186),(45,0.192),(47,0.202),
  (49,0.188),(51,0.180),(53,0.172),(55,0.170),(57,0.160),(59,0.150),(61,0.140),(63,0.132),
  (65,0.128),(67,0.118),(69,0.110),(71,0.108),(73,0.010),
)
// (b) 三联数据（t=1..73，示意形态：Mut 峰 133@47，Asym 峰 131@49，Null 谷 904@50）
#let mutb = (
  (1,5),(5,8),(9,12),(13,16),(17,22),(21,26),(25,31),(29,33),(33,41),(37,40),(41,42),
  (45,47),(49,39),(53,35),(57,31),(61,24),(65,18),(69,12),(73,4),
)
#let asym = (
  (1,20),(5,28),(9,35),(13,42),(17,50),(21,58),(25,65),(29,70),(33,78),(37,84),(41,90),
  (45,96),(49,100),(53,95),(57,88),(61,80),(65,70),(69,58),(73,38),
)
#let nul = (
  (1,890),(5,878),(9,866),(13,855),(17,840),(21,822),(25,805),(29,786),(33,770),(37,752),
  (41,735),(45,720),(49,704),(53,725),(57,748),(61,770),(65,795),(69,820),(73,850),
)
// (c) 曲线
#let mutc = (
  (1,5),(4,8),(7,7),(10,11),(13,9),(16,13),(19,15),(22,27),(25,33),(28,26),(31,42),(34,39),
  (37,40),(40,45),(43,42),(46,48),(48,55),(51,45),(54,38),(57,32),(60,28),(63,20),(66,16),
  (69,12),(72,4),(74,1),
)

#context canvas({
  BG(P, W, H)
  // ---------- 代码区 ----------
  for (y, segs) in code {
    for (x, txt, col) in segs {
      draw.content(P(x, y), text(font: MONO, size: 9.2pt, fill: col)[#txt], anchor: "west", padding: 0pt)
    }
  }
  // ---------- 底部三面板 ----------
  // 坐标映射（各面板独立）
  let tpx(x0, x1, t) = x0 + (t - 0) / 75 * (x1 - x0)
  // (a) Reciprocity
  let ax0 = 78
  let ax1 = 254
  let ay0 = 711
  let ay1 = 606
  draw.rect(P(ax0, ay0), P(ax1, ay1), fill: none, stroke: 0.7pt + rgb("#222222"))
  let pts = rec.map(p => P(tpx(ax0, ax1, p.at(0)), ay0 - p.at(1) / 0.21 * (ay0 - ay1)))
  draw.line(..pts, stroke: 0.7pt + rgb("#111111"))
  // 刻度与轴标 (a)
  for (t, s) in ((0, "0"), (10, "10"), (20, "20"), (30, "30"), (40, "40"), (50, "50"), (60, "60"), (70, "70")) {
    draw.content(P(tpx(ax0, ax1, t), ay0 + 10), text(font: "Arial", size: 4.2pt, fill: BLACK)[#s], padding: 0pt)
  }
  for (v, s) in ((0.0, "0.00"), (0.1, "0.10"), (0.2, "0.20")) {
    draw.content(P(ax0 - 8, ay0 - v / 0.21 * (ay0 - ay1)), text(font: "Arial", size: 4.2pt, fill: BLACK, rotate(-90deg)[#s]), padding: 0pt)
  }
  draw.content(P(16, 660), text(font: "Arial", size: 5pt, fill: BLACK, rotate(-90deg)[Mut]), padding: 0pt)
  draw.content(P(166, 738), text(font: "Arial", size: 5pt, fill: BLACK)[时间], padding: 0pt)
  // (b) Dyad.census 三联图
  let bx0 = 360
  let bx1 = 616
  let by0 = 711
  let by1 = 606
  draw.rect(P(bx0, by0), P(bx1, by1), fill: none, stroke: 0.7pt + rgb("#222222"))
  // 三条分隔线
  for k in (1, 2) {
    let yy = by1 + k * (by0 - by1) / 3
    draw.line(P(bx0, yy), P(bx1, yy), stroke: 0.8pt + rgb("#222222"))
  }
  let h3 = (by0 - by1) / 3
  let drawsub(data, strip, vmax, vmin) = {
    let top = by1 + strip * h3
    let bot = top + h3
    let pts2 = data.map(p => P(tpx(bx0, bx1, p.at(0)), bot - (p.at(1) - vmin) / (vmax - vmin) * h3))
    draw.line(..pts2, stroke: 0.6pt + rgb("#111111"))
  }
  drawsub(mutb, 0, 50, 0)
  drawsub(asym, 1, 110, 0)
  drawsub(nul, 2, 950, 680)
  for (t, s) in ((0, "0"), (20, "20"), (40, "40"), (60, "60")) {
    draw.content(P(tpx(bx0, bx1, t), by0 + 10), text(font: "Arial", size: 4.2pt, fill: BLACK)[#s], padding: 0pt)
  }
  draw.content(P(342, by1 + h3 * 0.5), text(font: "Arial", size: 4.4pt, fill: BLACK, rotate(-90deg)[Mut]), padding: 0pt)
  draw.content(P(342, by1 + h3 * 1.5), text(font: "Arial", size: 4.4pt, fill: BLACK, rotate(-90deg)[Asym]), padding: 0pt)
  draw.content(P(342, by1 + h3 * 2.5), text(font: "Arial", size: 4.4pt, fill: BLACK, rotate(-90deg)[Null]), padding: 0pt)
  draw.content(P(478, 568), text(font: "Arial", size: 5.4pt, weight: "bold", fill: BLACK)[Dyad.census], padding: 0pt)
  draw.content(P(486, 738), text(font: "Arial", size: 5pt, fill: BLACK)[时间], padding: 0pt)
  // (c) 单曲线
  let cx0 = 662
  let cx1 = 908
  let cy0 = 711
  let cy1 = 606
  draw.rect(P(cx0, cy0), P(cx1, cy1), fill: none, stroke: 0.7pt + rgb("#222222"))
  let pts3 = mutc.map(p => P(tpx(cx0, cx1, p.at(0)), cy0 - p.at(1) / 60 * (cy0 - cy1)))
  draw.line(..pts3, stroke: 0.7pt + rgb("#111111"))
  for (t, s) in ((0, "0"), (10, "10"), (20, "20"), (30, "30"), (40, "40"), (50, "50"), (60, "60"), (70, "70")) {
    draw.content(P(tpx(cx0, cx1, t), cy0 + 10), text(font: "Arial", size: 4.2pt, fill: BLACK)[#s], padding: 0pt)
  }
  for (v, s) in ((0, "0"), (10, "10"), (30, "30"), (50, "50")) {
    draw.content(P(cx0 - 8, cy0 - v / 60 * (cy0 - cy1)), text(font: "Arial", size: 4.2pt, fill: BLACK, rotate(-90deg)[#s]), padding: 0pt)
  }
  draw.content(P(642, 660), text(font: "Arial", size: 5pt, fill: BLACK, rotate(-90deg)[Mut]), padding: 0pt)
  draw.content(P(784, 738), text(font: "Arial", size: 5pt, fill: BLACK)[时间], padding: 0pt)
  // 面板编号 (a)(b)(c)
  draw.content(P(180, 778), text(font: "Times New Roman", size: 12pt, fill: BLACK)[(a)], padding: 0pt)
  draw.content(P(478, 778), text(font: "Times New Roman", size: 12pt, fill: BLACK)[(b)], padding: 0pt)
  draw.content(P(776, 778), text(font: "Times New Roman", size: 12pt, fill: BLACK)[(c)], padding: 0pt)
})
