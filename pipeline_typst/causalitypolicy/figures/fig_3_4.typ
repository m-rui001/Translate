// fig_3_4  RD 残差图（原图 1243×521 像素坐标重建）
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 6.71cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1243
#let P(x, y) = (x, -y)
#place(top+left, dx: 2.38cm, dy: 0.86cm, text(size: 7.2pt, font: "Arial", "北部与中部"))
#place(top+left, dx: 6.04cm, dy: 0.86cm, text(size: 7.2pt, font: "Arial", "南部"))
#place(top+left, dx: 10.21cm, dy: 0.89cm, text(size: 7.2pt, font: "Arial", "北部与中部"))
#place(top+left, dx: 13.88cm, dy: 0.89cm, text(size: 7.2pt, font: "Arial", "南部"))
#place(top+left, dx: 2.2cm, dy: 0.08cm, text(size: 9.5pt, font: "Arial", "数学成绩"))
#place(top+left, dx: 9.6cm, dy: 0.08cm, text(size: 9.5pt, font: "Arial", "语言成绩"))
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1243, 521), fill: rgb("#e8eef0"), stroke: none)
  rect(P(65, 95), P(305, 410), fill: white, stroke: none)
  rect(P(349, 95), P(589, 410), fill: white, stroke: none)
  rect(P(674, 97), P(913, 410), fill: white, stroke: none)
  rect(P(958, 97), P(1198, 410), fill: white, stroke: none)
  let pts0 = (
    (212.5, 244.0),
    (98.5, 244.5),
    (108.5, 244.5),
    (202.5, 244.5),
    (240.5, 244.9),
    (70.5, 245.6),
    (183.5, 246.5),
    (221.5, 247.5),
    (174.5, 249.0),
    (164.5, 252.0),
    (193.5, 253.0),
    (127.5, 253.4),
    (259.5, 254.1),
    (249.5, 254.5),
    (287.5, 267.5),
    (297.5, 267.5),
  )
  for p in pts0 { circle(p, radius: 2.2, fill: rgb("#1f4e79"), stroke: none) }
  line((70.5, 243.4), (75.0, 244.2), (79.5, 244.8), (84.0, 245.4), (88.5, 246.0), (93.0, 246.7), (97.5, 247.1), (102.2, 247.6), (106.7, 248.1), (111.2, 248.4), (115.7, 248.7), (120.2, 249.0), (124.7, 249.3), (129.2, 249.5), (133.7, 249.7), (138.2, 249.8), (142.8, 249.8), (147.3, 249.8), (151.8, 249.8), (156.4, 249.8), (160.9, 249.7), (165.4, 249.5), (169.9, 249.3), (174.4, 249.2), (179.0, 248.9), (183.5, 248.6), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((193.5, 248.9), (197.7, 248.1), (201.9, 247.6), (206.0, 247.1), (210.2, 246.8), (214.4, 246.7), (218.5, 246.7), (222.6, 246.8), (226.9, 247.0), (231.0, 247.3), (235.1, 247.8), (239.3, 248.4), (243.5, 249.2), (247.6, 250.0), (251.7, 251.1), (255.9, 252.2), (260.1, 253.4), (264.2, 254.7), (268.4, 256.3), (272.6, 257.9), (276.7, 259.6), (280.9, 261.5), (285.0, 263.5), (289.2, 265.7), (293.4, 267.9), (297.5, 270.3), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((185.0, 95.0), (185.0, 410.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  let pts1 = (
    (506.5, 215.0),
    (515.5, 215.5),
    (525.5, 219.4),
    (534.5, 221.0),
    (487.5, 221.5),
    (496.5, 221.5),
    (477.5, 230.9),
    (354.5, 235.0),
    (373.5, 237.5),
    (544.0, 239.0),
    (553.5, 241.0),
    (364.5, 243.0),
    (383.5, 249.5),
    (439.5, 252.5),
    (449.5, 256.4),
    (458.5, 260.1),
    (392.5, 263.1),
    (562.5, 267.5),
    (421.5, 271.6),
    (411.5, 274.5),
    (430.5, 274.5),
    (402.5, 279.0),
    (572.5, 279.0),
    (468.5, 285.6),
    (581.5, 305.6),
  )
  for p in pts1 { circle(p, radius: 2.2, fill: rgb("#1f4e79"), stroke: none) }
  line((354.5, 233.9), (359.1, 237.7), (363.6, 241.3), (368.2, 244.6), (372.7, 247.9), (377.3, 250.8), (381.8, 253.6), (386.4, 256.1), (391.0, 258.5), (395.6, 260.5), (400.1, 262.6), (404.7, 264.2), (409.2, 265.7), (413.8, 267.0), (418.3, 268.1), (422.9, 269.0), (427.4, 269.7), (432.0, 270.1), (436.6, 270.5), (441.2, 270.5), (445.7, 270.3), (450.3, 270.0), (454.8, 269.4), (459.4, 268.6), (463.9, 267.6), (468.5, 266.5), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((477.5, 232.3), (481.7, 228.1), (485.9, 224.3), (490.0, 221.2), (494.2, 218.6), (498.4, 216.7), (502.5, 215.3), (506.6, 214.5), (510.9, 214.4), (515.0, 214.9), (519.1, 216.0), (523.3, 217.5), (527.5, 219.9), (531.6, 222.7), (535.7, 226.2), (539.9, 230.1), (544.1, 234.9), (548.2, 240.1), (552.4, 245.9), (556.6, 252.3), (560.7, 259.3), (564.9, 267.0), (569.0, 275.2), (573.2, 284.0), (577.4, 293.4), (581.5, 303.4), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((469.0, 95.0), (469.0, 410.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  let pts2 = (
    (679.5, 245.5),
    (707.5, 245.5),
    (688.5, 246.5),
    (717.5, 248.0),
    (849.5, 248.0),
    (821.0, 251.0),
    (877.5, 251.0),
    (792.5, 251.9),
    (811.5, 251.9),
    (783.5, 252.6),
    (830.5, 256.0),
    (802.0, 256.9),
    (773.5, 258.0),
    (906.5, 259.4),
    (745.5, 262.6),
  )
  for p in pts2 { circle(p, radius: 2.2, fill: rgb("#1f4e79"), stroke: none) }
  line((679.5, 242.7), (684.0, 244.3), (688.6, 245.7), (693.1, 246.9), (697.6, 248.2), (702.1, 249.3), (706.7, 250.4), (711.2, 251.3), (715.7, 252.2), (720.3, 253.0), (724.8, 253.7), (729.3, 254.3), (733.8, 254.8), (738.3, 255.2), (742.8, 255.5), (747.3, 255.8), (751.8, 256.0), (756.4, 256.0), (760.9, 256.0), (765.4, 256.0), (770.0, 255.7), (774.5, 255.5), (779.0, 255.1), (783.5, 254.6), (788.1, 254.1), (792.5, 253.5), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((802.0, 256.5), (806.2, 255.4), (810.3, 254.3), (814.5, 253.5), (818.7, 252.6), (822.9, 251.9), (827.1, 251.3), (831.3, 250.8), (835.5, 250.4), (839.6, 250.2), (843.8, 249.9), (848.0, 249.9), (852.2, 249.9), (856.3, 249.9), (860.5, 250.2), (864.7, 250.4), (868.9, 250.8), (873.0, 251.3), (877.2, 251.9), (881.5, 252.6), (885.6, 253.3), (889.8, 254.3), (894.0, 255.4), (898.2, 256.5), (902.3, 257.6), (906.5, 258.8), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((793.5, 97.0), (793.5, 410.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  let pts3 = (
    (1096.0, 230.5),
    (1105.5, 232.1),
    (1086.5, 233.9),
    (1143.5, 235.5),
    (1048.5, 243.5),
    (982.5, 244.4),
    (992.0, 248.0),
    (1152.5, 250.5),
    (963.5, 251.5),
    (973.5, 252.6),
    (1001.5, 258.0),
    (1058.5, 258.0),
    (1162.5, 258.5),
    (1011.0, 260.1),
    (1020.5, 259.4),
    (1067.5, 259.4),
    (1029.5, 262.6),
    (1039.5, 264.5),
    (1171.5, 272.4),
    (1077.0, 274.5),
    (1181.0, 276.5),
    (1190.5, 297.5),
  )
  for p in pts3 { circle(p, radius: 2.2, fill: rgb("#1f4e79"), stroke: none) }
  line((963.5, 250.2), (968.0, 250.5), (972.6, 250.8), (977.1, 251.3), (981.6, 251.6), (986.2, 252.1), (990.7, 252.6), (995.2, 253.0), (999.9, 253.5), (1004.4, 254.0), (1008.9, 254.4), (1013.5, 255.1), (1018.0, 255.7), (1022.5, 256.3), (1027.0, 256.9), (1031.6, 257.6), (1036.1, 258.2), (1040.7, 258.8), (1045.3, 259.6), (1049.8, 260.4), (1054.3, 261.2), (1058.9, 262.0), (1063.4, 262.7), (1067.9, 263.5), (1072.5, 264.5), (1077.0, 265.2), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((1086.5, 234.7), (1090.7, 232.8), (1094.9, 231.4), (1099.0, 230.3), (1103.2, 229.6), (1107.4, 229.2), (1111.5, 229.2), (1115.6, 229.6), (1119.9, 230.2), (1124.0, 231.3), (1128.1, 232.7), (1132.3, 234.4), (1136.5, 236.4), (1140.6, 238.9), (1144.7, 241.8), (1148.9, 244.9), (1153.1, 248.5), (1157.2, 252.4), (1161.4, 256.6), (1165.6, 261.2), (1169.7, 266.2), (1173.9, 271.3), (1178.0, 277.1), (1182.2, 283.1), (1186.4, 289.5), (1190.5, 296.2), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((1078.0, 97.0), (1078.0, 410.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  content((69.8, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-12)))
  content((108.2, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-8)))
  content((146.6, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-4)))
  content((185.0, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(0)))
  content((223.4, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(4)))
  content((261.8, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(8)))
  content((300.2, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(12)))
  content((60.0, 347.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.06"))
  line((65.0, 347.0), (305.0, 347.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((60.0, 284.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.02"))
  line((65.0, 284.0), (305.0, 284.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((60.0, 221.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".02"))
  line((65.0, 221.0), (305.0, 221.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((60.0, 158.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".06"))
  line((65.0, 158.0), (305.0, 158.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((185.0, 438.0), align: (center + horizon), text(size: 7.0pt, font: "Arial", "入学人数"))
  content((353.8, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-12)))
  content((392.2, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-8)))
  content((430.6, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-4)))
  content((469.0, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(0)))
  content((507.4, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(4)))
  content((545.8, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(8)))
  content((584.2, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(12)))
  content((344.0, 347.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.06"))
  line((349.0, 347.0), (589.0, 347.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((344.0, 284.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.02"))
  line((349.0, 284.0), (589.0, 284.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((344.0, 221.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".02"))
  line((349.0, 221.0), (589.0, 221.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((344.0, 158.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".06"))
  line((349.0, 158.0), (589.0, 158.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((469.0, 438.0), align: (center + horizon), text(size: 7.0pt, font: "Arial", "入学人数"))
  content((678.8, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-12)))
  content((717.0, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-8)))
  content((755.3, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-4)))
  content((793.5, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(0)))
  content((831.7, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(4)))
  content((870.0, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(8)))
  content((908.2, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(12)))
  content((669.0, 347.4), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.06"))
  line((674.0, 347.4), (913.0, 347.4), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((669.0, 284.8), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.02"))
  line((674.0, 284.8), (913.0, 284.8), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((669.0, 222.2), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".02"))
  line((674.0, 222.2), (913.0, 222.2), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((669.0, 159.6), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".06"))
  line((674.0, 159.6), (913.0, 159.6), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((793.5, 438.0), align: (center + horizon), text(size: 7.0pt, font: "Arial", "入学人数"))
  content((962.8, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-12)))
  content((1001.2, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-8)))
  content((1039.6, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-4)))
  content((1078.0, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(0)))
  content((1116.4, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(4)))
  content((1154.8, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(8)))
  content((1193.2, 423.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(12)))
  content((953.0, 347.4), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.06"))
  line((958.0, 347.4), (1198.0, 347.4), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((953.0, 284.8), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.02"))
  line((958.0, 284.8), (1198.0, 284.8), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((953.0, 222.2), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".02"))
  line((958.0, 222.2), (1198.0, 222.2), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((953.0, 159.6), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".06"))
  line((958.0, 159.6), (1198.0, 159.6), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((1078.0, 438.0), align: (center + horizon), text(size: 7.0pt, font: "Arial", "入学人数"))
  content(P(42, 506), align: (left + horizon), text(size: 6.8pt, font: "Arial", "注：曲线由残差计算"))
})
