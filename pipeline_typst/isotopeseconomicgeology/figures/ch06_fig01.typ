// 图 6.1 主要陆地储层 U、Th、Pb 浓度及比值变化
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 1071 / 1229, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1229
#let H = 1071
#let u = 13cm / W

#context canvas({
  bg(u, W, H)
  // 储层底图：Core, Mantle, Crust, Lower/Middle/Upper
  let bands = ((40, 265, rgb("#e8e8e8")), (305, 750, rgb("#d7def0")), (850, 870, rgb("#c9a0a0")),
    (885, 1000, rgb("#f4d0d0")), (1000, 1100, rgb("#f4d0d0")), (1100, 1185, rgb("#f4d0d0")))
  for (x, w, c) in bands { rc(u, x, 20, w, 800, fill: c, stroke: none) }
  ln(u, 865, 20, 865, 820, c: rgb("#8b1a1a"), w: 5pt)
  txt(u, 150, 10, [核], size: 11pt); txt(u, 520, 10, [地幔], size: 11pt); txt(u, 820, 10, [地壳], size: 11pt)
  txt(u, 1040, 8, [大陆地壳], size: 11pt)
  txt(u, 940, 28, [下部], size: 10pt); txt(u, 1030, 28, [中部], size: 10pt); txt(u, 1130, 28, [上部], size: 10pt)
  // 四个子图框
  let yy = (45, 200, 340, 480)
  let hh = (140, 125, 125, 335)
  for i in range(4) { frame(u, 40, yy.at(i), 1140, hh.at(i), sw: 1pt) }
  // 右轴标签
  txt(u, 1195, 115, [Th/U], size: 11pt, rot: -90deg)
  txt(u, 1195, 265, [Th/Pb], size: 11pt, rot: -90deg)
  txt(u, 1195, 405, [U/Pb], size: 11pt, rot: -90deg)
  txt(u, 1195, 665, [浓度 (ppm)], size: 11pt, rot: -90deg)
  for (label, y) in (("8", 55), ("0", 180), ("1.0", 205), ("0.0", 320), ("0.2", 345), ("0.0", 460), ("10²", 490), ("10¹", 560), ("10⁰", 635), ("10⁻¹", 700), ("10⁻²", 780), ("10⁻³", 830)) {
    txt(u, 1175, y, label, size: 8pt, anchor: "west")
  }
  txt(u, 600, 870, [累积质量 (%)], size: 13pt)
  for (v, x) in (("0", 50), ("20", 260), ("40", 490), ("60", 710), ("80", 920), ("100", 1150)) {
    txt(u, x, 850, v, size: 10pt)
  }
  // 子图 1：Th/U 六边形
  let hex(x, y, fill) = { pg(u, ((x - 12, y), (x - 6, y - 11), (x + 6, y - 11), (x + 12, y), (x + 6, y + 11), (x - 6, y + 11)), fill: fill, stroke: black, sw: 0.8pt) }
  for (x, y) in ((30, 118), (570, 115), (840, 130), (875, 118), (920, 115), (1000, 120), (1115, 130)) { hex(x, y, rgb("#3fa36b")) }
  ln(u, 570, 115, 840, 130, c: black, w: 0.7pt); ln(u, 920, 115, 1000, 120, c: black, w: 0.7pt)
  // 子图 2：Th/Pb 菱形
  let dia(x, y, fill) = { pg(u, ((x, y - 14), (x + 14, y), (x, y + 14), (x - 14, y)), fill: fill, stroke: black, sw: 0.8pt) }
  for (x, y) in ((30, 250), (570, 250), (840, 250), (875, 250), (920, 245), (1000, 240), (1115, 230)) { dia(x, y, rgb("#e08a30")) }
  ln(u, 570, 250, 840, 250, c: black, w: 0.7pt); ln(u, 920, 245, 1000, 240, c: black, w: 0.7pt); ln(u, 1000, 240, 1115, 230, c: black, w: 0.7pt)
  // 子图 3：U/Pb 方块
  let sq(x, y, fill) = { rc(u, x - 11, y - 11, 22, 22, fill: fill, stroke: black, sw: 0.8pt) }
  for (x, y) in ((30, 395), (240, 435), (570, 360), (840, 345), (875, 355), (920, 430), (1000, 410), (1115, 355)) { sq(x, y, rgb("#3a55a8")) }
  ln(u, 240, 435, 570, 360, c: black, w: 0.7pt); ln(u, 570, 360, 840, 345, c: black, w: 0.7pt); ln(u, 920, 430, 1000, 410, c: black, w: 0.7pt); ln(u, 1000, 410, 1115, 355, c: black, w: 0.7pt)
  // 子图 4：Pb、Th、U 浓度折线（对数轴）
  let conc = (rgb("#3a55a8"), rgb("#d9483b"), rgb("#e8d84a"))
  let series = (
    ((30, 590), (240, 560), (570, 580), (840, 500), (875, 515), (920, 505), (1000, 430), (1115, 415)),
    ((30, 650), (570, 640), (840, 550), (920, 590), (1000, 515), (1115, 450)),
    ((30, 700), (240, 735), (570, 690), (840, 640), (920, 650), (1000, 585), (1115, 535)),
  )
  for (i, ser) in series.enumerate() {
    for j in range(ser.len() - 1) { ln(u, ser.at(j).at(0), ser.at(j).at(1), ser.at(j+1).at(0), ser.at(j+1).at(1), c: black, w: 0.7pt) }
    for (x, y) in ser { dk(u, x, y, 11, fill: conc.at(i), stroke: black, sw: 0.8pt) }
  }
  txt(u, 165, 605, [Pb], size: 13pt); txt(u, 550, 670, [Th], size: 13pt); txt(u, 160, 790, [U], size: 13pt)
  txt(u, 1100, 500, [Pb], size: 12pt); txt(u, 1120, 455, [Th], size: 12pt); txt(u, 1100, 555, [U], size: 12pt)
  txt(u, 20, 860, [全岩], size: 10pt); txt(u, 20, 878, [地球], size: 10pt)
  txt(u, 880, 860, [大陆], size: 10pt); txt(u, 880, 878, [地壳], size: 10pt)
})
