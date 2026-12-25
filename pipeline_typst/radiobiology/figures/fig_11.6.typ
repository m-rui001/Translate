// =====================================================================
// 图 11.6 —— 氨磷汀（Amifostine，Prodrug）经碱性磷酸酶水解为 WR-1065，
// 在正常细胞中发挥放射防护、在癌细胞中无防护的机制示意。
// 原图：fig_11.6.png（1248×937 px）
// 纯 CeTZ：顶部要点框、左侧药物分子团、双细胞对照、细胞膜磷脂层、
// 上下通路文字与 DNA 保护/损伤框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 937
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.5pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#4a1a6a")
#let blue = rgb("#2b4f9c")
#let pink = rgb("#e0e8f8")
#let yel = rgb("#f5e6a8")

// 六边形环（氨磷汀分子示意）
#let hexring(cx, cy, r, color: rgb("#e8c84a")) = {
  for i in range(6) {
    let a0 = (i * 60) * 1deg
    let a1 = ((i + 1) * 60) * 1deg
    draw.line(P(cx + r * calc.cos(a0), cy + r * calc.sin(a0)), P(cx + r * calc.cos(a1), cy + r * calc.sin(a1)), stroke: (paint: color, thickness: 1.4pt))
  }
}
// 磷脂分子
#let lipid(x, y0, y1, color: rgb("#8a6ab0")) = {
  draw.line(P(x, y0), P(x, y1), stroke: (paint: color, thickness: 2pt))
  draw.circle(P(x, y0 - 4), radius: 6 * u, fill: color, stroke: none)
  draw.circle(P(x, y1 + 4), radius: 6 * u, fill: color, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部要点框 =================
  draw.rect(P(140, 22), P(1235, 142), fill: white, stroke: (paint: rgb("#2b4f9c"), thickness: 1.4pt))
  let pts1 = (
    "• 抗突变与抗致癌特性",
    "• 显著影响氧化还原敏感转录因子、生长与细胞周期进程、酶活性、基因",
    "   表达及染色质稳定性",
    "• 防止炎症通路上调",
  )
  for i in range(pts1.len()) {
    T(152, 38 + i * 26, pts1.at(i), size: 6.5pt, anchor: "west")
  }

  // 左上：Amifostine (Prodrug) 与黄色六边形簇
  for (dx, dy) in ((0, 0), (24, 0), (48, 0), (12, 22), (36, 22), (24, 44), (0, 44), (48, 44)) {
    hexring(75 + dx, 38 + dy, 14)
  }
  draw.content(P(20, 270), text(size: 7.15pt, weight: "bold", rotate(-90deg, reflow: true)[氨磷汀：2721（前药）]), anchor: "center")
  // 虚线向下箭头
  for i in range(11) {
    let yy = 100 + i * 33
    draw.line(P(85, yy), P(85, yy + 16), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  }
  draw.line(P(85, 455), P(77, 445), stroke: 1.4pt)
  draw.line(P(85, 455), P(93, 445), stroke: 1.4pt)
  draw.content(P(120, 285), text(size: 7.15pt, rotate(-90deg, reflow: true)[经碱性磷酸酶水解]), anchor: "center")

  // WR-1065 分子团（左中）
  for (dx, dy) in ((0, 0), (24, 0), (48, 0), (12, 22), (36, 22), (24, 44), (0, 44), (48, 44)) {
    hexring(80 + dx, 500 + dy, 15, color: rgb("#e8d060"))
  }
  T(95, 578, [WR-1065], size: 7.8pt)
  T(95, 600, [（活性细胞保护性], size: 6.17pt)
  T(95, 616, [硫醇代谢物）], size: 6.17pt)

  // ================= 双细胞（正常 / 癌） =================
  // 正常细胞（左）
  draw.circle(P(310, 200), radius: 72 * u, fill: rgb("#e8dce8"), stroke: (paint: rgb("#b09ab0"), thickness: 1.4pt))
  draw.circle(P(310, 200), radius: 38 * u, fill: rgb("#d8c0d8"), stroke: (paint: rgb("#b09ab0"), thickness: 1.2pt))
  T(275, 185, [正常细胞], size: 8.45pt, anchor: "west")
  // 闪电
  let bolt1 = ((470, 160), (485, 160), (475, 180), (488, 180), (462, 205), (474, 185), (462, 185))
  for i in range(bolt1.len() - 1) {
    draw.line(P(bolt1.at(i).at(0), bolt1.at(i).at(1)), P(bolt1.at(i + 1).at(0), bolt1.at(i + 1).at(1)), stroke: (paint: rgb("#555555"), thickness: 2pt))
  }
  // 正常细胞紫色标牌
  draw.rect(P(185, 270), P(462, 300), fill: rgb("#5a2d7a"), stroke: none)
  T(323, 285, [放射防护], size: 9.75pt, fill: white, weight: "bold")

  // 癌细胞（右）
  draw.circle(P(890, 215), radius: 68 * u, fill: rgb("#cfe6f5"), stroke: (paint: rgb("#8ab4d0"), thickness: 1.4pt))
  // 不规则小凸起
  for i in range(8) {
    let a = i * 45deg
    draw.circle(P(890 + 70 * calc.cos(a), 215 + 70 * calc.sin(a)), radius: 14 * u, fill: rgb("#cfe6f5"), stroke: (paint: rgb("#8ab4d0"), thickness: 1.2pt))
  }
  T(1020, 265, [癌细胞], size: 8.45pt, anchor: "west")
  // 闪电
  let bolt2 = ((870, 160), (885, 160), (875, 180), (888, 180), (862, 205), (874, 185), (862, 185))
  for i in range(bolt2.len() - 1) {
    draw.line(P(bolt2.at(i).at(0), bolt2.at(i).at(1)), P(bolt2.at(i + 1).at(0), bolt2.at(i + 1).at(1)), stroke: (paint: rgb("#555555"), thickness: 2pt))
  }
  // 癌细胞蓝色标牌
  draw.rect(P(830, 268), P(1100, 296), fill: rgb("#1f4e8c"), stroke: none)
  T(965, 282, [无放射防护], size: 9.75pt, fill: white, weight: "bold")

  // 中间竖虚线分隔
  draw.line(P(675, 175), P(675, 900), stroke: (paint: rgb("#888888"), thickness: 1.2pt, dash: "dashed"))

  // ================= 细胞膜（水平带） =================
  draw.rect(P(40, 380), P(675, 405), fill: rgb("#e8e0f0"), stroke: none)
  draw.rect(P(675, 380), P(1200, 405), fill: rgb("#e0eef8"), stroke: none)
  draw.line(P(40, 392), P(1200, 392), stroke: (paint: rgb("#8a8a8a"), thickness: 1.2pt))
  // 膜蛋白（紫色/粉色柱）
  for k in range(7) {
    let x = 230 + k * 68
    if k < 6 {
      draw.rect(P(x, 330), P(x + 10, 390), fill: rgb("#9a7ab8"), stroke: none)
      draw.rect(P(x, 405), P(x + 10, 465), fill: rgb("#9a7ab8"), stroke: none)
      draw.rect(P(x - 2, 392), P(x + 12, 406), fill: rgb("#d09ab0"), stroke: none)
    }
  }
  // 碱性磷酸酶（右）
  for k in range(4) {
    let x = 760 + k * 86
    draw.rect(P(x, 340), P(x + 8, 392), fill: rgb("#d08a9a"), stroke: none)
    draw.rect(P(x, 405), P(x + 8, 455), fill: rgb("#9a7ab8"), stroke: none)
  }
  T(500, 430, [碱性], size: 7.15pt)
  T(500, 448, [磷酸酶], size: 7.15pt)
  T(1040, 432, [膜碱性磷酸酶], size: 7.15pt)
  T(1040, 450, [缺乏], size: 7.15pt)

  // ================= 中层通路文字 =================
  T(270, 505, [清除活性氧（ROS）], size: 8.45pt)
  // 横线
  draw.line(P(185, 500), P(560, 500), stroke: (paint: rgb("#c0a030"), thickness: 2pt))
  // ROS 黄色圆点
  for (dx, dy) in ((-12, -10), (12, -10), (0, 12)) {
    draw.circle(P(680 + dx, 510 + dy), radius: 8 * u, fill: rgb("#f0d040"), stroke: none)
  }
  T(680, 535, [ROS], size: 9.1pt, weight: "bold")
  // 阻断符号（竖线）
  draw.line(P(705, 490), P(705, 520), stroke: (paint: rgb("#c0a030"), thickness: 2pt))

  T(430, 565, [上调癌细胞 p53 基因表达], size: 8.45pt)
  draw.line(P(200, 562), P(630, 562), stroke: (paint: rgb("#a05a3a"), thickness: 2pt))
  draw.line(P(630, 562), P(620, 556), stroke: 2pt)
  draw.line(P(630, 562), P(620, 568), stroke: 2pt)
  // p53 椭圆
  draw.circle(P(668, 568), radius: 24 * u, fill: rgb("#f5e6b8"), stroke: (paint: rgb("#c0a040"), thickness: 1.4pt))
  T(668, 568, [p53], size: 7.8pt, weight: "bold", fill: rgb("#5a4a1a"))
  // 虚线箭头到 Apoptosis
  for i in range(0, 8) {
    let x = 710 + i * 18
    draw.line(P(x, 568), P(x + 10, 568), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  }
  draw.line(P(850, 568), P(840, 562), stroke: 1.8pt)
  draw.line(P(850, 568), P(840, 574), stroke: 1.8pt)
  // 凋亡圆
  draw.circle(P(925, 568), radius: 48 * u, fill: white, stroke: (paint: rgb("#d08a9a"), thickness: 2pt))
  T(925, 568, [凋亡], size: 8.45pt, fill: rgb("#b04a5a"))

  // ================= 底部：结合亲核物 / DNA =================
  // 左侧弧箭头到 DNA
  let prev = P(200, 640)
  for i in range(1, 20) {
    let t = i / 19
    let a = (-20 + t * 90) * 1deg
    let x = 420 + 120 * calc.cos(a)
    let y = 700 + 100 * calc.sin(a)
    draw.line(prev, P(x, y), stroke: (paint: black, thickness: 1.2pt))
    prev = P(x, y)
  }
  T(300, 690, [与亲核物质结合], size: 8.45pt, weight: "bold")
  // 弧线连接
  let prev2 = P(275, 735)
  for i in range(1, 21) {
    let t = i / 20
    let a = (200 - t * 90) * 1deg
    let x = 430 + 95 * calc.cos(a)
    let y = 760 + 95 * calc.sin(a)
    draw.line(prev2, P(x, y), stroke: (paint: black, thickness: 1.2pt))
    prev2 = P(x, y)
  }

  // 细胞核半圆（下）
  for i in range(0, 51) {
    let a0 = (180 + i * 3.6) * 1deg
    let a1 = (180 + (i + 1) * 3.6) * 1deg
    let col = if calc.rem(i, 2) == 0 { rgb("#6a4a8a") } else { rgb("#7a5a9a") }
    draw.line(P(668 + 250 * calc.cos(a0), 895 + 210 * calc.sin(a0)), P(668 + 250 * calc.cos(a1), 895 + 210 * calc.sin(a1)), stroke: (paint: col, thickness: 8pt))
  }
  // 半圆内部淡紫/淡蓝
  draw.circle(P(668, 895), radius: 225 * u, fill: rgb("#f2ecf8"), stroke: none)
  // 核被膜重画（下半圆）
  for i in range(0, 51) {
    let a0 = (180 + i * 3.6) * 1deg
    let a1 = (180 + (i + 1) * 3.6) * 1deg
    draw.line(P(668 + 250 * calc.cos(a0), 895 + 210 * calc.sin(a0)), P(668 + 250 * calc.cos(a1), 895 + 210 * calc.sin(a1)), stroke: (paint: rgb("#5a3a8a"), thickness: 8pt))
  }
  // DNA 双链（核内）
  for i in range(0, 45) {
    let x = 500 + i * 5
    let yy = 770 + 8 * calc.sin(i * 0.6)
    let yy2 = 770 - 8 * calc.sin(i * 0.6)
    draw.line(P(x, yy), P(x + 5, 770 + 8 * calc.sin((i + 1) * 0.6)), stroke: (paint: rgb("#6a3d8c"), thickness: 2pt))
    draw.line(P(x, yy2), P(x + 5, 770 - 8 * calc.sin((i + 1) * 0.6)), stroke: (paint: rgb("#6a3d8c"), thickness: 2pt))
  }
  // 右侧蓝色 DNA（癌细胞）
  for i in range(0, 14) {
    let x = 830 + i * 8
    let yy = 770 + 7 * calc.sin(i * 0.7)
    draw.line(P(x, yy), P(x + 8, 770 - yy + 770), stroke: (paint: rgb("#2b4f9c"), thickness: 2pt))
  }
  draw.line(P(820, 770), P(760, 770), stroke: (paint: rgb("#2b4f9c"), thickness: 2pt))
  draw.line(P(820, 770), P(810, 763), stroke: (paint: rgb("#2b4f9c"), thickness: 2pt))
  draw.line(P(820, 770), P(810, 777), stroke: (paint: rgb("#2b4f9c"), thickness: 2pt))

  // 底部两个框
  draw.rect(P(185, 815), P(668, 915), fill: white, stroke: (paint: rgb("#5a3a8a"), thickness: 1.4pt))
  T(630, 840, [DNA 保护 •], size: 8.45pt, anchor: "east")
  T(630, 864, [稳定 DNA •], size: 8.45pt, anchor: "east")
  T(630, 888, [诱导抗氧化酶表达 •], size: 8.45pt, anchor: "east")
  T(630, 908, [DNA 修复蛋白、抗凋亡蛋白], size: 8.45pt, anchor: "east")
  draw.rect(P(690, 815), P(1050, 900), fill: white, stroke: (paint: rgb("#2b4f9c"), thickness: 1.4pt))
  T(705, 842, [• DNA 损伤], size: 8.45pt, fill: rgb("#2b4f9c"), anchor: "west")
  T(705, 872, [• 初始诱导细胞缺氧], size: 8.45pt, fill: rgb("#2b4f9c"), anchor: "west")

  // 顶部虚线垂直（左侧药物向下已画）
  // 顶端横向细线
  draw.line(P(140, 160), P(1235, 160), stroke: (paint: rgb("#333333"), thickness: 0.8pt))
})
