// 图 8.8 地壳流体稳定同位素特征：δ18O–δD 与 δ11B–δD
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 1491 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 1491
#let u = 13cm / W

#context canvas({
  bg(u, W, H)
  // A
  frame(u, 110, 25, 900, 590, sw: 1.2pt)
  txt(u, 26, 320, [$δ "D"$ (‰)], size: 11pt, rot: -90deg)
  txt(u, 560, 688, [$δ^(18)"O"$ (‰)], size: 13pt)
  txt(u, 155, 68, [A], size: 24pt, weight: "bold")
  for (v, y) in ((0, 120), (-40, 290), (-80, 455), (-120, 610)) { ln(u, 100, y, 118, y, w: 1pt); txt(u, 85, y, str(v), size: 10pt, anchor: "east") }
  for (v, x) in ((-20, 115), (-10, 310), (0, 505), (10, 700), (20, 900)) { ln(u, x, 620, x, 605, w: 1pt); txt(u, x, 640, str(v), size: 10pt) }
  // 大气降水线
  ln(u, 160, 610, 505, 40, c: black, w: 1.5pt)
  txt(u, 330, 316, [大气降水], size: 12pt, rot: -59deg)
  // SMOW
  dk(u, 495, 120, 12, fill: rgb("#666666"), stroke: black, sw: 1pt)
  txt(u, 450, 95, [SMOW], size: 13pt)
  // 海水区
  rc(u, 470, 140, 200, 105, fill: rgb("#b0b0b0"), stroke: black, sw: 1.2pt)
  rc(u, 470, 245, 200, 45, fill: rgb("#e8e8e8"), stroke: black, sw: 1.2pt)
  // 同生卤水
  rc(u, 600, 115, 140, 75, fill: rgb("#c8c8c8"), stroke: black, sw: 1.2pt)
  // 变质水
  rc(u, 610, 290, 400, 110, fill: rgb("#b0b0b0"), stroke: black, sw: 1.2pt)
  // 原生岩浆水
  rc(u, 620, 400, 95, 150, fill: rgb("#707070"), stroke: black, sw: 1.2pt)
  lines(u, 570, 172, ([海水], [现代和古代]), size: 11.5pt, lh: 34)
  txt(u, 670, 82, [同生卤水], size: 13pt)
  txt(u, 800, 348, [变质水], size: 13pt)
  txt(u, 735, 465, [原生岩浆水], size: 11.5pt, anchor: "west")
  // B
  frame(u, 110, 760, 900, 500, sw: 1.2pt)
  txt(u, 26, 1020, [$δ "D"$ (‰)], size: 11pt, rot: -90deg)
  txt(u, 560, 1335, [$δ^(11)"B"$ (‰)], size: 13pt)
  txt(u, 155, 835, [B], size: 24pt, weight: "bold")
  for (v, y) in ((40, 770), (0, 885), (-40, 1000), (-80, 1115), (-120, 1240)) { ln(u, 100, y, 118, y, w: 1pt); txt(u, 85, y, str(v), size: 10pt, anchor: "east") }
  for (v, x) in ((-20, 115), (0, 300), (20, 500), (40, 700), (60, 900)) { ln(u, x, 1250, x, 1235, w: 1pt); txt(u, x, 1268, str(v), size: 10pt) }
  rc(u, 115, 915, 545, 190, fill: rgb("#b0b0b0"), stroke: black, sw: 1.2pt)
  txt(u, 380, 1020, [地下水], size: 16pt)
  rc(u, 850, 785, 160, 120, fill: rgb("#c8c8c8"), stroke: black, sw: 1.2pt)
  dk(u, 850, 905, 10, fill: rgb("#666666"), stroke: black, sw: 1pt)
  txt(u, 800, 880, [海水], size: 12.5pt)
  lines(u, 930, 826, ([蒸发], [海水]), size: 12.5pt, lh: 34)
})
