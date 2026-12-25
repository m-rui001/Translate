// 图 2.2：激素信号传导中的关键转换点（纯 CeTZ 重绘）
// 原图 1090×1663 px，坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 11cm, height: (11 * 1663 / 1090) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1090
#let H = 1663
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let fnt = ("Arial", "Noto Sans SC")
#let ink = rgb("#1a1a1a")
#let grn = rgb("#2f9a3c")
#let grn-d = rgb("#0f5a1a")
#let grn-l = rgb("#7fd050")
#let red = rgb("#d82020")
#let orange = rgb("#f2a020")
#let orange-d = rgb("#b06a10")
#let blue = rgb("#5aa0e0")
#let blue-d = rgb("#2660a0")
#let pinkc = rgb("#d8a0a0")
#let pinkd = rgb("#a06060")
#let mag = rgb("#b02070")
#let mag-d = rgb("#64103e")
#let mag-l = rgb("#d85098")
#let yel = rgb("#f0d040")
#let yel-d = rgb("#a89010")
#let navy = rgb("#2a4fa8")
#let lblue = rgb("#9fc0e8")
#let grey = rgb("#c8c8c8")
#let dgrey = rgb("#8a8a8a")
#let orng2 = rgb("#f6a623")

#let lbl(x, y, body, size: 8pt, fill: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(font: fnt, size: size, fill: fill, weight: weight, body), anchor: anchor)
}
#let rlbl(x, y, body, size: 8pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), text(font: fnt, size: size, fill: fill, weight: weight, rotate(-90deg, reflow: true, [#body])), anchor: "center")
}
#let cloud(cx, cy, r, col, stroke: none) = {
  draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: stroke)
  draw.circle(P(cx - r * 0.72, cy + r * 0.25), radius: r * 0.68 * u, fill: col, stroke: stroke)
  draw.circle(P(cx + r * 0.72, cy + r * 0.2), radius: r * 0.66 * u, fill: col, stroke: stroke)
  draw.circle(P(cx - r * 0.35, cy - r * 0.52), radius: r * 0.55 * u, fill: col, stroke: stroke)
  draw.circle(P(cx + r * 0.4, cy - r * 0.5), radius: r * 0.55 * u, fill: col, stroke: stroke)
}

