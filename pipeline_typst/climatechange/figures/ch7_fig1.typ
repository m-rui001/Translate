// =====================================================================
// 图 7-1 —— 岩石循环示意图
// 原图：figures/ch7_fig1.png（1200×691）
// 地表线上方为外动力过程（风化、搬运、沉积），下方为岩浆活动与
// 变质作用。地壳物质可概括为：岩浆岩/沉积岩/变质岩三大类互相转化。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 691
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.curve)
#let u = kit.u

#set page(width: 15.31cm, height: 8.71cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2c5fa8")
#let c-red = rgb("#e0302a")
#let c-gold = rgb("#b08a2a")
#let c-gray = rgb("#9a9a9a")
#let c-green = rgb("#2f9a3a")

// 曲线箭头
#let head(x, y, ang, size, col) = {
  let a = ang * 1deg
  let p1 = (x - size * calc.cos(a) + size * 0.42 * calc.sin(a), y - size * calc.sin(a) - size * 0.42 * calc.cos(a))
  let p2 = (x - size * calc.cos(a) - size * 0.42 * calc.sin(a), y - size * calc.sin(a) + size * 0.42 * calc.cos(a))
  pl(((x, y), p1, p2), fill: col, stroke: none, close: true)
}
#let carrow(pts, col, t: 6pt, hs: 25, ang: 0) = {
  curve(pts, stroke: st(col, t))
  let last = pts.at(pts.len() - 1)
  head(last.at(0), last.at(1), ang, hs, col)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(8, 34, [岩石循环], size: 24pt, anchor: "west")

  // 地表黑线
  draw.line(P(0, 350), P(1200, 350), stroke: st(ink, 7pt))
  txt(500, 330, [地表], size: 17pt)

  // -------- 各类岩石/物质 --------
  // 喷出岩（浅灰）
  rect(55, 283, 248, 350, fill: rgb("#d8d8d8"), stroke: st(luma(70), 1.0pt))
  rect(55, 283, 68, 350, fill: rgb("#9fc2e0"), stroke: none)
  txt(160, 300, [喷出], size: 11pt)
  txt(160, 322, [（火山）], size: 11pt)
  txt(160, 344, [火成岩], size: 11pt)
  // 侵入岩（深灰）
  rect(55, 350, 248, 442, fill: rgb("#7a7a7a"), stroke: st(luma(50), 1.0pt))
  txt(160, 374, [侵入], size: 11pt, fill: white)
  txt(160, 398, [火成岩], size: 11pt, fill: white)
  // 岩浆（红橙渐变圆）
  for i in range(20) {
    let f = i / 19.0
    draw.circle(P(260, 555), radius: (62 - i * 2.4) * u, fill: rgb(230, int(calc.round(150 - 100 * f)), int(calc.round(40 + 20 * f))), stroke: none)
  }
  draw.circle(P(260, 555), radius: 62 * u, stroke: st(luma(60), 1.0pt), fill: none)
  txt(260, 558, [岩浆], size: 14pt)
  // 变质岩（深蓝灰）
  rect(470, 598, 740, 691, fill: rgb("#2f374a"), stroke: st(ink, 1.0pt))
  txt(605, 646, [变质岩], size: 13pt, fill: white)
  // 沉积岩（浅黄）
  rect(855, 318, 1110, 378, fill: rgb("#f7e8b8"), stroke: st(luma(70), 1.0pt))
  txt(982, 340, [沉积], size: 12pt)
  txt(982, 362, [岩石], size: 12pt)

  // 地表出露（渐变椭圆）
  ellipse(420, 97, 132, 58, fill: rgb("#c8b89a"), stroke: st(luma(80), 1.0pt))
  txt(420, 72, [暴露于], size: 11pt)
  txt(420, 96, [地表], size: 11pt)
  txt(420, 120, [（例如露头）], size: 11pt)
  // 生命
  ellipse(795, 26, 56, 26, fill: rgb("#bfe0b8"), stroke: st(rgb("#5a8a50"), 1.0pt))
  txt(795, 26, [生命], size: 11pt)
  // 碎屑与生物碎屑
  ellipse(795, 120, 105, 50, fill: rgb("#f2ede0"), stroke: st(luma(80), 1.0pt))
  txt(795, 102, [碎屑], size: 12pt)
  txt(795, 126, [与生物碎屑], size: 11pt, fill: rgb("#2f7a3a"))
  let gs = ((700, 130, 8, rgb("#b0a090")), (740, 90, 7, rgb("#8a9aaa")), (760, 135, 9, rgb("#c0a080")), (800, 80, 6, rgb("#7a6a5a")), (835, 96, 8, rgb("#8a9a5a")), (860, 140, 8, rgb("#b0a090")), (885, 120, 7, rgb("#7a6a5a")), (740, 160, 7, rgb("#9a8a7a")), (850, 162, 8, rgb("#a89a88")))
  for g in gs { draw.circle(P(g.at(0), g.at(1)), radius: g.at(2) * u, fill: g.at(3), stroke: none) }
  // 溶解元素
  ellipse(700, 190, 96, 46, fill: rgb("#c8c8c8"), stroke: st(luma(80), 1.0pt))
  txt(700, 176, [溶解], size: 11pt)
  txt(700, 200, [元素], size: 11pt)
  // 沉积物
  ellipse(975, 220, 78, 30, fill: rgb("#f2d68a"), stroke: st(luma(80), 1.0pt))
  txt(975, 220, [沉积物], size: 11pt)

  // -------- 箭头与过程标注 --------
  // 抬升（蓝）：喷出岩→地表出露
  carrow(((75, 283), (75, 180), (150, 120), (285, 105)), c-blue, t: 7pt, hs: 30, ang: 6)
  txt(120, 238, [抬升], size: 11pt, fill: c-blue)
  // 抬升（蓝）：变质岩→地表出露
  carrow(((640, 598), (650, 470), (640, 340), (580, 200), (505, 140)), c-blue, t: 7pt, hs: 30, ang: 220)
  txt(620, 360, [抬升], size: 11pt, fill: c-blue)
  // 抬升（蓝）：沉积岩→地表出露
  carrow(((855, 345), (760, 280), (620, 190), (510, 132)), c-blue, t: 7pt, hs: 30, ang: 210)
  txt(635, 244, [抬升], size: 11pt, fill: c-blue)

  // 岩浆喷出/侵入（红）：岩浆→喷出岩交界
  pl(((288, 500), (350, 360), (300, 354), (255, 354)), fill: c-red, stroke: none, close: true)
  // 变质（红）：侵入岩→变质岩
  carrow(((248, 385), (360, 400), (470, 520), (585, 598)), c-red, t: 7pt, hs: 28, ang: 55)
  txt(360, 424, [沉降，], size: 11pt, fill: c-red)
  txt(345, 450, [热与压力], size: 11pt, fill: c-red)
  txt(360, 476, [（变质作用）], size: 10pt, fill: c-red)
  // 变质（红）：岩浆左下→变质岩
  carrow(((298, 598), (360, 610), (410, 610), (470, 635)), c-red, t: 7pt, hs: 26, ang: 18)
  txt(350, 532, [沉降，], size: 11pt, fill: c-red)
  txt(335, 558, [热与压力], size: 11pt, fill: c-red)
  txt(350, 584, [（变质作用）], size: 10pt, fill: c-red)
  // 变质（红）：沉积岩→变质岩
  carrow(((900, 378), (905, 500), (870, 590), (760, 652)), c-red, t: 7pt, hs: 28, ang: 165)
  txt(935, 520, [沉降，], size: 11pt, fill: c-red)
  txt(935, 548, [热与压力], size: 11pt, fill: c-red)
  txt(960, 576, [（变质作用）], size: 10pt, fill: c-red)

  // 熔融（灰）：变质岩→岩浆
  carrow(((480, 670), (390, 660), (330, 620), (318, 590)), c-gray, t: 6pt, hs: 26, ang: 230)
  txt(310, 657, [融化], size: 11pt)
  // 冷却结晶（灰）：岩浆→侵入岩
  carrow(((215, 510), (175, 490), (150, 462), (162, 442)), c-gray, t: 6pt, hs: 26, ang: 80)
  txt(85, 486, [冷却], size: 11pt)
  txt(75, 512, [（结晶）], size: 10pt)

  // 风化侵蚀（金）：出露→碎屑
  carrow(((548, 80), (590, 62), (635, 68), (678, 82)), c-gold, t: 6pt, hs: 24, ang: 25)
  txt(535, 60, [风化与侵蚀], size: 11pt, fill: c-gold)
  // 生命（绿）
  carrow(((760, 45), (745, 55), (735, 66)), c-green, t: 6pt, hs: 20, ang: 120)
  // 搬运沉积（金）：碎屑→沉积物
  carrow(((898, 120), (940, 140), (965, 165), (972, 190)), c-gold, t: 6pt, hs: 24, ang: 75)
  txt(932, 120, [交通], size: 11pt, fill: c-gold)
  txt(930, 142, [与沉积作用], size: 11pt, fill: c-gold)
  // 搬运沉淀（金）：溶解元素→沉积岩
  carrow(((785, 192), (860, 205), (925, 255), (945, 318)), c-gold, t: 6pt, hs: 24, ang: 80)
  txt(748, 242, [交通], size: 11pt, fill: c-gold)
  txt(740, 264, [与降水], size: 11pt, fill: c-gold)
  // 埋藏、压实、胶结（金）：沉积物→沉积岩
  carrow(((978, 248), (985, 278), (990, 292), (995, 318)), c-gold, t: 6pt, hs: 22, ang: 85)
  txt(1000, 265, [埋藏、压实], size: 11pt, fill: c-gold)
  txt(1005, 286, [与胶结作用], size: 11pt, fill: c-gold)
  txt(1018, 310, [（成岩作用）], size: 10pt, fill: c-gold)
})
