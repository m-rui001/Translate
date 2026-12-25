// 图 2.7：DNA 复制叉处的组蛋白循环与染色质组装（示意图）
// 说明：各类蛋白复合物用彩色椭圆/胶囊示意，位置与标签与原图对应。
#set page(width: 13cm, height: (13 * 1100 / 1560) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1560
#let H = 1100
#let OX = 70
#let OY = 30
#let u = 13 / W
#let P(x, y) = ((x + OX) * u, -(y + OY) * u)
#let ink = rgb("#111111")
#let nav = rgb("#2a4f9e")
#let old-c = rgb("#7fb8dc")
#let new-c = rgb("#e878a8")
#let tan = rgb("#e8c9a0")
#let yel = rgb("#f0c020")
#let teal = rgb("#2aa79a")
#let org = rgb("#f08a3a")
#let greyc = rgb("#c0c0c0")

// 圆角蛋白斑块
#let prot(x1, y1, x2, y2, col, r: 22) = {
  draw.rect(P(x1, y1), P(x2, y2), radius: r * u, fill: col, stroke: 1pt + rgb("#555555"))
}

// 倾斜椭圆
#let ell(x, y, rx, ry, col, rot: 0deg) = {
  draw.circle(P(x, y), radius: (rx * u, ry * u), fill: col, stroke: 1pt + rgb("#555555"))
}

// 核小体（斜向圆柱）：old=true 浅蓝，否则粉色/混合
#let nuc(x, y, col, s: 1.0) = {
  draw.circle(P(x, y), radius: (26 * s * u, 42 * s * u), fill: col, stroke: 1.4pt + ink)
  draw.circle(P(x - 6 * s, y), radius: (20 * s * u, 39 * s * u), fill: col.lighten(22%), stroke: 1pt + ink)
  draw.circle(P(x - 11 * s, y), radius: (13 * s * u, 34 * s * u), fill: col.lighten(45%), stroke: 0.8pt + rgb("#666666"))
}

// 虚线弧箭头
#let darrow(p0, p3, p1, p2, sc: 0.7) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2),
    stroke: (paint: rgb("#444444"), thickness: 1.5pt, dash: "dashed"), mark: (end: "stealth", scale: sc, fill: rgb("#444444")))
}

// 实线弯箭头
#let sarrow(p0, p3, p1, p2, col: ink, sc: 0.7) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2),
    stroke: (paint: col, thickness: 1.5pt), mark: (end: "stealth", scale: sc, fill: col))
}

// 带框文字（灰框）
#let boxlabel(x, y, lines) = {
  let h = 28 * (lines.len() - 1) + 38
  draw.rect(P(x - 70, y - h / 2), P(x + 70, y + h / 2), fill: rgb("#f5f5f5"), stroke: 1.2pt + rgb("#888888"))
  for (i, s) in lines.enumerate() {
    draw.content(P(x, y + (i - (lines.len() - 1) / 2) * 28), text(size: 5.6pt, s), anchor: "center")
  }
}

