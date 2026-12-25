// 图 8.7 硫、碳、硼储层同位素分布
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 1444 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 1444
#let u = 13cm / W

// 分布峰：在基线 base_y 上画对称平滑山峰，中心和半宽以像素计
#let hill(cx, half, base_y, rise) = {
  let pts = ((cx - half, base_y), (cx - half * 0.72, base_y - rise * 0.30), (cx - half * 0.40, base_y - rise * 0.82),
    (cx, base_y - rise), (cx + half * 0.40, base_y - rise * 0.82), (cx + half * 0.72, base_y - rise * 0.30), (cx + half, base_y))
  pg(u, pts, fill: black, stroke: black, sw: 0.6pt)
}
#let tri(cx, base_y, half, rise) = {
  pg(u, ((cx - half, base_y), (cx, base_y - rise), (cx + half, base_y)), fill: black, stroke: black, sw: 0.6pt)
}
#let seg(x1, x2, y) = ln(u, x1, y, x2, y, w: 1pt)

#context canvas({
  bg(u, W, H)

  // ==================== A：硫 ====================
  frame(u, 45, 65, 995, 280, sw: 1pt)
  txt(u, 540, 14, [$δ^(34)"S"$ (‰)], size: 15pt)
  for (x, t) in ((45, "-50"), (540, "0"), (1035, "50")) { txt(u, x, 47, t, size: 12pt) }
  for x in range(1, 10) { ln(u, 45 + x * 99.5, 65, 45 + x * 99.5, 74, w: 0.7pt) }
  txt(u, 70, 150, [A], size: 22pt, weight: "bold")
  // 陨石
  hill(548, 14, 148, 40)
  txt(u, 570, 130, [陨石], size: 10.5pt, anchor: "west")
  // 岩浆硫化物
  seg(340, 890, 190)
  hill(560, 120, 190, 24)
  txt(u, 700, 152, [岩浆硫化物], size: 10.5pt, anchor: "west")
  // 沉积硫化物
  seg(35, 740, 268)
  hill(390, 330, 268, 22)
  txt(u, 40, 212, [沉积硫化物], size: 10.5pt, anchor: "west")
  // 海水和蒸发硫酸盐
  seg(645, 835, 305)
  txt(u, 235, 316, [海水和蒸发硫酸盐], size: 10.5pt, anchor: "west")

  // ==================== B：碳 ====================
  frame(u, 35, 500, 1000, 380, sw: 1pt)
  txt(u, 540, 436, [$δ^(13)"C"$ (‰)], size: 15pt)
  for (x, t) in ((35, "-40"), (235, "-30"), (435, "-20"), (635, "-10"), (835, "0"), (1025, "10")) {
    ln(u, x, 500, x, 509, w: 0.7pt); txt(u, x, 482, t, size: 12pt)
  }
  txt(u, 70, 850, [B], size: 22pt, weight: "bold")
  // 陨石
  seg(115, 1035, 552)
  hill(730, 110, 552, 18)
  txt(u, 150, 550, [陨石], size: 10.5pt, anchor: "west")
  // 大气、海洋
  tri(672, 578, 16, 20)
  txt(u, 696, 572, [大气], size: 10.5pt, anchor: "west")
  tri(815, 612, 22, 20)
  txt(u, 846, 608, [海洋], size: 10.5pt, anchor: "west")
  // 海相灰岩
  seg(765, 900, 631)
  hill(842, 62, 631, 18)
  txt(u, 580, 630, [海相灰岩], size: 10.5pt, anchor: "east")
  // 淡水灰岩
  seg(660, 790, 680)
  hill(720, 45, 680, 16)
  txt(u, 640, 676, [淡水灰岩], size: 10.5pt, anchor: "east")
  // 沉积岩和变质岩中的还原碳
  seg(115, 820, 738)
  hill(310, 195, 738, 20)
  txt(u, 115, 700, [沉积岩和变质岩中的还原碳], size: 10.5pt, anchor: "west")
  // 还原碳 / 碳酸盐岩
  seg(145, 900, 802)
  hill(430, 130, 802, 16)
  hill(760, 130, 802, 16)
  txt(u, 330, 786, [还原碳], size: 10.5pt, anchor: "east")
  txt(u, 660, 786, [碳酸盐岩], size: 10.5pt, anchor: "east")
  // 碳酸岩和金刚石
  seg(650, 810, 862)
  hill(745, 45, 862, 15)
  lines(u, 640, 838, ([碳酸岩和], [金刚石]), size: 10.5pt, lh: 15, anchor: "east")
  lines(u, 895, 790, ([常见], [火成岩]), size: 10.5pt, lh: 15, anchor: "west")

  // ==================== C：硼 ====================
  frame(u, 45, 1010, 995, 400, sw: 1pt)
  txt(u, 540, 948, [$δ^(11)"B"$ (‰)], size: 15pt)
  for (x, t) in ((45, "-20"), (211, "-10"), (378, "0"), (544, "10"), (710, "20"), (877, "30"), (1040, "40")) {
    ln(u, x, 1010, x, 1019, w: 0.7pt); txt(u, x, 992, t, size: 12pt)
  }
  txt(u, 65, 1380, [C], size: 22pt, weight: "bold")
  // 远洋沉积物
  seg(135, 445, 1088)
  hill(355, 55, 1088, 18)
  txt(u, 455, 1084, [远洋沉积物], size: 10.5pt, anchor: "west")
  // 海相灰岩和蒸发岩
  seg(75, 890, 1128)
  hill(620, 215, 1128, 22)
  txt(u, 75, 1112, [海相灰岩和蒸发岩], size: 10.5pt, anchor: "west")
  // 陆相蒸发岩
  seg(40, 425, 1170)
  txt(u, 45, 1146, [陆相蒸发岩], size: 10.5pt, anchor: "west")
  // 蛇纹岩
  seg(460, 1040, 1225)
  hill(600, 90, 1225, 20)
  hill(950, 55, 1225, 12)
  txt(u, 710, 1180, [蛇纹岩], size: 10.5pt, anchor: "west")
  // 陆相变质沉积岩
  seg(95, 410, 1250)
  hill(195, 55, 1250, 18)
  txt(u, 425, 1246, [陆相变质沉积岩], size: 10.5pt, anchor: "west")
  // S 型花岗岩和伟晶岩
  seg(75, 350, 1297)
  hill(165, 52, 1297, 17)
  txt(u, 360, 1293, [S 型花岗岩和伟晶岩], size: 10.5pt, anchor: "west")
  // I 型花岗岩
  seg(165, 560, 1345)
  hill(330, 52, 1345, 17)
  txt(u, 570, 1341, [I 型花岗岩], size: 10.5pt, anchor: "west")
  // 蚀变洋壳
  seg(275, 700, 1375)
  hill(385, 55, 1375, 17)
  txt(u, 710, 1371, [蚀变洋壳], size: 10.5pt, anchor: "west")
  // MORB 与海水
  tri(255, 1410, 16, 20)
  txt(u, 140, 1402, [MORB], size: 10.5pt, anchor: "west")
  tri(1017, 1410, 16, 20)
  txt(u, 995, 1402, [海水], size: 10.5pt, anchor: "east")
})
