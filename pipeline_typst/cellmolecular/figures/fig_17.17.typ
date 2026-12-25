// 图 17.17 内膜系统在胞吞与胞吐中的作用
#import "_kit.typ": *

#fig(1159, 861, (u, P) => {
  let fs(n) = fpt(n, u)
  let grn = rgb(0, 130, 20)
  let org = rgb(245, 150, 20)
  txtl(P(580, 25), (
    "内膜系统在以下方面的作用：",
    "胞吞作用和胞吐作用",
  ), size: fs(42), lh: 1.05, weight: "bold")
  // 顶部质膜曲线
  let pm = ((40, 220), (170, 215), (290, 205), (400, 200), (520, 205), (640, 205), (760, 220), (900, 235), (1040, 245), (1130, 255))
  poly(pm.map(t => P(t.at(0), t.at(1))), lw: 1.8pt, color: black)
  txt(P(120, 175), "内吞作用", size: fs(34), weight: "bold")
  txt(P(850, 175), "胞吐作用", size: fs(34), weight: "bold")
  txtl(P(715, 155), ("分泌的", "蛋白质"), size: fs(28), lh: 1.05, weight: "bold", fill: grn)
  // 质膜标签
  txtl(P(1020, 215), ("质", "膜"), size: fs(27), lh: 1.05, weight: "bold", style: "italic")
  seg(P(965, 225), P(1000, 220), lw: 1.5pt, color: black)
  // ---- 顶部左：内吞囊泡形成 ----
  // 凹陷囊泡（小）
  let pit(cx, cy, w, h) = {
    arc(P(cx, cy), w, h, 8, 172, lw: 1.8pt, color: black)
    arc(P(cx, cy - h * 1.4), w, h, 5, 175, lw: 1.8pt, color: black)
  }
  // 简化：用弧线画两个囊泡口袋
  arc(P(330, 232), 55, 45, 15, 165, lw: 1.8pt, color: black)
  arc(P(330, 225), 55, 45, 15, 165, lw: 1.8pt, color: black)
  // 黑色货物点/十字
  for (x, y) in ((300, 270), (330, 285), (360, 275), (315, 300), (345, 300)) { circ(P(x, y), 7, fill: black) }
  // 星形/十字分子
  let crab(x, y) = {
    seg(P(x - 10, y), P(x + 10, y), lw: 3pt, color: black)
    seg(P(x, y - 10), P(x, y + 10), lw: 3pt, color: black)
    seg(P(x - 6, y - 6), P(x + 6, y + 6), lw: 3pt, color: black)
    seg(P(x - 6, y + 6), P(x + 6, y - 6), lw: 3pt, color: black)
  }
  for (x, y) in ((265, 250), (280, 215), (300, 195)) { circ(P(x, y), 6, fill: black) }
  crab(345, 215)
  // 箭头 → 右侧内吞囊泡
  arrow(P(400, 240), P(445, 240), lw: 2pt, color: black, head: 10)
  arc(P(480, 232), 55, 45, 15, 165, lw: 1.8pt, color: black)
  arc(P(480, 225), 55, 45, 15, 165, lw: 1.8pt, color: black)
  for (x, y) in ((465, 280), (490, 275), (510, 290)) { circ(P(x, y), 7, fill: black) }
  crab(470, 260)
  // 向下箭头到内吞囊泡
  arrow(P(520, 300), P(520, 365), lw: 2pt, color: black, head: 10)
  // 内吞囊泡（椭圆，内部黑点+十字）
  oval(P(465, 420), 105, 55, fill: rgb(248, 248, 248), color: black, lw: 1.8pt)
  for (x, y) in ((420, 410), (455, 400), (490, 415), (515, 440), (450, 440), (480, 445)) { circ(P(x, y), 7, fill: black) }
  crab(445, 430)
  crab(480, 425)
  txtl(P(430, 490), ("内吞的", "囊泡"), size: fs(28), lh: 1.1, weight: "bold")
  // ---- 左中：溶酶体形成 / 融合 ----
  circ(P(185, 360), 35, fill: org, stroke: (paint: rgb(200, 100, 10), thickness: 1.5pt))
  txtl(P(145, 295), ("溶酶体", "形成"), size: fs(27), lh: 1.05, weight: "bold")
  txt(P(270, 360), "融合", size: fs(28), weight: "bold")
  // 弯曲箭头（溶酶体 + 内吞囊泡 → 消化囊泡）
  arrow(P(215, 380), P(270, 440), lw: 2pt, color: black, head: 10)
  bez((P(360, 450), P(340, 470), P(310, 460), P(280, 445)), lw: 2pt, color: black)
  // 黄色消化囊泡
  circ(P(265, 550), 75, fill: rgb(250, 240, 90), stroke: (paint: rgb(200, 180, 20), thickness: 1.5pt))
  for (x, y) in ((245, 530), (275, 540), (290, 560), (250, 565), (270, 575), (300, 540), (230, 560)) { circ(P(x, y), 6, fill: black) }
  crab(260, 550)
  // 消化释放的小碎片
  for (x, y) in ((360, 535), (385, 555), (400, 520), (420, 560), (440, 540), (450, 580), (395, 585), (370, 575)) {
    circ(P(x, y), 6, fill: black)
  }
  crab(430, 520)
  txtl(P(300, 650), ("消化，", "释放"), size: fs(28), lh: 1.1, weight: "bold")
  // 左侧回收到膜的箭头（溶酶体形成/水解酶）
  bez((P(185, 400), P(165, 500), P(130, 640), P(175, 710)), lw: 2.5pt, color: black)
  seg(P(175, 710), P(260, 735), lw: 2.5pt, color: black)
  arrow(P(175, 410), P(182, 400), lw: 2.5pt, color: black, head: 10)
  // ---- 右侧：分泌途径 ----
  // 顶部胞吐融合囊泡
  arc(P(715, 232), 55, 45, 15, 165, lw: 1.8pt, color: black)
  arc(P(715, 225), 55, 45, 15, 165, lw: 1.8pt, color: black)
  for (x, y) in ((690, 250), (720, 245), (700, 275), (735, 270), (750, 255), (685, 270), (715, 290)) { circ(P(x, y), 8, fill: grn) }
  // 分泌小泡（大小圆圈，内含绿点）
  let vgrn(x, y, r, n) = {
    circ(P(x, y), r, fill: white, stroke: (paint: black, thickness: 1.5pt))
    for k in range(n) {
      let a = (k * 60) * 1deg
      circ(P(x + r * 0.5 * calc.cos(a), y + r * 0.5 * calc.sin(a)), r * 0.2, fill: grn)
    }
  }
  vgrn(855, 430, 55, 6)
  vgrn(775, 400, 28, 3)
  vgrn(755, 470, 28, 3)
  txtl(P(940, 355), ("分泌", "囊泡"), size: fs(28), lh: 1.08, weight: "bold")
  // 分泌小泡到膜的箭头
  bez((P(880, 380), P(880, 340), P(830, 310), P(790, 290)), lw: 2.5pt, color: black)
  arrow(P(800, 295), P(785, 288), lw: 2.5pt, color: black, head: 10)
  // 高尔基体（堆叠囊泡）
  let golgi = ((660, 560), (700, 540), (760, 530), (820, 535), (860, 555), (830, 580), (770, 590), (700, 585))
  poly(golgi.map(t => P(t.at(0), t.at(1))), close: true, fill: rgb(250, 250, 250), color: black, lw: 1.8pt)
  // 内部小囊泡（绿点 + 橙点）
  for (x, y) in ((760, 555), (790, 565), (745, 570)) { circ(P(x, y), 8, fill: org) }
  for (x, y) in ((700, 555), (810, 560)) { circ(P(x, y), 8, fill: grn) }
  txtl(P(810, 505), ("高尔基体", "囊泡"), size: fs(28), lh: 1.05, weight: "bold")
  txt(P(647, 580), "反式", size: fs(28), weight: "bold")
  txt(P(790, 610), "顺式", size: fs(28), weight: "bold")
  // 高尔基到分泌小泡箭头
  bez((P(790, 535), P(810, 505), P(820, 480), P(840, 460)), lw: 2pt, color: black)
  arrow(P(830, 470), P(845, 455), lw: 2pt, color: black, head: 10)
  // 过渡小泡（transition vesicles）
  let tv = ((870, 610), (905, 580), (940, 565), (980, 560), (1020, 555))
  for (x, y) in tv {
    circ(P(x, y), 14, fill: white, stroke: (paint: black, thickness: 1.5pt))
    circ(P(x, y), 6, fill: grn)
  }
  txtl(P(900, 610), ("过渡", "囊泡"), size: fs(26), lh: 1.05, weight: "bold")
  // RER（粗面内质网弧线带核糖体）
  arc(P(1060, 820), 170, 160, 195, 320, lw: 2pt, color: black)
  arc(P(1045, 805), 130, 120, 200, 315, lw: 2pt, color: black)
  for k in range(14) {
    let a = (205 + k * 8) * 1deg
    let x = 1060 + 172 * calc.cos(a)
    let y = 820 - 162 * calc.sin(a)
    circ(P(x, y), 4, fill: black)
  }
  txt(P(1100, 590), "RER", size: fs(32), weight: "bold")
  txt(P(990, 725), "细胞核", size: fs(34), weight: "bold")
  // 核
  oval(P(1020, 780), 120, 80, fill: rgb(248, 248, 248), color: black, lw: 1.8pt)
  // 高尔基 → RER 箭头
  arrow(P(950, 590), P(900, 570), lw: 2pt, color: black, head: 10)
  // 水解酶（橙色小泡从高尔基出芽到左）
  for (x, y) in ((560, 640), (540, 680), (670, 650)) { circ(P(x, y), 20, fill: org, stroke: (paint: rgb(200, 100, 10), thickness: 1.2pt)) }
  txt(P(540, 725), "例如，水解", size: fs(30), weight: "bold")
  bez((P(650, 650), P(600, 640), P(580, 640), P(575, 640)), lw: 2pt, color: black)
  arrow(P(595, 642), P(575, 640), lw: 2pt, color: black, head: 10)
  bez((P(520, 640), P(520, 610), P(600, 600), P(670, 600)), lw: 2pt, color: black)
  arrow(P(655, 598), P(675, 600), lw: 2pt, color: black, head: 10)
})
