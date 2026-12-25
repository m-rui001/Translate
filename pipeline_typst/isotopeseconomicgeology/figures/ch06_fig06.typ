// 图 6.6 大湖矿床：Sr-Nd 同位素与 Pb 同位素图解
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 1600 / 1062, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1062
#let H = 1600
#let u = 13cm / W

#context canvas({
  bg(u, W, H)
  // (a)
  frame(u, 100, 20, 900, 650, sw: 1.2pt)
  txt(u, 900, 70, [(a)], size: 18pt, weight: "bold")
  txt(u, 40, 330, [ε_Nd,218 Ma], size: 12pt, rot: -90deg, weight: "bold")
  txt(u, 550, 705, [$""^87 "Sr/"^86 "Sr"_("218 Ma")$], size: 12pt, weight: "bold")
  for (v, y) in ((-30, 600), (-20, 510), (-10, 420), (0, 330), (10, 240), (20, 150)) { ln(u, 92, y, 108, y, w: 1pt); txt(u, 78, y, str(v), size: 10pt, anchor: "east") }
  for (v, x) in ((0.700, 110), (0.704, 225), (0.708, 340), (0.712, 455), (0.716, 570), (0.720, 685), (0.724, 800), (0.728, 915), (0.732, 1000)) {
    ln(u, x, 670, x, 658, w: 1pt); txt(u, x, 688, [#v], size: 9pt)
  }
  // 蓝色 DMM 区
  rc(u, 120, 45, 100, 370, fill: rgb("#8db4e2"), stroke: black, sw: 1pt)
  txt(u, 210, 85, [DM], size: 12pt)
  rc(u, 135, 55, 30, 80, fill: rgb("#888888"), stroke: black, sw: 0.8pt)
  rc(u, 160, 250, 38, 28, fill: rgb("#888888"), stroke: black, sw: 0.8pt); txt(u, 135, 265, [HIMU], size: 10pt)
  el(u, 222, 245, 15, 25, fill: rgb("#999999"), stroke: black, sw: 0.8pt); txt(u, 222, 215, [PM], size: 10pt)
  rc(u, 270, 270, 30, 35, fill: rgb("#888888"), stroke: black, sw: 0.8pt); txt(u, 300, 250, [BSE], size: 10pt)
  // 三叠纪花岗岩
  rc(u, 200, 290, 80, 65, fill: rgb("#e06666"), stroke: black, sw: 1pt)
  txt(u, 290, 315, [秦岭造山带三叠纪花岗岩], size: 11pt, anchor: "west")
  // EM-1
  pg(u, ((190, 450), (215, 405), (250, 450), (230, 480)), fill: rgb("#888888"), stroke: black, sw: 1pt)
  txt(u, 170, 495, [EM-1], size: 10pt)
  // Dahu 硫化物绿色带
  rc(u, 280, 460, 430, 55, fill: rgb("#5fb878"), stroke: black, sw: 1pt)
  for i in range(14) { dk(u, 300 + i * 28 + calc.rem(i * 11, 12), 475 + calc.rem(i * 13, 25), 6, fill: black) }
  txt(u, 710, 480, [硫化物，来自], size: 11pt, anchor: "west"); txt(u, 710, 500, [大湖矿床], size: 11pt, anchor: "west")
  // Taihua 超群蓝色带
  rc(u, 385, 590, 610, 95, fill: rgb("#5b8fd0"), stroke: black, sw: 1pt)
  rc(u, 395, 610, 20, 20, fill: rgb("#2a3f9b"), stroke: black, sw: 0.8pt)
  rc(u, 430, 640, 20, 20, fill: rgb("#2a3f9b"), stroke: black, sw: 0.8pt)
  rc(u, 890, 600, 20, 20, fill: rgb("#2a3f9b"), stroke: black, sw: 0.8pt)
  rc(u, 980, 610, 20, 20, fill: rgb("#2a3f9b"), stroke: black, sw: 0.8pt)
  rc(u, 980, 660, 20, 20, fill: rgb("#2a3f9b"), stroke: black, sw: 0.8pt)
  txt(u, 685, 630, [太华超群（容矿围岩）], size: 12pt)
  // 小图例
  dk(u, 115, 530, 6, fill: black); txt(u, 135, 530, [硫化物], size: 10pt, anchor: "west")
  rc(u, 108, 560, 14, 14, fill: rgb("#2a3f9b"), stroke: black, sw: 0.8pt); txt(u, 135, 567, [围岩], size: 10pt, anchor: "west")
  // (b)
  frame(u, 100, 820, 900, 730, sw: 1.2pt)
  txt(u, 900, 880, [(b)], size: 18pt, weight: "bold")
  txt(u, 40, 1170, [$""^(207)"Pb"$/$""^(204)"Pb"$], size: 12pt, rot: -90deg, weight: "bold")
  txt(u, 550, 1570, [$""^(206)"Pb"$/$""^(204)"Pb"$], size: 12pt, weight: "bold")
  for (v, y) in ((15.3, 1540), (15.4, 1470), (15.5, 1375), (15.6, 1280), (16.0, 840)) { ln(u, 92, y, 108, y, w: 1pt); txt(u, 78, y, str(v), size: 10pt, anchor: "east") }
  for (v, x) in ((16.0, 110), (16.5, 310), (17.0, 510), (17.5, 700), (18.0, 900), (18.5, 1000), (19.5, 1020)) { ln(u, x, 1550, x, 1538, w: 1pt); txt(u, x, 1568, [#v], size: 10pt) }
  // 演化曲线
  let up = ((110, 1285), (350, 1170), (550, 1040), (700, 870))
  let oro = ((110, 1395), (350, 1300), (550, 1225), (750, 1155), (1000, 1110))
  let mant = ((110, 1470), (350, 1405), (550, 1360), (700, 1330), (900, 1290))
  let low = ((310, 1540), (550, 1470), (700, 1400))
  for p in (up, oro, mant, low) { for i in range(p.len() - 1) { ln(u, p.at(i).at(0), p.at(i).at(1), p.at(i + 1).at(0), p.at(i + 1).at(1), c: black, w: 1pt) } }
  txt(u, 480, 1130, [上地壳], size: 18pt, rot: -22deg)
  txt(u, 500, 1280, [造山带], size: 18pt, rot: -15deg)
  txt(u, 780, 1280, [地幔], size: 18pt, rot: -12deg)
  txt(u, 600, 1500, [下地壳], size: 18pt, rot: -25deg)
  // 流体灰色椭圆
  el(u, 380, 1420, 120, 80, fill: rgb("#cccccc"), stroke: black, sw: 1pt)
  txt(u, 380, 1425, [流体?], size: 18pt)
  // 硫化物菱形
  for (x, y) in ((450, 1240), (470, 1310), (490, 1290), (500, 1330), (520, 1310), (540, 1310), (550, 1350), (545, 1300), (560, 1315), (400, 1450)) {
    pg(u, ((x, y - 15), (x + 15, y), (x, y + 15), (x - 15, y)), fill: black, stroke: black, sw: 1pt)
  }
  // 围岩空心方块
  for (x, y) in ((480, 1275), (560, 1325), (590, 1285), (720, 1260), (780, 1268), (930, 1195)) {
    rc(u, x - 13, y - 13, 26, 26, fill: white, stroke: black, sw: 1.2pt)
  }
  // 图例
  pg(u, ((720, 1445), (740, 1465), (720, 1485), (700, 1465)), fill: black, stroke: black, sw: 1pt)
  txt(u, 760, 1465, [硫化物], size: 12pt, anchor: "west")
  rc(u, 710, 1500, 24, 24, fill: white, stroke: black, sw: 1.2pt)
  txt(u, 760, 1512, [围岩], size: 12pt, anchor: "west")
})
