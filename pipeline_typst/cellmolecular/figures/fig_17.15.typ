// 图 17.15 受体介导的胞吞作用（网格蛋白包被小泡与内体途径）
#import "_kit.typ": *

#fig(1199, 772, (u, P) => {
  let fs(n) = fpt(n, u) * 0.8745
  let red = rgb(235, 20, 20)
  let brown = rgb(150, 90, 20)
  let grn = rgb(0, 130, 20)
  txtl(P(690, 25), ("Receptor-Mediated", "胞吞作用"), size: fs(50), lh: 1.05, weight: "bold")
  // 质膜曲线（左→右）
  let mem = ((20, 145), (140, 145), (260, 130), (300, 115), (430, 110), (560, 128), (700, 120), (830, 160), (900, 205), (980, 230), (1070, 240), (1160, 270))
  poly(mem.map(t => P(t.at(0), t.at(1))), lw: 1.8pt, color: black)
  // 膜上受体（Y 形小柄）
  let rec(x, y, deg) = {
    seg(P(x, y), P(x, y + 18), lw: 1.5pt, color: black)
    seg(P(x, y), P(x - 7, y - 8), lw: 1.5pt, color: black)
    seg(P(x, y), P(x + 7, y - 8), lw: 1.5pt, color: black)
  }
  let recs = ((70, 130), (115, 132), (160, 133), (205, 133), (250, 130), (380, 108), (410, 108), (440, 108), (470, 108), (500, 110), (530, 114), (560, 120), (1000, 232), (1060, 242), (1110, 258))
  for (x, y) in recs { rec(x, y, 0) }
  // 红色配体（圆点）
  let lig = ((75, 40), (205, 35), (390, 20), (530, 20), (580, 60), (320, 95), (350, 95), (380, 98), (410, 98), (440, 98), (470, 98), (500, 98), (130, 110), (145, 112))
  for (x, y) in lig { circ(P(x, y), 9, fill: red) }
  txt(P(155, 62), "受体", size: fs(26), weight: "bold")
  txt(P(345, 55), "配体", size: fs(26), weight: "bold", fill: red)
  // dynamin（绿色椭圆）
  oval(P(292, 112), 24, 9, fill: grn, color: rgb(0, 80, 10), lw: 1pt)
  txt(P(105, 200), "动力蛋白", size: fs(26), weight: "bold", fill: grn, style: "italic")
  seg(P(210, 195), P(280, 125), lw: 1.5pt, color: black)
  // 包被小窝（多边形 + 棕色三角衣）
  let pit(x, y, r) = {
    poly((P(x - r, y - r * 0.6), P(x - r * 0.6, y - r), P(x + r * 0.4, y - r * 1.05), P(x + r, y - r * 0.7), P(x + r * 0.8, y + r * 0.5), P(x, y + r * 0.8), P(x - r * 0.8, y + r * 0.5)), close: true, fill: white, color: black, lw: 2pt)
    for k in range(10) {
      let a = (k * 36) * 1deg
      let px = x + r * 0.92 * calc.cos(a)
      let py = y + r * 0.82 * calc.sin(a)
      let tri = (P(px, py - 8), P(px - 9, py + 6), P(px + 9, py + 6))
      poly(tri, close: true, fill: brown, color: brown, lw: 1pt)
    }
  }
  pit(315, 195, 28)
  txt(P(300, 255), "被膜凹陷", size: fs(26), weight: "bold", style: "italic")
  // 箭头到包被小泡
  arrow(P(370, 190), P(438, 190), lw: 2.5pt, color: black, head: 12)
  // 包被小泡（六边形 + 棕色衣 + 红色配体）
  let ves(x, y, r) = {
    poly((P(x, y - r), P(x + r * 0.9, y - r * 0.5), P(x + r * 0.9, y + r * 0.6), P(x, y + r), P(x - r * 0.9, y + r * 0.6), P(x - r * 0.9, y - r * 0.5)), close: true, fill: white, color: black, lw: 2pt)
    for k in range(6) {
      let a = (k * 60 + 30) * 1deg
      let px = x + r * 0.92 * calc.cos(a)
      let py = y + r * 0.85 * calc.sin(a)
      poly((P(px - 8, py), P(px + 8, py), P(px, py + 5)), close: true, fill: brown, color: brown, lw: 1pt)
    }
    // 内部配体
    for k in range(8) {
      let a = (k * 45) * 1deg
      circ(P(x + 14 * calc.cos(a), y + 14 * calc.sin(a)), 5, fill: red)
    }
  }
  ves(500, 190, 38)
  txtl(P(600, 150), ("包被的", "囊泡"), size: fs(27), lh: 1.05, weight: "bold", style: "italic")
  // 脱包被箭头到脱包被小泡
  arrow(P(520, 240), P(575, 330), lw: 2.5pt, color: black, head: 12)
  // 脱包被小泡
  oval(P(610, 365), 42, 42, fill: white, color: black, lw: 2pt)
  for k in range(8) {
    let a = (k * 45) * 1deg
    circ(P(610 + 18 * calc.cos(a), 365 + 18 * calc.sin(a)), 6, fill: red)
  }
  for k in range(12) {
    let a = (k * 30) * 1deg
    seg(P(610 + 44 * calc.cos(a), 365 + 44 * calc.sin(a)), P(610 + 52 * calc.cos(a), 365 + 52 * calc.sin(a)), lw: 1.5pt, color: black)
  }
  txtl(P(680, 335), ("脱包被的", "囊泡"), size: fs(27), lh: 1.05, weight: "bold", style: "italic")
  // 'uncoating' 弧箭头（脱包被到回收）
  bez((P(575, 360), P(500, 370), P(430, 360), P(375, 330)), lw: 3pt, color: black)
  arrow(P(385, 335), P(370, 328), lw: 3pt, color: black, head: 12)
  txt(P(430, 345), "“去包被”", size: fs(27), weight: "bold")
  // 网格蛋白三角与 adaptin 标签
  let tris = ((310, 300), (345, 320), (300, 340), (370, 330), (390, 305), (330, 355))
  for (x, y) in tris {
    poly((P(x, y - 9), P(x - 9, y + 7), P(x + 9, y + 7)), close: true, fill: brown, color: brown, lw: 1pt)
  }
  txt(P(105, 355), "网格蛋白", size: fs(27), weight: "bold", fill: brown, style: "italic")
  arrow(P(195, 350), P(295, 330), lw: 2pt, color: brown, head: 12)
  txt(P(130, 440), "衔接蛋白", size: fs(27), weight: "bold", style: "italic")
  arrow(P(210, 435), P(360, 385), lw: 2pt, color: black, head: 12)
  // 回收至膜箭头
  bez((P(300, 240), P(245, 230), P(230, 190), P(245, 145)), lw: 3pt, color: black)
  arrow(P(245, 160), P(248, 142), lw: 3pt, color: black, head: 12)
  txtl(P(60, 275), ("循环至", "膜"), size: fs(27), lh: 1.05, weight: "bold", style: "italic")
  // 融合早期内体弧线
  bez((P(560, 405), P(480, 440), P(420, 470), P(390, 515)), lw: 3pt, color: black)
  arrow(P(392, 505), P(385, 530), lw: 3pt, color: black, head: 12)
  txtl(P(420, 445), ("与早期", "内体"), size: fs(27), lh: 1.1, weight: "bold", style: "italic")
  // 早期内体（含失活水解酶的圆）
  oval(P(310, 590), 45, 45, fill: white, color: black, lw: 1.5pt)
  for k in range(8) {
    let a = (k * 45) * 1deg
    circ(P(310 + 22 * calc.cos(a), 590 + 22 * calc.sin(a)), 5, fill: black)
  }
  txtl(P(60, 555), ("早期核内体", "含有不活性的", "水解酶"), size: fs(26), lh: 1.08, weight: "bold", style: "italic", anchor: "left")
  // 分选小泡（晚期内体）
  let send = ((700, 520), (730, 490), (780, 485), (820, 500), (835, 540), (820, 575), (780, 590), (730, 585), (695, 560))
  poly(send.map(t => P(t.at(0), t.at(1))), close: true, fill: rgb(245, 245, 245), color: black, lw: 1.5pt)
  for (x, y) in ((735, 530), (760, 555), (790, 545), (765, 510)) { circ(P(x, y), 6, fill: red) }
  for (x, y) in ((720, 560), (745, 570), (780, 570), (800, 525), (745, 505)) { circ(P(x, y), 5, fill: black) }
  txtl(P(680, 620), ("分选小泡", "（“晚期核内体”）"), size: fs(26), lh: 1.08, weight: "bold", style: "italic")
  // 到溶酶体箭头 + 溶酶体
  bez((P(830, 520), P(880, 490), P(920, 500), P(940, 520)), lw: 3pt, color: black)
  arrow(P(932, 512), P(950, 525), lw: 3pt, color: black, head: 12)
  let lyso = ((1010, 505), (1050, 490), (1105, 500), (1135, 535), (1130, 575), (1100, 600), (1050, 605), (1005, 585), (985, 545))
  poly(lyso.map(t => P(t.at(0), t.at(1))), close: true, fill: rgb(248, 248, 248), color: black, lw: 1.5pt)
  for (x, y) in ((1015, 545), (1050, 525), (1080, 555), (1040, 580), (1095, 585), (1120, 545)) { circ(P(x, y), 6, fill: red) }
  for (x, y) in ((1030, 555), (1070, 530), (1105, 560), (1060, 590)) { circ(P(x, y), 6, fill: rgb(150, 150, 230)) }
  // 溶酶体外散落配体
  for (x, y) in ((1150, 480), (1130, 620), (960, 560), (980, 470)) { circ(P(x, y), 5, fill: red) }
  txt(P(1090, 645), "溶酶体", size: fs(28), weight: "bold", style: "italic")
  txtl(P(985, 670), (
    "水解酶活化",
    "（低 pH 值）、消化、",
    "释放胞吞的",
    "蛋白质",
  ), size: fs(27), lh: 1.12, weight: "bold")
  // 到早期内体/分选小泡的连线
  arrow(P(660, 400), P(700, 480), lw: 3pt, color: black, head: 12)
  seg(P(360, 530), P(690, 555), lw: 3pt, color: black)
  arrow(P(675, 553), P(692, 556), lw: 3pt, color: black, head: 14)
  // 受体回收（右侧膜上）
  let rec_cyc = ((1005, 270), (1025, 260), (1045, 280), (1060, 260), (1080, 290))
  poly(rec_cyc.map(t => P(t.at(0), t.at(1))), lw: 2pt, color: black)
  // 小囊泡到膜循环
  oval(P(1010, 410), 28, 28, fill: white, color: black, lw: 1.5pt)
  seg(P(1005, 430), P(1008, 438), lw: 1.5pt, color: black)
  arrow(P(1038, 385), P(1088, 320), lw: 3pt, color: black, head: 12)
  txtl(P(1050, 405), ("受体", "循环"), size: fs(27), lh: 1.05, weight: "bold", style: "italic")
  // 回收囊泡到脱包被的弧线
  bez((P(990, 425), P(930, 440), P(880, 440), P(850, 420)), lw: 3pt, color: black)
  arrow(P(860, 424), P(845, 418), lw: 3pt, color: black, head: 10)
})
