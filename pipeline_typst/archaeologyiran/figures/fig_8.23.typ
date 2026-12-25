// =====================================================================
// 图 8.23 —— 晚青铜时代柱厅与内门建筑平面
// 原图：figures/fig_8.23.jpg（1040×369）
// 左：RS22–23 柱厅结构；右：YZ27–29 内门。黑粗线为泥砖墙，
// 斜线填充为夯土台/柱础，灰块为石，白底为发掘地面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1040
#let H = 369
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let stone = rgb("#9a9a9a")
#let hat = rgb("#d0d0d0")
#let wallst = (paint: ink, thickness: 2.4pt)
#let thin = (paint: ink, thickness: 0.55pt)

// 墙体粗线
#let wl(x1, y1, x2, y2, th: 3.2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: th * u * 1cm, cap: "butt"))
// 斜线填充矩形
#let hatrect(x1, y1, x2, y2, gap: 4.5) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: hat, stroke: thin)
  let h = y2 - y1
  let n = int((x2 - x1 + h) / gap)
  for i in range(n) {
    let x = x1 + i * gap
    let xa = calc.max(x1, x)
    let xb = calc.min(x2, x + h)
    let ya = y1 + (xb - x)
    let yb = y1 + (xa - x)
    if xa < x2 and xb > x1 and ya <= y2 and yb >= y1 { draw.line(P(xa, yb), P(xb, ya), stroke: (paint: rgb("#555555"), thickness: 0.4pt)) }
  }
}
// 石块
#let stonerock(x, y, w, h) = draw.circle(P(x, y), radius: (w * u, h * u), fill: stone, stroke: thin)
// 比例尺
#let sb(x, y, n: 5, max: 5) = {
  for i in range(n + 1) {
    let xx = x + i * 12
    draw.rect(P(xx, y), P(xx + 6, y + 3), fill: if calc.even(i) { ink } else { white }, stroke: thin)
  }
  draw.content(P(x, y - 8), text(size: 6.0pt)[0], anchor: "center")
  draw.content(P(x + n * 12 + 6, y - 8), text(size: 6.0pt)[#max], anchor: "center")
  draw.content(P(x + n * 6 + 3, y + 12), text(size: 6.0pt)[M], anchor: "center")
}
// 网格刻度线与编号
#let gridmark(x1, x2, y, s1, s2, s3) = {
  for (i, s) in ((0, s1), (50, s2), (100, s3)) {
    draw.line(P(x1 + i, y), P(x1 + i, y + 8), stroke: thin)
    draw.content(P(x1 + i, y + 16), text(size: 6.0pt)[#s], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 RS22–23 =================
  // 外框/网格
  draw.line(P(20, 12), P(370, 12), stroke: thin)
  gridmark(60, 120, 12, "R22", "R23", "R24")
  draw.line(P(20, 30), P(20, 320), stroke: thin)
  for (i, s) in ((0, "S22"), (110, "S23"), (220, "S24")) {
    draw.line(P(14, 40 + i), P(22, 40 + i), stroke: thin)
    draw.content(P(7, 40 + i), text(size: 6.0pt)[#s], anchor: "east")
  }
  // 主墙：外圈近方形
  wl(90, 40, 128, 35); wl(128, 35, 322, 74); wl(322, 74, 334, 196); wl(334, 196, 252, 290); wl(252, 290, 128, 320); wl(128, 320, 88, 266); wl(88, 266, 60, 110); wl(60, 110, 90, 40)
  // 内部隔墙
  wl(128, 35, 126, 132); wl(126, 132, 250, 150); wl(250, 150, 334, 150)
  wl(60, 110, 210, 126); wl(210, 126, 250, 150)
  wl(126, 210, 252, 214); wl(252, 214, 252, 290)
  wl(250, 150, 250, 214)
  // 门道/缺口
  wl(190, 48, 196, 88, th: 2.2); wl(150, 132, 152, 180, th: 2.2)
  // 斜线台/柱础
  hatrect(140, 56, 176, 72); hatrect(200, 76, 236, 94); hatrect(268, 100, 318, 112)
  hatrect(160, 156, 192, 176); hatrect(260, 162, 300, 180); hatrect(140, 230, 180, 250); hatrect(196, 240, 236, 260)
  // 石
  stonerock(110, 150, 7, 5); stonerock(228, 124, 8, 5); stonerock(300, 230, 8, 5); stonerock(170, 286, 8, 6); stonerock(310, 170, 6, 6)
  // 房间号
  for (x, y, s) in ((105, 80, "1"), (180, 112, "2"), (290, 60, "3"), (305, 130, "4"), (215, 190, "5"), (285, 200, "6"), (190, 280, "7"), (150, 205, "8")) { draw.content(P(x, y), text(size: 7.0pt)[#s], anchor: "center") }
  // 图例
  let ly = 292
  draw.rect(P(34, ly), P(48, ly + 12), fill: rgb("#eeeeee"), stroke: thin)
  draw.content(P(54, ly + 6), text(size: 6.2pt)[发掘出的泥砖], anchor: "west")
  hatrect(34, ly + 18, 48, ly + 30, gap: 3)
  draw.content(P(54, ly + 24), text(size: 6.2pt)[夯泥台/柱基], anchor: "west")
  draw.circle(P(41, ly + 38), radius: (6 * u, 4 * u), fill: stone, stroke: thin)
  draw.content(P(54, ly + 38), text(size: 6.2pt)[石], anchor: "west")
  sb(34, 344)
  // 指北针
  draw.line(P(350, 30), P(350, 8), stroke: wallst); draw.line(P(350, 8), P(344, 18), P(350, 16), P(356, 18), close: true, fill: ink, stroke: thin)
  draw.content(P(350, 40), text(size: 7.0pt)[N], anchor: "center")
  // 说明
  draw.content(P(180, 350), text(size: 8.4pt)[ RS22–23 LBA 列柱大厅 结构.], anchor: "center")
  draw.content(P(180, 362), text(size: 6.4pt)[11 米网格], anchor: "center")

  // ================= 右图 YZ27–29 =================
  draw.line(P(560, 12), P(1010, 12), stroke: thin)
  gridmark(650, 710, 12, "Y27", "Y28", "Y29")
  draw.line(P(560, 30), P(560, 320), stroke: thin)
  for (i, s) in ((0, "Z27"), (110, "Z28"), (220, "Z29")) {
    draw.line(P(554, 40 + i), P(562, 40 + i), stroke: thin)
    draw.content(P(547, 40 + i), text(size: 6.0pt)[#s], anchor: "east")
  }
  // 主墙：不规则四边形
  wl(620, 50, 760, 32); wl(760, 32, 960, 70); wl(960, 70, 930, 180); wl(930, 180, 900, 286); wl(900, 286, 760, 300); wl(760, 300, 630, 280); wl(630, 280, 600, 150); wl(600, 150, 620, 50)
  // 内墙
  wl(760, 32, 770, 160); wl(770, 160, 930, 180); wl(770, 160, 760, 300)
  wl(620, 90, 760, 110); wl(760, 110, 770, 160)
  wl(640, 220, 760, 230); wl(760, 230, 760, 300)
  wl(820, 180, 840, 288, th: 2.2); wl(840, 180, 840, 110, th: 2.2)
  // 斜线台/柱础
  hatrect(636, 170, 674, 190); hatrect(700, 278, 738, 296); hatrect(870, 214, 910, 233); hatrect(660, 64, 700, 82)
  hatrect(880, 110, 920, 128); hatrect(780, 190, 818, 210); hatrect(680, 240, 716, 258)
  // 石
  stonerock(710, 62, 7, 5); stonerock(846, 86, 7, 5); stonerock(810, 164, 8, 5); stonerock(930, 250, 7, 6); stonerock(590, 182, 6, 5)
  // 房间号
  for (x, y, s) in ((700, 130, "1"), (820, 64, "2"), (880, 130, "3"), (860, 230, "4"), (670, 150, "5"), (700, 240, "6"), (820, 260, "7"), (700, 90, "8")) { draw.content(P(x, y), text(size: 7.0pt)[#s], anchor: "center") }
  // 图例
  draw.rect(P(590, 300), P(604, 312), fill: rgb("#eeeeee"), stroke: thin)
  draw.content(P(610, 306), text(size: 6.2pt)[发掘出的泥砖], anchor: "west")
  hatrect(590, 318, 604, 330, gap: 3)
  draw.content(P(610, 324), text(size: 6.2pt)[夯泥台/柱基], anchor: "west")
  sb(730, 326)
  draw.line(P(980, 50), P(980, 26), stroke: wallst); draw.line(P(980, 26), P(974, 36), P(980, 34), P(986, 36), close: true, fill: ink, stroke: thin)
  draw.content(P(980, 60), text(size: 7.0pt)[N], anchor: "center")
  draw.content(P(800, 350), text(size: 8.4pt)[ YZ27–29 LBA 内部 门.], anchor: "center")
  draw.content(P(800, 362), text(size: 6.4pt)[11 米网格], anchor: "center")
})