// 单个核小体（绿色盘 + 黑色 DNA 缠绕 + 顶部 H1 黄点/红点）
#let nuc(cx, cy, h1: true) = {
  draw.circle(P(cx, cy), radius: (33 * u, 36 * u), fill: grn, stroke: 1.5pt + grn-d)
  draw.circle(P(cx - 8, cy - 6), radius: (16 * u, 20 * u), fill: grn-l, stroke: none)
  // DNA 缠绕
  draw.bezier(P(cx - 32, cy - 36), P(cx - 44, cy - 16), P(cx + 30, cy + 14), P(cx + 20, cy + 38), stroke: 3.6pt + ink)
  draw.bezier(P(cx - 8, cy - 38), P(cx - 20, cy - 18), P(cx + 50, cy + 8), P(cx + 42, cy + 36), stroke: 3.6pt + ink)
  if h1 {
    draw.circle(P(cx, cy - 20), radius: (9 * u, 13 * u), fill: orng2, stroke: 0.8pt + orange-d)
    draw.circle(P(cx, cy - 32), radius: 6 * u, fill: rgb("#e02020"), stroke: none)
  }
}
#let dnaLine(x0, x1, y) = {
  draw.bezier(P(x0, y - 4), P(x0 + 30, y - 14), P(x0 + 40, y + 10), P(x0 + 70, y), stroke: 3pt + ink)
  draw.line(P(x0 + 60, y), P(x1 - 40, y), stroke: 3pt + ink)
  draw.bezier(P(x1 - 50, y), P(x1 - 20, y + 12), P(x1 - 14, y - 14), P(x1, y - 4), stroke: 3pt + ink)
}
// 核小体阵列：xs 中每项为 (x, hasH1)
#let arrayRow(y, xs) = {
  dnaLine(xs.first().at(0) - 45, xs.last().at(0) + 45, y)
  for item in xs {
    nuc(item.at(0), y, h1: item.at(1))
  }
}
// GRE / TATA 竖排元件
#let gre(x, y) = {
  draw.rect(P(x - 15, y - 40), P(x + 15, y + 38), fill: rgb("#f4b0b0"), stroke: 1.6pt + rgb("#b02020"), radius: 3pt)
  rlbl(x, y, "GRE", size: 7.5pt, fill: rgb("#8a1010"), weight: "bold")
}
#let tata(x, y) = {
  draw.rect(P(x - 15, y - 40), P(x + 15, y + 38), fill: rgb("#c8e0f8"), stroke: 1.6pt + rgb("#3a6aa8"), radius: 3pt)
  rlbl(x, y, "TATA", size: 7.5pt, fill: rgb("#1a3a78"), weight: "bold")
}
// GR 二聚体（两个橙色 GR + 两个蓝色 H）
#let grdimer(x, y, sc: 1) = {
  draw.circle(P(x - 13 * sc, y + 8 * sc), radius: 17 * sc * u, fill: orange, stroke: 1pt + orange-d)
  draw.circle(P(x + 13 * sc, y + 8 * sc), radius: 17 * sc * u, fill: orange, stroke: 1pt + orange-d)
  draw.circle(P(x - 10 * sc, y - 15 * sc), radius: 12 * sc * u, fill: blue, stroke: 1pt + blue-d)
  draw.circle(P(x + 10 * sc, y - 15 * sc), radius: 12 * sc * u, fill: blue, stroke: 1pt + blue-d)
  lbl(x - 13 * sc, y + 8 * sc, "GR", size: 5.8pt * sc, weight: "bold")
  lbl(x + 13 * sc, y + 8 * sc, "GR", size: 5.8pt * sc, weight: "bold")
  lbl(x - 10 * sc, y - 15 * sc, "H", size: 5.6pt * sc, fill: white, weight: "bold")
  lbl(x + 10 * sc, y - 15 * sc, "H", size: 5.6pt * sc, fill: white, weight: "bold")
}
// 共激活因子 SRCs + CBP/p300
#let srcs(x, y, sc: 1) = {
  cloud(x, y, 30 * sc, pinkc, stroke: 1pt + pinkd)
  lbl(x, y - 2 * sc, "SRCs", size: 7pt * sc, weight: "bold")
}
#let cbp(x, y, sc: 1) = {
  draw.circle(P(x, y), radius: (48 * sc * u, 17 * sc * u), fill: yel, stroke: 1pt + yel-d)
  lbl(x, y, "CBP/p300", size: 6.6pt * sc, weight: "bold")
}
// SWI/SNF 游离颗粒（含 BRG1）
#let swiball(x, y, sc: 1) = {
  cloud(x, y, 44 * sc, mag, stroke: 1pt + mag-d)
  cloud(x + 10 * sc, y + 4 * sc, 24 * sc, mag-d)
  draw.circle(P(x - 8 * sc, y - 2 * sc), radius: (36 * sc * u, 26 * sc * u), fill: rgb("#c03080"), stroke: 1pt + mag-d)
  lbl(x - 4 * sc, y, "BRG1", size: 8.5pt * sc, fill: rgb("#ffe000"), weight: "bold")
}
// 结合到启动子的 SWI/SNF（大团块）
#let swibound(x, y, sc: 1) = {
  cloud(x, y, 50 * sc, mag, stroke: 1.2pt + mag-d)
  draw.circle(P(x - 6 * sc, y + 4 * sc), radius: (30 * sc * u, 34 * sc * u), fill: rgb("#c03080"), stroke: 1pt + mag-d)
  draw.content(P(x - 2 * sc, y + 2 * sc), text(font: fnt, size: 8.5pt * sc, fill: rgb("#ffe000"), weight: "bold", rotate(-35deg, reflow: true, [BRG1])), anchor: "center")
}
// NF1 / TBP / OTFs
#let nf1(x, y, sc: 1) = {
  draw.rect(P(x - 45 * sc, y - 16 * sc), P(x + 45 * sc, y + 16 * sc), fill: navy, stroke: 1pt + rgb("#162c68"), radius: 4pt)
  lbl(x, y, "NF1", size: 8.5pt * sc, fill: white, weight: "bold")
}
#let tbp(x, y, sc: 1, rot: -55) = {
  draw.content(P(x, y), text(font: fnt, size: 6.4pt * sc, fill: white, weight: "bold", rotate(rot * 1deg, reflow: true, [TBP])), anchor: "center")
  draw.circle(P(x, y), radius: (19 * sc * u, 13 * sc * u), fill: rgb("#26508f"), stroke: 1pt + rgb("#132a58"))
}
#let otfs(x, y, sc: 1) = {
  for (dx, dy) in ((-18, -8), (0, -12), (18, -8), (-10, 6), (10, 6), (0, 14)) {
    draw.circle(P(x + dx * sc, y + dy * sc), radius: 10 * sc * u, fill: lblue, stroke: 1pt + rgb("#3a6aa8"))
  }
}
// 向下的红色箭头
#let redArrow(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: (paint: red, thickness: 4pt), mark: (end: "stealth", scale: 1.1, fill: red))
}
// 蓝色点线弯箭头
#let dotArrow(pts, x1, y1) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#3a4a9a"), thickness: 1.8pt, dash: "dotted"),
    mark: (end: "stealth", scale: 0.7, fill: rgb("#3a4a9a")))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 状态 1：关闭（OFF） =================
  arrayRow(68, ((150, true), (225, true), (300, true), (375, true), (450, true), (620, true), (690, true), (760, true), (830, true), (890, true)))
  gre(485, 68)
  tata(570, 68)
  draw.line(P(905, 58), P(968, 58), stroke: (paint: ink, thickness: 2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  // 红色禁止符号
  draw.circle(P(990, 58), radius: 20 * u, fill: none, stroke: 3.2pt + red)
  draw.line(P(976, 72), P(1004, 44), stroke: 3.2pt + red)
  lbl(1040, 58, "关闭", size: 10pt, weight: "bold")

  // 转换 1：＋激素结合的 SR
  redArrow(500, 132, 250)
  draw.bezier(P(545, 175), P(520, 172), P(505, 180), P(500, 195), stroke: (paint: red, thickness: 3pt), mark: (end: "stealth", scale: 0.9, fill: red))
  lbl(730, 178, "＋激素结合的 SR", size: 9pt, weight: "bold")
  grdimer(385, 180, sc: 1.1)
  dotArrow(((430, 190), (475, 225), (468, 255)), 478, 262)

  // ================= 状态 2：GR 结合 GRE =================
  arrayRow(310, ((150, true), (225, true), (300, true), (375, true), (450, true), (615, true), (685, true), (755, true), (825, true), (890, true)))
  gre(485, 310)
  tata(570, 310)
  grdimer(515, 308, sc: 0.92)

  // 转换 2：＋共激活因子和共抑制因子
  redArrow(505, 392, 540)
  lbl(730, 430, "＋共激活因子和共抑制因子", size: 9pt, weight: "bold")
  srcs(210, 445)
  cbp(265, 480)
  srcs(425, 505, sc: 0.95)
  cbp(480, 535, sc: 0.9)
  dotArrow(((290, 440), (365, 432), (410, 465)), 418, 470)

  // ================= 状态 3：共激活因子停靠 =================
  arrayRow(560, ((150, true), (225, true), (300, true), (375, true), (450, true), (618, true), (688, true), (758, true), (828, true), (890, true)))
  gre(485, 560)
  tata(570, 560)
  grdimer(515, 558, sc: 0.92)
  srcs(462, 515, sc: 0.85)
  cbp(500, 540, sc: 0.85)

  // 转换 3：＋SWI/SNF
  redArrow(500, 645, 778)
  lbl(375, 692, "＋SWI/SNF", size: 9.5pt, weight: "bold")
  swiball(745, 690)
  dotArrow(((690, 692), (640, 680), (605, 730)), 598, 745)

  // ================= 状态 4：SWI/SNF 重塑，形成 NDR =================
  // 左侧 4 个核小体
  arrayRow(838, ((100, true), (180, true), (262, true), (342, true)))
  // NDR 区（灰色裸露 DNA）
  draw.bezier(P(392, 848), P(420, 840), P(435, 870), P(460, 852), stroke: 3pt + dgrey)
  draw.bezier(P(460, 852), P(480, 842), P(490, 866), P(510, 850), stroke: 3pt + dgrey)
  gre(497, 838)
  grdimer(520, 838, sc: 0.85)
  // 结合态 BRG1
  swibound(555, 820, sc: 0.95)
  tata(628, 838)
  // 右侧 3 个核小体
  arrayRow(838, ((722, true), (805, true), (888, true)))
  // 游离 SRCs/CBP
  srcs(398, 790, sc: 0.72)
  cbp(432, 810, sc: 0.7)

  // 转换 4：＋NF-1、转录因子
  redArrow(500, 950, 1080)
  lbl(230, 995, "＋NF-1、转录因子", size: 9pt, weight: "bold")
  nf1(725, 995, sc: 0.95)
  tbp(715, 1052, sc: 0.72, rot: -55)
  otfs(775, 1055, sc: 0.85)
  lbl(775, 1092, "OTFs", size: 7.5pt, fill: rgb("#26508f"), weight: "bold")
  dotArrow(((690, 1020), (650, 1030), (610, 1075)), 598, 1088)

  // ================= 状态 5：NF-1 与通用转录因子结合 =================
  arrayRow(1178, ((100, true), (180, true), (262, true), (342, true)))
  draw.bezier(P(392, 1188), P(420, 1180), P(435, 1210), P(460, 1192), stroke: 3pt + dgrey)
  draw.bezier(P(460, 1192), P(480, 1182), P(490, 1206), P(510, 1190), stroke: 3pt + dgrey)
  gre(490, 1178)
  grdimer(515, 1178, sc: 0.85)
  swibound(560, 1158, sc: 0.95)
  nf1(525, 1212, sc: 0.8)
  otfs(595, 1200, sc: 0.78)
  lbl(595, 1228, "OTFs", size: 7pt, fill: rgb("#26508f"), weight: "bold")
  tbp(665, 1158, sc: 0.85, rot: -55)
  arrayRow(1178, ((730, true), (810, true), (890, true)))
  srcs(398, 1125, sc: 0.72)
  cbp(432, 1148, sc: 0.7)

  // 转换 5：＋转录机器
  redArrow(500, 1278, 1385)
  lbl(725, 1325, "＋转录机器", size: 9pt, weight: "bold")

  // ================= 状态 6：转录激活（ON） =================
  arrayRow(1518, ((100, true), (180, true), (262, true), (342, true)))
  draw.bezier(P(392, 1528), P(420, 1520), P(435, 1550), P(460, 1532), stroke: 3pt + dgrey)
  draw.bezier(P(460, 1532), P(480, 1522), P(490, 1546), P(510, 1530), stroke: 3pt + dgrey)
  gre(478, 1518)
  grdimer(500, 1518, sc: 0.85)
  swibound(548, 1498, sc: 0.95)
  srcs(390, 1458, sc: 0.72)
  cbp(424, 1484, sc: 0.7)
  nf1(520, 1552, sc: 0.75)
  otfs(590, 1540, sc: 0.78)
  lbl(590, 1568, "OTFs", size: 7pt, fill: rgb("#26508f"), weight: "bold")
  // 中介体（灰色虚线椭圆）
  draw.circle(P(755, 1432), radius: (118 * u, 55 * u), fill: rgb("#e4e4e4"), stroke: (paint: dgrey, thickness: 1.5pt, dash: "dashed"))
  draw.content(P(755, 1432), text(font: fnt, size: 8.5pt, weight: "bold", rotate(-28deg, reflow: true, [中介体])), anchor: "center")
  // GTFs（绿色球簇）
  for (dx, dy) in ((-18, 0), (0, -14), (16, -2), (-6, 14), (14, 14)) {
    draw.circle(P(700 + dx, 1500 + dy), radius: 12 * u, fill: rgb("#4aa83a"), stroke: 1pt + grn-d)
  }
  lbl(700, 1500, "GTFs", size: 6.4pt, fill: white, weight: "bold")
  // TAFs（红色球簇）
  for (dx, dy) in ((-16, 0), (0, 12), (16, 0), (0, -14), (12, 14)) {
    draw.circle(P(700 + dx, 1552 + dy), radius: 12 * u, fill: rgb("#e02a2a"), stroke: 1pt + rgb("#7a1010"))
  }
  lbl(700, 1552, "TAFs", size: 6.4pt, fill: white, weight: "bold")
  // 蓝色小亚基
  draw.circle(P(650, 1500), radius: (13 * u, 20 * u), fill: navy, stroke: 1pt + rgb("#162c68"))
  // Pol II（橙色圆角矩形）
  draw.rect(P(760, 1478), P(985, 1532), fill: rgb("#f5a218"), stroke: 1.4pt + orange-d, radius: 10pt)
  lbl(872, 1504, "Pol II", size: 9.5pt, weight: "bold")
  // RNA 转录本（绿色波浪线）
  let rpt = range(41).map(i => {
    let t = i / 40
    let x = 985 + 80 * t
    let y = 1545 + 105 * t + 10 * calc.sin(t * 6 * 2 * calc.pi)
    P(x, y)
  })
  draw.line(..rpt, stroke: 3pt + rgb("#3aa83a"))
  lbl(975, 1635, "RNA", size: 9pt, weight: "bold")
  // ON 与绿色对勾
  draw.line(P(985, 1478), P(1035, 1478), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.85, fill: ink))
  draw.line(P(995, 1452), P(1007, 1462), P(1030, 1434), stroke: 3.2pt + rgb("#2a9a2a"))
  lbl(1052, 1478, "开启", size: 9pt, weight: "bold")
})
