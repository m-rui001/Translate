// 图 9.5 Fukazawa 与 Amulet 矿床近端全岩 δ18O 剖面与平面分带
#import "iso_lib.typ": *
#set page(width: 12cm, height: 12cm * 2081 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 2081
#let u = 12cm / W

#let blob(pts, fill, stroke: black, dash: none) = { pg(u, pts, fill: fill, stroke: stroke, sw: 1pt, dash: dash) }

#context canvas({
  bg(u, W, H)
  // (a) 剖面
  frame(u, 50, 20, 960, 500, sw: 1.1pt)
  txt(u, 60, 45, [(a)], size: 16pt, weight: "bold")
  blob(((50, 50), (200, 70), (400, 95), (650, 80), (800, 60), (980, 80), (1010, 160), (1000, 330), (860, 360), (700, 400), (500, 380), (300, 350), (120, 300), (50, 240)), rgb("#f0b0b0"))
  blob(((50, 180), (160, 250), (300, 310), (530, 355), (720, 320), (900, 270), (1000, 200), (1000, 300), (880, 360), (700, 400), (500, 380), (300, 350), (120, 300), (50, 240)), rgb("#e8e8e8"))
  blob(((300, 50), (470, 70), (550, 140), (570, 300), (560, 400), (460, 390), (470, 240), (420, 180), (350, 150)), rgb("#c8c8c8"))
  blob(((620, 55), (760, 50), (800, 130), (760, 250), (650, 300), (620, 170)), rgb("#8c9bd0"))
  blob(((800, 55), (900, 60), (900, 190), (840, 230), (790, 180), (790, 100)), rgb("#c07080"))
  blob(((640, 260), (720, 300), (770, 340), (760, 380), (660, 370), (630, 330)), rgb("#404080"))
  blob(((560, 150), (610, 170), (630, 300), (590, 380), (560, 300)), rgb("#5050a0"))
  // 虚线蚀变边界
  draw.line((150*u, -140*u), (350*u, -130*u), (500*u, -160*u), (650*u, -150*u), (700*u, -190*u), (760*u, -150*u), (820*u, -190*u), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  txt(u, 210, 240, [矿层], size: 12pt)
  txt(u, 650, 285, [矿化带], size: 11pt)
  // 图例
  txt(u, 65, 380, [成矿后英安岩], size: 10pt); rc(u, 60, 390, 18, 16, fill: rgb("#c8c8c8"), stroke: black, sw: 0.7pt)
  txt(u, 170, 380, [蚀变带], size: 11pt)
  for (i, it) in (("Montmorillonite-sericite-chlorite", rgb("#8c9bd0"), "h"), ("Sericite-chlorite", rgb("#c8c8c8"), "d"), ("Montmorillonite", rgb("#e0e0e0"), "g"), ("Zeolite", rgb("#f4f4f4"), "x")).enumerate() {
    let (name, col, pat) = it
    let y = 397 + i * 16
    rc(u, 165, y, 16, 14, fill: col, stroke: black, sw: 0.7pt)
    txt(u, 190, y + 7, name, size: 9pt, anchor: "west")
  }
  txt(u, 70, 330, [全岩 $δ^(18)"O"$ (‰)], size: 10pt)
  for (i, it) in (("> 14.0", rgb("#e8a0a0")), ("8.0 - 14.0", rgb("#f4f4f4")), ("< 8.0", rgb("#8c9bd0"))).enumerate() {
    let (name, col) = it
    rc(u, 60 + i * 105, 345, 14, 14, fill: col, stroke: black, sw: 0.7pt); txt(u, 80 + i * 105, 352, name, size: 8pt, anchor: "west")
  }
  // 比例尺
  ln(u, 820, 455, 980, 455, w: 3pt); txt(u, 880, 470, [100 m], size: 10pt); txt(u, 870, 490, [2000 m], size: 10pt)
  // (b) 曲线
  frame(u, 110, 590, 830, 390, sw: 1.1pt)
  txt(u, 55, 800, [全岩 $δ^(18)"O"$ (‰)], size: 13pt, rot: -90deg, weight: "bold")
  txt(u, 140, 555, [(b)], size: 16pt, weight: "bold")
  for (i, v) in (3.0, 4.0, 5.0, 6.0, 7.0).enumerate() { txt(u, 95, 930 - i * 87, [#v], size: 11pt, anchor: "east"); ln(u, 110, 930 - i * 87, 940, 930 - i * 87, c: rgb("#dddddd"), w: 0.5pt) }
  let p = ((200, 610), (240, 650), (260, 780), (300, 790), (320, 840), (360, 715), (400, 755), (480, 715), (560, 610), (610, 608), (700, 610))
  for i in range(p.len()-1) { ln(u, p.at(i).at(0), p.at(i).at(1), p.at(i+1).at(0), p.at(i+1).at(1), c: black, w: 1.6pt) }
  for (x, y) in ((260, 780), (320, 840), (360, 715), (400, 755), (480, 715), (560, 610)) { dk(u, x, y, 7, fill: black) }
  draw.line((200*u, -610*u), (230*u, -625*u), (240*u, -650*u), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  rc(u, 850, 600, 110, 90, fill: rgb("#c8c8c8"), stroke: black, sw: 0.7pt)
  lines(u, 905, 630, ([推测], [成分], [未蚀变], [安山岩]), size: 9pt, lh: 16)
  lines(u, 200, 900, ([弱蚀变安山岩], [网格裂隙], [斑点岩], [网格裂隙], [弱蚀变安山岩]), size: 9pt, lh: 18)
  // (c) 平面图
  frame(u, 50, 1120, 970, 900, sw: 1.1pt)
  txt(u, 60, 1150, [(c)], size: 16pt, weight: "bold")
  txt(u, 70, 1175, [66,200 mN], size: 10pt); txt(u, 70, 1190, [2800 中段], size: 10pt)
  txt(u, 930, 1180, [66,500 mE], size: 10pt, rot: -90deg)
  // 平面分区色块
  blob(((180, 1230), (420, 1210), (700, 1250), (880, 1330), (900, 1500), (800, 1700), (650, 1870), (430, 1920), (270, 1850), (190, 1650), (170, 1400)), rgb("#f0b0b0"))
  blob(((250, 1450), (500, 1500), (750, 1560), (700, 1650), (500, 1620), (300, 1580)), rgb("#8c9bd0"))
  blob(((240, 1420), (380, 1400), (480, 1460), (430, 1540), (300, 1550), (210, 1500)), rgb("#5a67a8"))
  blob(((560, 1600), (700, 1630), (820, 1750), (800, 1860), (650, 1850), (500, 1760), (480, 1660)), rgb("#c8c8c8"))
  blob(((320, 1240), (640, 1250), (760, 1330), (610, 1390), (420, 1370), (300, 1310)), rgb("#e89090"))
  // 黑色矿体
  for (x, y, rx, ry) in ((470, 1340, 90, 20), (560, 1410, 80, 18), (500, 1580, 60, 20), (700, 1710, 80, 22), (330, 1830, 70, 18)) {
    el(u, x, y, rx, ry, fill: white, stroke: black, sw: 1.2pt)
  }
  // 黑点与断层线
  for i in range(40) { dk(u, 230 + calc.rem(i * 83, 650), 1260 + calc.rem(i * 137, 620), 6, fill: black) }
  draw.line((180*u, -1420*u), (430*u, -1340*u), (660*u, -1500*u), (900*u, -1720*u), stroke: (paint: black, thickness: 2pt))
  draw.line((180*u, -1500*u), (500*u, -1600*u), (730*u, -1780*u), (850*u, -1850*u), stroke: (paint: black, thickness: 2pt))
  // 图例
  rc(u, 120, 1650, 190, 255, fill: white, stroke: black, sw: 0.8pt)
  txt(u, 135, 1670, [全岩 $δ^(18)"O"$ (‰)], size: 10pt)
  for (i, it) in (("> 14.0", rgb("#e89090")), ("13.0 - 14.0", rgb("#f0b0b0")), ("12.0 - 13.0", rgb("#f8f8f8")), ("11.0 - 12.0", rgb("#a8b0d8")), ("< 11.0", rgb("#5a67a8"))).enumerate() {
    let (name, col) = it
    let y = 1690 + i * 38
    rc(u, 135, y, 20, 24, fill: col, stroke: black, sw: 0.7pt); txt(u, 165, y + 12, name, size: 9pt, anchor: "west")
  }
  // 岩性图例
  for (i, it) in (("Graywacke", rgb("#c8c8c8")), ("Diorite", rgb("#e8e8e8")), ("Basalt", rgb("#d8d8d8")), ("Quartz porphyry", rgb("#f0f0f0"))).enumerate() {
    let (name, col) = it
    let y = 1900 + i * 42
    rc(u, 430, y, 26, 26, fill: col, stroke: black, sw: 0.8pt); txt(u, 465, y + 13, name, size: 9pt, anchor: "west")
  }
  for (i, it) in (("Coherent felsic rocks", rgb("#e8e8e8")), ("Mafic-ultramafic rocks", rgb("#b8b8b8"))).enumerate() {
    let (name, col) = it
    let y = 1900 + i * 42
    rc(u, 650, y, 26, 26, fill: col, stroke: black, sw: 0.8pt); txt(u, 685, y + 13, name, size: 9pt, anchor: "west")
  }
  txt(u, 430, 1880, [长英质火山碎屑岩；矿带（黑）；硅质角砾岩（灰）], size: 9pt)
  // 指北针
  ln(u, 90, 1990, 100, 1930, w: 2pt); pg(u, ((90, 1990), (86, 1970), (98, 1960)), fill: black, stroke: black, sw: 1pt)
  txt(u, 110, 1960, [N], size: 11pt)
})