#context canvas({
  draw.rect(P(-OX, -OY), P(W - OX, H - OY), fill: white, stroke: none)

  // ================= 标签 =================
  draw.content(P(1300, 42), text(size: 6.4pt, weight: "bold", "新生染色质"), anchor: "center")
  draw.content(P(1315, 112), text(size: 6.4pt, weight: "bold", "前导链"), anchor: "center")
  draw.content(P(1370, 930), text(size: 6.4pt, weight: "bold", "后随链"), anchor: "center")
  draw.content(P(135, 710), text(size: 6.4pt, weight: "bold", "亲代染色质"), anchor: "center")
  draw.line(P(135, 694), P(135, 640), stroke: (paint: rgb("#444444"), thickness: 1.0pt, dash: "dashed"))
  draw.content(P(205, 650), text(size: 5.6pt, weight: "bold", "H3–H4"), anchor: "center")
  draw.content(P(205, 675), text(size: 5.6pt, weight: "bold", "（旧）"), anchor: "center")
  draw.content(P(320, 213), text(size: 6.0pt, weight: "bold", "H2A–H2B"), anchor: "center")
  draw.content(P(455, 360), text(size: 5.6pt, "MCM2"), anchor: "center")
  draw.content(P(470, 645), text(size: 6.0pt, "MCM2-7"), anchor: "center")
  draw.content(P(470, 672), text(size: 6.0pt, "解旋酶"), anchor: "center")
  draw.content(P(700, 314), text(size: 6.0pt, "复制体"), anchor: "center")
  draw.content(P(700, 342), text(size: 6.0pt, "蛋白"), anchor: "center")
  draw.content(P(755, 420), text(size: 6.0pt, weight: "bold", "Polε"), anchor: "center")
  draw.content(P(725, 575), text(size: 6.0pt, weight: "bold", "Polα"), anchor: "center")
  draw.content(P(845, 555), text(size: 5.6pt, "RPA"), anchor: "center")
  draw.content(P(790, 662), text(size: 5.6pt, "RNA 引物"), anchor: "center")
  draw.content(P(900, 392), text(size: 6.0pt, "CAF1"), anchor: "center")
  draw.content(P(988, 738), text(size: 6.0pt, "PCNA"), anchor: "center")
  draw.content(P(960, 850), text(size: 6.0pt, "Polδ"), anchor: "center")
  draw.content(P(540, 786), text(size: 6.0pt, "H3–H4"), anchor: "center")
  draw.content(P(540, 814), text(size: 6.0pt, "四聚体"), anchor: "center")
  draw.content(P(540, 842), text(size: 6.0pt, "（旧）"), anchor: "center")
  draw.content(P(1005, 634), text(size: 6.0pt, "H3–H4"), anchor: "center")
  draw.content(P(1005, 662), text(size: 6.0pt, "四聚体"), anchor: "center")
  draw.content(P(1005, 690), text(size: 6.0pt, "（新）"), anchor: "center")
  draw.content(P(540, 938), text(size: 6.0pt, "H3–H4"), anchor: "center")
  draw.content(P(540, 966), text(size: 6.0pt, "二聚体（新）"), anchor: "center")
  draw.content(P(1100, 1008), text(size: 6.0pt, "H2A–H2B"), anchor: "center")
  draw.content(P(1100, 1036), text(size: 6.0pt, "（新或旧）"), anchor: "center")
  draw.content(P(955, 300), text(size: 6.0pt, "H3–H4"), anchor: "center")
  draw.content(P(955, 325), text(size: 6.0pt, "（旧）"), anchor: "center")
  draw.content(P(1190, 190), text(size: 6.0pt, "H3–H4"), anchor: "center")
  draw.content(P(1190, 214), text(size: 6.0pt, "（新）"), anchor: "center")
  draw.content(P(742, 126), text(size: 5.6pt, "ASF1"), anchor: "center")
  draw.content(P(745, 962), text(size: 5.6pt, "ASF1"), anchor: "center")

  // 带框注释
  boxlabel(150, 460, ("解聚",))
  boxlabel(520, 312, ("组蛋白回收",))
  boxlabel(500, 720, ("组蛋白回收",))
  boxlabel(1040, 462, ("从头沉积",))
  boxlabel(880, 1000, ("从头沉积",))

  // ================= DNA 双链 =================
  // 亲代染色质（左侧蓝色双线 + 三个旧核小体）
  draw.bezier(P(40, 535), P(640, 610), P(200, 470), P(520, 660), stroke: 3pt + nav)
  draw.bezier(P(40, 555), P(640, 630), P(200, 490), P(520, 680), stroke: 3pt + nav)
  nuc(120, 585, old-c, s: 1.1)
  nuc(240, 535, old-c, s: 1.1)
  nuc(330, 610, old-c, s: 1.1)

  // 复制叉到右上（前导链）与右下（后随链）
  draw.bezier(P(640, 620), P(1000, 100), P(780, 500), P(900, 60), stroke: 3pt + nav)
  draw.bezier(P(650, 645), P(1010, 130), P(790, 530), P(910, 85), stroke: 3pt + nav)
  draw.bezier(P(640, 660), P(1250, 940), P(840, 850), P(1050, 970), stroke: 3pt + nav)
  draw.bezier(P(650, 685), P(1260, 970), P(850, 880), P(1060, 1000), stroke: 3pt + nav)

  // 前导链核小体（上右）
  nuc(840, 290, old-c, s: 1.1)
  nuc(920, 215, new-c, s: 1.1)
  nuc(1060, 355, old-c, s: 1.0)
  nuc(1190, 70, new-c, s: 1.0)
  // 后随链核小体（下右）
  nuc(880, 660, old-c, s: 1.1)
  nuc(1080, 790, old-c, s: 1.1)
  nuc(1160, 900, new-c, s: 1.0)
  nuc(1280, 930, new-c, s: 1.0)

  // 游离 H3-H4 二聚体（粉/蓝小椭圆）
  ell(430, 230, 38, 22, greyc)
  ell(1040, 570, 32, 40, new-c)
  ell(1050, 810, 36, 24, old-c)

  // ================= 蛋白复合物 =================
  // MCM2-7 解旋酶（蓝色环状多叶，位于复制叉）
  ell(555, 420, 36, 55, old-c)
  ell(600, 400, 28, 60, old-c)
  ell(530, 480, 28, 42, old-c)
  // MCM2-7 helicase 下方（蓝色弧形）
  ell(650, 620, 36, 60, old-c)
  ell(710, 610, 28, 50, old-c)
  // FACT（黄色长条）
  prot(470, 495, 590, 555, yel, r: 26)
  prot(590, 560, 690, 635, yel, r: 26)
  // Replisome proteins（黄色团）
  for (x, y, r) in ((575, 420, 34), (625, 445, 40), (665, 410, 32), (615, 495, 34), (675, 480, 38), (690, 555, 34)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#f5e0a0"), stroke: 1pt + rgb("#777777"))
  }
  // 橙色环（PCNA）
  draw.circle(P(820, 355), radius: 30 * u, fill: none, stroke: 9pt + org)
  draw.circle(P(900, 760), radius: 30 * u, fill: none, stroke: 9pt + org)
  // Polε / Polα / Polδ（青绿色）
  prot(700, 385, 810, 455, teal, r: 28)
  prot(650, 540, 800, 610, teal, r: 30)
  prot(905, 760, 1020, 830, teal, r: 30)
  // RPA（浅色小珠链）
  for i in range(4) {
    draw.circle(P(810 + i * 18, 585 + i * 8), radius: 15 * u, fill: rgb("#e8d0b0"), stroke: 1pt + rgb("#777777"))
  }
  // RNA primer（红色短线）
  draw.line(P(750, 638), P(815, 615), stroke: 3pt + rgb("#e02020"))
  // CAF1（大块米色）
  ell(880, 450, 55, 42, tan)
  ell(830, 470, 40, 35, tan)
  ell(835, 830, 60, 48, tan)
  ell(790, 855, 38, 30, tan)
  // ASF1（橙色三角形）
  draw.line(P(710, 210), P(770, 210), P(740, 150), close: true, fill: org, stroke: 1pt + rgb("#775522"))
  draw.line(P(715, 925), P(775, 925), P(745, 865), close: true, fill: org, stroke: 1pt + rgb("#775522"))
  draw.line(P(1015, 600), P(1060, 575), P(1055, 625), close: true, fill: org, stroke: 1pt + rgb("#775522"))
  // 游离组蛋白（粉色/米色椭圆）
  ell(660, 780, 32, 40, new-c)
  ell(720, 900, 34, 42, new-c)
  ell(1065, 595, 30, 40, new-c)
  // 浅灰游离 H2A-H2B
  ell(360, 480, 38, 22, greyc)
  ell(1010, 900, 34, 24, greyc)

  // ================= 箭头（循环/运输） =================
  // H2A-H2B 弧线
  sarrow((360, 250), (405, 205), (370, 250), (395, 235))
  // Disassembly 附近
  darrow((430, 470), (490, 415), (450, 420), (480, 405))
  // Histone recycling（上）
  darrow((592, 302), (670, 285), (615, 270), (645, 275))
  // 顶部大弧：H2A–H2B 到前导链
  darrow((410, 190), (1020, 120), (600, 20), (900, 60))
  // ASF1 → 染色质
  darrow((700, 180), (900, 250), (780, 160), (870, 210))
  // Histone recycling（下）
  darrow((510, 660), (625, 690), (540, 640), (600, 660))
  // H3-H4 dimer → CAF1
  sarrow((700, 930), (790, 860), (740, 930), (760, 890))
  // CAF1 → tetrasome
  sarrow((800, 790), (900, 720), (820, 770), (870, 725))
  // De novo deposition → 染色质（右上）
  sarrow((1050, 520), (1010, 490), (1070, 505), (1030, 500))
  // PCNA/lagging 下方弧
  darrow((1040, 875), (1100, 845), (1070, 890), (1090, 865))
})
