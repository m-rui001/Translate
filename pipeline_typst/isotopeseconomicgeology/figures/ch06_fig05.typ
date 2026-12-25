// 图 6.5 大湖矿床铅同位素组成：(a) 207Pb/206Pb–208Pb/206Pb，(b) 207Pb/204Pb–206Pb/204Pb
#import "iso_lib.typ": *
#set page(width: 12cm, height: 12cm * 1905 / 1065, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1065
#let H = 1905
#let u = 12cm / W

#context canvas({
  bg(u, W, H)
  // (a)
  frame(u, 100, 20, 820, 820, sw: 1.2pt)
  txt(u, 140, 80, [(a)], size: 18pt, weight: "bold")
  txt(u, 40, 440, [$""^(207)"Pb"$/$""^(206)"Pb"$], size: 13pt, rot: -90deg, weight: "bold")
  txt(u, 500, 870, [$""^(208)"Pb"$/$""^(206)"Pb"$], size: 13pt, weight: "bold")
  for (v, y) in ((0.82, 830), (0.83, 720), (0.84, 610), (0.85, 500), (0.86, 390), (0.87, 280), (0.88, 170), (0.89, 60)) {
    ln(u, 90, y, 108, y, w: 1pt); txt(u, 78, y, [#v], size: 10pt, anchor: "east")
    ln(u, 100, y, 920, y, c: rgb("#dddddd"), w: 0.4pt)
  }
  for (v, x) in ((2.05, 170), (2.10, 370), (2.15, 570), (2.20, 770)) { ln(u, x, 840, x, 825, w: 1pt); txt(u, x, 860, [#v], size: 10pt) }
  // MORB 源区椭圆
  el(u, 275, 700, 70, 52, fill: rgb("#b0b0b0"), stroke: black, sw: 1pt)
  lines(u, 200, 520, ([现今], [MORB 源], [地幔]), size: 11pt, lh: 20)
  ln(u, 260, 595, 275, 650, c: black, w: 0.7pt)
  // 趋势线
  ln(u, 330, 710, 870, 100, c: black, w: 2pt)
  // 数据点：空心圆、叉、菱形、空心菱形、星
  for (x, y) in ((790, 145), (810, 138), (825, 150), (840, 132), (855, 128), (870, 120), (760, 170), (735, 200)) { dk(u, x, y, 11, fill: white, stroke: black, sw: 1pt) }
  for (x, y) in ((715, 215), (690, 240), (660, 270), (630, 300), (600, 330), (760, 165)) {
    ln(u, x - 8, y - 8, x + 8, y + 8, c: black, w: 2pt); ln(u, x - 8, y + 8, x + 8, y - 8, c: black, w: 2pt)
  }
  for (x, y) in ((780, 180), (760, 195), (745, 210), (700, 240), (665, 275)) { dk(u, x, y, 7, fill: black) }
  for (x, y) in ((490, 430), (510, 385), (530, 370), (550, 350), (565, 330), (585, 300), (600, 320), (525, 420), (540, 400), (560, 385), (580, 355)) {
    pg(u, ((x, y - 18), (x + 16, y), (x, y + 18), (x - 16, y)), fill: white, stroke: black, sw: 1pt)
  }
  for (x, y) in ((625, 310), (640, 300), (660, 285)) { pg(u, ((x, y - 20), (x + 10, y), (x, y + 20), (x - 10, y)), fill: white, stroke: black, sw: 1pt) }
  txt(u, 500, 490, [Bingham 长石 Pb], size: 11pt); txt(u, 500, 512, [同位素数据趋势线], size: 11pt)
  ln(u, 430, 455, 500, 420, c: black, w: 0.7pt)
  // 图例
  for (i, (sym, name)) in (("c", "Ore fluids"), ("x", "Galena"), ("d", "Feldspar"), ("od", "Magmatic rocks"), ("st", "Altered equigranular monzonite")).enumerate() {
    let y = 520 + i * 42
    if sym == "c" { dk(u, 600, y, 10, fill: white, stroke: black, sw: 1pt) }
    else if sym == "x" { ln(u, 590, y - 10, 610, y + 10, c: black, w: 2pt); ln(u, 590, y + 10, 610, y - 10, c: black, w: 2pt) }
    else if sym == "d" { dk(u, 600, y, 8, fill: black) }
    else if sym == "od" { pg(u, ((600, y - 16), (614, y), (600, y + 16), (586, y)), fill: white, stroke: black, sw: 1pt) }
    else { pg(u, ((600, y - 16), (606, y - 4), (614, y), (606, y + 4), (600, y + 16), (594, y + 4), (586, y), (594, y - 4)), fill: white, stroke: black, sw: 1pt) }
    txt(u, 635, y, name, size: 10pt, anchor: "west")
  }
  // (b)
  frame(u, 100, 1010, 820, 820, sw: 1.2pt)
  txt(u, 140, 1070, [(b)], size: 18pt, weight: "bold")
  txt(u, 40, 1420, [$""^(207)"Pb"$/$""^(204)"Pb"$], size: 13pt, rot: -90deg, weight: "bold")
  txt(u, 500, 1870, [$""^(206)"Pb"$/$""^(204)"Pb"$], size: 13pt, weight: "bold")
  for (v, y) in ((14.6, 1820), (14.8, 1740), (15.0, 1660), (15.2, 1580), (15.4, 1500), (15.6, 1420), (15.8, 1340), (16.0, 1260), (16.2, 1180), (16.4, 1100)) {
    ln(u, 90, y, 108, y, w: 1pt); txt(u, 78, y, [#v], size: 10pt, anchor: "east")
  }
  for (v, x) in ((14.5, 110), (15.5, 240), (16.5, 380), (17.5, 510), (18.5, 640), (19.5, 770), (20.5, 900)) { ln(u, x, 1830, x, 1818, w: 1pt); txt(u, x, 1850, [#v], size: 10pt) }
  // MORB 演化线
  ln(u, 110, 1720, 460, 1500, c: black, w: 2pt)
  txt(u, 280, 1680, [MORB 源地幔演化], size: 11pt, rot: -25deg)
  // 地时线
  ln(u, 370, 1830, 700, 1100, c: black, w: 1pt, dash: "dashed")
  txt(u, 560, 1360, [Geochron], size: 11pt, rot: -62deg)
  // 灰色椭圆
  el(u, 470, 1405, 25, 35, fill: rgb("#b0b0b0"), stroke: black, sw: 1pt)
  // 空心圆群
  for (i, (x, y)) in ((465, 1400), (462, 1420), (460, 1435), (455, 1450)).enumerate() { dk(u, x, y, 8, fill: white, stroke: black, sw: 1pt) }
  // 黑色三角（SCLM）
  for (x, y) in ((410, 1485), (445, 1468), (465, 1455), (490, 1450), (510, 1448), (530, 1455), (550, 1442), (575, 1435), (605, 1442), (620, 1445),
    (455, 1500), (480, 1490), (510, 1488), (535, 1498), (625, 1490), (650, 1370), (680, 1420), (710, 1405), (570, 1365), (520, 1365)) {
    pg(u, ((x, y - 13), (x + 13, y + 11), (x - 13, y + 11)), fill: black, stroke: black, sw: 0.8pt)
  }
  // 图例
  el(u, 650, 1690, 30, 22, fill: rgb("#b0b0b0"), stroke: black, sw: 1pt)
  txt(u, 690, 1690, [Bingham 长石], size: 11pt, anchor: "west")
  pg(u, ((650, 1735), (665, 1758), (635, 1758)), fill: black, stroke: black, sw: 1pt)
  txt(u, 690, 1745, [次大陆], size: 11pt, anchor: "west"); txt(u, 690, 1765, [岩石圈地幔], size: 11pt, anchor: "west")
})
