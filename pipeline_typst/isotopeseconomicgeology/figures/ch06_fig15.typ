// 图 6.15 Restigouche 矿床及周围地表水/地下水的 206Pb/204Pb 与 Pb 浓度
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 953 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 953
#let u = 14cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 95, 25, 930, 830, sw: 1.2pt)
  txt(u, 48, 440, [$""^(206)"Pb"$/$""^(204)"Pb"$], size: 14pt, rot: -90deg, weight: "bold")
  txt(u, 560, 900, [Pb (ppm)], size: 15pt, weight: "bold")
  for (v, y) in ((15.4, 840), (16.0, 680), (16.5, 540), (17.0, 405), (17.5, 270), (18.0, 135), (18.5, 80), (20.0, 45), (20.5, 30)) {
    ln(u, 86, y, 104, y, w: 1pt); txt(u, 72, y, [#v], size: 10pt, anchor: "east")
  }
  // x 对数 10^-4 ... 10^2
  for (v, x) in ((10, 100), (100, 280), (1000, 450), (10000, 610), (100000, 760), (1000000, 900), (10000000, 990)) {
    ln(u, x, 845, x, 832, w: 1pt)
  }
  txt(u, 100, 870, [10^-4], size: 11pt); txt(u, 280, 870, [10^-3], size: 11pt); txt(u, 450, 870, [10^-2], size: 11pt)
  txt(u, 610, 870, [10^-1], size: 11pt); txt(u, 760, 870, [10^0], size: 11pt); txt(u, 900, 870, [10^1], size: 11pt); txt(u, 990, 870, [10^2], size: 11pt)
  // 灰色矿化带
  rc(u, 140, 690, 800, 30, fill: rgb("#808080"), stroke: black, sw: 0.7pt)
  txt(u, 500, 775, [矿石特征], size: 15pt)
  ln(u, 540, 760, 510, 715, c: black, w: 0.7pt, dash: "dashed")
  // 水样
  for (x, y) in ((225, 690), (265, 695), (295, 700), (300, 706), (315, 695), (335, 700), (345, 703), (355, 680), (370, 700), (385, 703), (390, 705)) {
    dk(u, x, y, 8, fill: rgb("#9a9a9a"), stroke: black, sw: 1pt)
  }
  for (x, y) in ((110, 700), (120, 693), (200, 685), (260, 700), (380, 698), (400, 695), (560, 692), (700, 690), (850, 692), (940, 690)) {
    dk(u, x, y, 8, fill: rgb("#333333"))
  }
  for (x, y) in ((180, 585), (160, 710), (200, 640)) { dk(u, x, y, 10, fill: rgb("#9a9a9a"), stroke: black, sw: 1pt) }
  // 岩石： carbonate 方、felsic 三角、mafic 菱
  rc(u, 930, 682, 20, 20, fill: white, stroke: black, sw: 1.2pt)
  dk(u, 940, 690, 9, fill: rgb("#9a9a9a"), stroke: black, sw: 1pt)
  for (x, y) in ((850, 300), (960, 330), (900, 420)) { pg(u, ((x, y - 16), (x + 16, y + 14), (x - 16, y + 14)), fill: white, stroke: black, sw: 1.2pt) }
  pg(u, ((860, 560), (876, 580), (860, 600), (844, 580)), fill: white, stroke: black, sw: 1.2pt)
  dk(u, 970, 830, 10, fill: white, stroke: black, sw: 1.2pt)
  // 图例框
  rc(u, 260, 30, 420, 275, fill: white, stroke: black, sw: 0.8pt)
  txt(u, 470, 55, [水体], size: 12pt, style: "italic")
  dk(u, 330, 88, 9, fill: rgb("#9a9a9a"), stroke: black, sw: 1pt); txt(u, 365, 88, [地下水], size: 11pt, anchor: "west")
  dk(u, 330, 120, 9, fill: rgb("#333333")); txt(u, 365, 120, [河水], size: 11pt, anchor: "west")
  txt(u, 470, 165, [岩石], size: 12pt, style: "italic")
  rc(u, 322, 190, 16, 16, fill: white, stroke: black, sw: 1.2pt); txt(u, 365, 198, [碳酸盐岩], size: 11pt, anchor: "west")
  pg(u, ((330, 220), (342, 240), (318, 240)), fill: white, stroke: black, sw: 1.2pt); txt(u, 365, 230, [长英质火山岩], size: 11pt, anchor: "west")
  pg(u, ((330, 265), (342, 280), (330, 295), (318, 280)), fill: white, stroke: black, sw: 1.2pt); txt(u, 365, 280, [镁铁质岩脉], size: 11pt, anchor: "west")
  txt(u, 470, 315, [水系沉积物], size: 12pt, style: "italic")
  dk(u, 330, 345, 9, fill: white, stroke: black, sw: 1.2pt); txt(u, 365, 345, [富铁水系沉积物], size: 11pt, anchor: "west")
})
