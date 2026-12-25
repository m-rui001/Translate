// =====================================================================
// 图 3.36 —— 应激刺激—p53—线粒体凋亡通路
// 原图：pipeline_typst/radiobiology/figures/fig_3.36.png（1248×636 px）
// 左框：氧化应激、辐射、缺氧、营养匮乏、核苷酸耗竭、端粒损耗等刺激；
// 中部：p53（紫色六边形）激活；右侧细胞核内 p53 转录激活 BH3-only 蛋白、
// 抑制抗凋亡 Bcl-2 家族，直接激活 Bax/Bak → MOMP → 细胞色素 c 释放 →
// APAF-1 凋亡体 → Effector caspases → 凋亡。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 636 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(100, 55, 135)
#let c-orange = rgb(225, 150, 40)
#let c-green = rgb(110, 170, 90)
#let c-blue = rgb(115, 155, 200)

// 紫色六边形
#let hexagon(cx, cy, r, txt) = {
  let pts = ()
  for i in range(6) {
    let a = (60 * i - 30) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, fill: c-purp, stroke: none, close: true)
  draw.content(P(cx, cy), text(size: 10pt, fill: white, weight: "bold")[#txt], anchor: "center")
}
// 橙色细框文字框
#let obox(x0, y0, x1, y1, txt, size: 8.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt + c-orange)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size)[#txt], anchor: "center")
}
// 绿色细框文字框
#let gbox(x0, y0, x1, y1, txt, size: 8.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt + c-green)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size)[#txt], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 636), fill: white, stroke: none)

  // ================= 左侧：应激刺激 =================
  // 顶部虚线标签框
  draw.rect(P(115, 68), P(465, 96), fill: rgb(240, 238, 245), stroke: (paint: rgb(120, 100, 150), thickness: 1pt, dash: "dashed"))
  draw.content(P(290, 82), text(size: 10pt, weight: "bold")[应激/刺激], anchor: "center")
  // 圆角主框（左侧部分开口）
  draw.line(P(115, 108), P(115, 108), stroke: none)
  draw.line(P(120, 100), P(560, 100), P(560, 540), P(120, 540), stroke: 1pt + rgb(70, 70, 70))

  // 氧化应激：灰色细胞 + ROS 橙色三角
  draw.circle(P(290, 175), radius: 30 * u, fill: rgb(200, 200, 200), stroke: rgb(160, 160, 160) + 0.8pt)
  draw.line(P(285, 150), P(308, 128), P(308, 172), fill: rgb(245, 180, 60), stroke: none, close: true)
  draw.content(P(300, 152), text(size: 7pt)[ROS], anchor: "center")
  for i in range(9) {
    draw.circle(P(272 + calc.rem(i * 17, 36), 170 + calc.rem(i * 13, 30)), radius: 2.5 * u, fill: rgb(250, 210, 80), stroke: none)
  }
  draw.content(P(338, 168), text(size: 10pt)[氧化应激], anchor: "mid-west")
  draw.line(P(210, 180), P(255, 180), stroke: 1pt + black)

  // 辐射暴露：橙色波浪箭头
  for k in range(4) {
    let pts = ()
    for i in range(9) {
      let t = i / 8
      pts.push(P(72 + k * 12 + t * 34, 188 + t * 46 + 4 * calc.sin(t * 4 * calc.pi)))
    }
    draw.line(..pts, stroke: 1.4pt + c-orange)
    draw.line(P(106 + k * 12, 234), P(100 + k * 12, 225), stroke: 1.4pt + c-orange)
    draw.line(P(106 + k * 12, 234), P(112 + k * 12, 224), stroke: 1.4pt + c-orange)
  }
  draw.content(P(140, 235), text(size: 10pt, fill: c-orange)[辐射暴露], anchor: "mid-west")

  // 缺氧：灰色细胞 + O2 三角
  draw.circle(P(75, 295), radius: 26 * u, fill: rgb(190, 190, 190), stroke: rgb(150, 150, 150) + 0.8pt)
  draw.line(P(78, 270), P(102, 288), P(80, 308), fill: rgb(245, 180, 60), stroke: none, close: true)
  draw.content(P(90, 295), text(size: 7pt)[O₂], anchor: "center")
  draw.content(P(140, 298), text(size: 10pt, fill: c-orange)[缺氧], anchor: "mid-west")

  // 营养匮乏（左下列表）
  for (i, t) in ([脂质], [蛋白质], [氨基酸], [维生素], [碳水化合物]).enumerate() {
    draw.content(P(15, 340 + i * 18), text(size: 9pt)[#t], anchor: "mid-west")
  }
  draw.content(P(118, 352), text(size: 10pt, fill: c-orange)[营养匮乏], anchor: "mid-west")

  // 核苷酸耗竭：彩色方块 C G T A U
  let nuke = (("C", 290, 320, rgb(220, 130, 120)), ("G", 320, 312, rgb(150, 190, 130)),
    ("T", 345, 312, rgb(120, 190, 160)), ("A", 315, 350, rgb(90, 140, 200)), ("U", 290, 360, rgb(235, 160, 180)))
  for (ch, x, y, col) in nuke {
    draw.rect(P(x, y), P(x + 24, y + 24), fill: col, stroke: none, radius: 2pt)
    draw.content(P(x + 12, y + 12), text(size: 10pt, fill: white, weight: "bold")[#ch], anchor: "center")
  }
  draw.line(P(350, 342), P(365, 342), stroke: (paint: black, thickness: 1pt, dash: "dotted"))
  draw.content(P(385, 338), text(size: 10pt)[核苷酸], anchor: "mid-west")
  draw.content(P(385, 356), text(size: 10pt)[耗竭], anchor: "mid-west")

  // 端粒损耗：两条染色单体 + 橙色端粒
  for (dx, ang) in ((-12, -15deg), (12, 15deg)) {
    draw.line(P(285 + dx, 440), P(310 + dx + dx * 0.3, 480), P(285 + dx, 500), stroke: 4pt + rgb(150, 150, 150), line-cap: "round")
  }
  draw.rect(P(266, 436), P(280, 446), fill: c-orange, stroke: none, radius: 2pt)
  draw.rect(P(288, 436), P(302, 446), fill: c-orange, stroke: none, radius: 2pt)
  draw.rect(P(266, 494), P(280, 504), fill: c-orange, stroke: none, radius: 2pt)
  draw.rect(P(288, 494), P(302, 504), fill: c-orange, stroke: none, radius: 2pt)
  draw.content(P(348, 455), text(size: 10pt)[端粒损耗], anchor: "mid-west")
  draw.line(P(200, 460), P(160, 460), stroke: 1pt + black)

  // 括号与箭头 → P53
  draw.line(P(520, 85), P(560, 85), P(560, 540), P(520, 540), stroke: 1pt + rgb(70, 70, 70))
  draw.content(P(540, 312), rotate(-90deg, reflow: true, text(size: 9pt)[应激/刺激]), anchor: "center")
  draw.line(P(562, 332), P(600, 332), stroke: 2pt + rgb(180, 180, 180))
  draw.line(P(600, 332), P(590, 326), stroke: 2pt + rgb(180, 180, 180))
  draw.line(P(600, 332), P(590, 338), stroke: 2pt + rgb(180, 180, 180))
  hexagon(630, 334, 34, [P53])

  // ================= 右侧：细胞核与 p53 通路 =================
  draw.circle(P(980, 255), radius: 230 * u, fill: rgb(240, 238, 246), stroke: rgb(190, 185, 210) + 1.5pt)
  // 核内 DNA 螺旋
  for ph in (0deg, 180deg) {
    let pts = ()
    for i in range(61) {
      let t = i / 60
      pts.push(P(740 + t * 400, 150 + 12 * calc.sin(t * 7 * calc.pi * 1deg + ph)))
    }
    draw.line(..pts, stroke: 1.8pt + rgb(110, 110, 110))
  }
  // P53 六边形 + 磷酸化 P
  hexagon(890, 120, 28, [P53])
  draw.circle(P(925, 140), radius: 10 * u, fill: c-orange, stroke: none)
  draw.content(P(925, 140), text(size: 8pt, fill: white, weight: "bold")[P], anchor: "center")
  // 引线：外源 P53 → 核内 P53
  draw.line(P(662, 320), P(800, 180), P(860, 140), stroke: 1.2pt + black)
  draw.line(P(860, 140), P(848, 139), stroke: 1.2pt + black)
  draw.line(P(860, 140), P(852, 150), stroke: 1.2pt + black)

  // 绿色框：转录激活 BH3-only 蛋白
  gbox(870, 25, 1090, 65, [转录激活\\BH3-only 蛋白], size: 9pt)
  draw.line(P(905, 70), P(905, 120), stroke: 1.5pt + c-green)
  draw.line(P(905, 120), P(900, 110), stroke: 1.5pt + c-green)
  draw.line(P(905, 120), P(910, 110), stroke: 1.5pt + c-green)
  draw.content(P(980, 88), text(size: 9pt, weight: "bold")[促凋亡基因], anchor: "center")
  draw.content(P(980, 108), text(size: 9pt)[(PUMA, NOXA, BAD, CHOP)], anchor: "center")
  // T 形抑制线
  draw.line(P(950, 150), P(950, 200), stroke: 1.5pt + black)
  draw.line(P(920, 200), P(980, 200), stroke: 1.5pt + black)

  // 橙色框：抑制抗存活 Bcl-2 家族
  obox(900, 210, 1100, 250, [抑制促存活\\Bcl-2 家族成员], size: 9pt)
  draw.content(P(980, 276), text(size: 9pt, weight: "bold")[抗存活基因], anchor: "center")
  draw.content(P(980, 296), text(size: 9pt)[(BCL-2, BCL-XL, MCL-1)], anchor: "center")
  // T 形抑制线
  draw.line(P(990, 300), P(990, 322), stroke: 1.5pt + black)
  draw.line(P(960, 322), P(1020, 322), stroke: 1.5pt + black)
  // 橙色框：去抑制凋亡效应因子
  obox(940, 330, 1130, 368, [解除对凋亡\\效应因子的抑制], size: 9pt)
  draw.content(P(1010, 396), text(size: 9pt, weight: "bold")[促凋亡效应因子], anchor: "center")
  draw.content(P(1010, 416), text(size: 9pt)[(BAX, BAK)], anchor: "center")

  // 绿色弧线：直接激活
  draw.line(P(920, 130), P(870, 210), P(880, 320), P(960, 385), stroke: 1.5pt + c-green)
  draw.line(P(960, 385), P(952, 374), stroke: 1.5pt + c-green)
  draw.line(P(960, 385), P(950, 380), stroke: 1.5pt + c-green)
  // 斜置橙色框 “Direct activation”
  draw.rect(P(820, 250), P(870, 360), fill: white, stroke: 1.2pt + c-orange, radius: 8pt)
  draw.content(P(845, 305), rotate(-68deg, reflow: true, text(size: 9pt)[直接激活]), anchor: "center")

  // 虚线：Pro-apoptotic effectors → 线粒体 (BAX/BAK) oligomerization
  draw.line(P(980, 430), P(820, 455), P(760, 480), stroke: (paint: rgb(90, 90, 90), thickness: 1.2pt, dash: "dashed"))
  draw.line(P(760, 480), P(772, 474), stroke: 1.2pt + rgb(90, 90, 90))
  draw.line(P(760, 480), P(770, 487), stroke: 1.2pt + rgb(90, 90, 90))

  // 线粒体（底部）
  draw.circle(P(740, 522), radius: (78 * u, 46 * u), fill: rgb(250, 238, 205), stroke: rgb(200, 150, 60) + 2pt)
  let cr = ()
  for i in range(31) {
    let t = i / 30
    cr.push(P(675 + t * 130, 522 + 26 * calc.sin(t * 6 * calc.pi)))
  }
  draw.line(..cr, stroke: 1.8pt + rgb(190, 140, 60))
  // MOMP 标签
  draw.rect(P(700, 470), P(752, 496), fill: rgb(248, 225, 215), stroke: none, radius: 3pt)
  draw.content(P(726, 483), rotate(-30deg, reflow: true, text(size: 8pt)[MOMP]), anchor: "center")
  draw.content(P(800, 465), text(size: 8pt)[(BAX/BAK)], anchor: "center")
  draw.content(P(800, 480), text(size: 8pt)[寡聚化], anchor: "center")
  // 细胞色素 c 蓝点
  for i in range(12) {
    draw.circle(P(790 + calc.rem(i * 23, 110), 505 + calc.rem(i * 31, 60)), radius: 5 * u, fill: rgb(110, 120, 190), stroke: none)
  }

  // 右侧底部流程框
  obox(860, 492, 1070, 528, [细胞色素 c 释放], size: 10pt)
  draw.line(P(965, 530), P(965, 545), stroke: 1.2pt + black)
  draw.line(P(965, 545), P(960, 537), stroke: 1.2pt + black)
  draw.line(P(965, 545), P(970, 537), stroke: 1.2pt + black)
  obox(865, 548, 1075, 600, [APAF-1\\凋亡体形成], size: 10pt)
  draw.line(P(965, 602), P(965, 614), stroke: 1.2pt + black)
  draw.line(P(965, 614), P(960, 606), stroke: 1.2pt + black)
  draw.line(P(965, 614), P(970, 606), stroke: 1.2pt + black)
  obox(860, 616, 1075, 648, [效应 Caspase], size: 10pt)

  // 左下：APOPTOSIS 紫色胶囊 + 漏斗
  draw.rect(P(615, 612), P(845, 646), fill: c-purp, stroke: none, radius: 16pt)
  draw.content(P(730, 629), text(size: 11pt, fill: white, weight: "bold")[细胞凋亡], anchor: "center")
  draw.line(P(845, 610), P(880, 648), P(845, 648), fill: rgb(235, 230, 245), stroke: none, close: true)
})
