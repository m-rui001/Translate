// fig_3_5  RD 残差图（原图 1243×517 像素坐标重建）
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 6.65cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1243
#let P(x, y) = (x, -y)
#place(top+left, dx: 2.38cm, dy: 0.82cm, text(size: 7.2pt, font: "Arial", "北部与中部"))
#place(top+left, dx: 6.04cm, dy: 0.82cm, text(size: 7.2pt, font: "Arial", "南部"))
#place(top+left, dx: 10.21cm, dy: 0.82cm, text(size: 7.2pt, font: "Arial", "北部与中部"))
#place(top+left, dx: 13.88cm, dy: 0.82cm, text(size: 7.2pt, font: "Arial", "南部"))
#place(top+left, dx: 2.2cm, dy: 0.08cm, text(size: 9.5pt, font: "Arial", "数学成绩操纵"))
#place(top+left, dx: 9.6cm, dy: 0.08cm, text(size: 9.5pt, font: "Arial", "语言成绩操纵"))
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1243, 517), fill: rgb("#e8eef0"), stroke: none)
  rect(P(65, 92), P(305, 408), fill: white, stroke: none)
  rect(P(349, 92), P(589, 408), fill: white, stroke: none)
  rect(P(674, 92), P(913, 408), fill: white, stroke: none)
  rect(P(958, 92), P(1198, 408), fill: white, stroke: none)
  let pts0 = (
    (97.5, 243.7),
    (238.5, 244.5),
    (69.5, 246.0),
    (172.5, 246.4),
    (256.5, 246.4),
    (266.5, 246.4),
    (247.5, 247.6),
    (275.5, 248.4),
    (163.5, 249.6),
    (191.5, 250.0),
    (125.5, 251.2),
    (182.0, 250.4),
    (200.5, 250.4),
    (210.5, 250.4),
    (154.5, 251.6),
    (219.5, 253.9),
    (294.5, 253.6),
    (285.5, 255.9),
  )
  for p in pts0 { circle(p, radius: 2.2, fill: rgb("#1f4e79"), stroke: none) }
  line((69.5, 244.5), (74.0, 245.3), (78.5, 245.7), (83.0, 246.0), (87.6, 246.4), (92.0, 246.8), (96.5, 247.2), (101.0, 247.6), (105.5, 248.0), (110.0, 248.0), (114.5, 248.4), (119.0, 248.8), (123.6, 248.8), (128.0, 249.2), (132.5, 249.2), (137.0, 249.2), (141.5, 249.6), (146.0, 249.6), (150.5, 249.6), (155.0, 249.6), (159.6, 249.6), (164.0, 249.6), (168.5, 249.6), (173.0, 249.6), (177.5, 249.2), (182.0, 249.2), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((191.5, 252.4), (195.7, 251.6), (199.8, 250.8), (203.9, 250.0), (208.0, 249.6), (212.2, 248.8), (216.3, 248.4), (220.3, 248.0), (224.5, 247.6), (228.6, 247.6), (232.7, 247.2), (236.8, 247.2), (241.0, 247.2), (245.1, 247.2), (249.2, 247.2), (253.4, 247.6), (257.5, 248.0), (261.6, 248.4), (265.7, 248.8), (269.8, 249.2), (273.9, 250.0), (278.0, 250.4), (282.2, 251.2), (286.3, 252.0), (290.4, 253.2), (294.5, 253.9), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((185.0, 92.0), (185.0, 408.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  let pts1 = (
    (529.5, 209.3),
    (547.5, 215.6),
    (473.5, 220.0),
    (501.5, 220.4),
    (482.5, 222.0),
    (538.5, 222.0),
    (491.5, 225.5),
    (566.5, 227.5),
    (519.5, 229.9),
    (557.5, 231.0),
    (351.5, 249.6),
    (370.5, 255.5),
    (454.5, 259.5),
    (360.5, 261.1),
    (576.5, 262.6),
    (445.5, 263.8),
    (435.5, 265.0),
    (389.0, 268.6),
    (407.5, 275.7),
    (463.5, 278.4),
    (398.5, 279.6),
  )
  for p in pts1 { circle(p, radius: 2.2, fill: rgb("#1f4e79"), stroke: none) }
  line((351.5, 252.4), (356.0, 254.7), (360.4, 257.1), (364.9, 259.5), (369.4, 261.5), (373.9, 263.0), (378.4, 265.0), (382.9, 266.2), (387.3, 267.8), (391.8, 269.0), (396.3, 269.8), (400.7, 270.5), (405.3, 271.3), (409.8, 272.1), (414.3, 272.1), (418.7, 272.5), (423.2, 272.5), (427.7, 272.5), (432.1, 272.1), (436.6, 271.7), (441.2, 270.9), (445.6, 270.1), (450.1, 269.4), (454.6, 268.2), (459.0, 267.0), (463.5, 265.4), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((473.5, 227.5), (477.6, 225.1), (481.8, 223.1), (485.9, 221.2), (490.0, 219.6), (494.2, 218.0), (498.3, 217.2), (502.3, 216.4), (506.4, 216.0), (510.6, 215.6), (514.7, 215.6), (518.8, 216.0), (523.0, 216.4), (527.1, 217.2), (531.2, 218.4), (535.3, 220.0), (539.5, 221.6), (543.6, 223.5), (547.7, 225.5), (551.8, 227.9), (555.9, 230.6), (560.0, 233.8), (564.1, 237.0), (568.3, 240.5), (572.4, 244.5), (576.5, 248.4), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((469.0, 92.0), (469.0, 408.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  let pts2 = (
    (681.5, 236.6),
    (709.5, 241.3),
    (878.5, 243.7),
    (719.0, 244.9),
    (907.5, 246.0),
    (813.5, 248.0),
    (794.5, 248.4),
    (822.5, 249.6),
    (841.5, 249.6),
    (897.5, 249.6),
    (784.5, 250.4),
    (860.5, 251.6),
    (803.5, 252.4),
    (831.5, 252.4),
    (728.5, 254.3),
    (775.5, 255.1),
    (737.5, 261.5),
    (747.5, 262.6),
  )
  for p in pts2 { circle(p, radius: 2.2, fill: rgb("#1f4e79"), stroke: none) }
  line((681.5, 232.6), (685.6, 235.4), (689.7, 237.8), (693.8, 240.1), (697.9, 242.5), (702.1, 244.5), (706.2, 246.4), (710.3, 248.0), (714.4, 249.6), (718.5, 251.2), (722.7, 252.4), (726.8, 253.6), (730.9, 254.7), (735.1, 255.5), (739.2, 255.9), (743.3, 256.7), (747.4, 257.1), (751.5, 257.1), (755.6, 257.1), (759.8, 257.1), (763.9, 256.7), (768.1, 256.3), (772.2, 255.9), (776.3, 255.1), (780.4, 253.9), (784.5, 253.2), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((794.5, 249.6), (798.9, 250.0), (803.5, 250.0), (808.0, 250.0), (812.5, 250.0), (817.0, 250.0), (821.6, 250.0), (826.1, 250.0), (830.6, 250.0), (835.2, 250.0), (839.7, 250.0), (844.2, 250.0), (848.7, 250.0), (853.2, 249.6), (857.7, 249.6), (862.2, 249.2), (866.7, 249.2), (871.3, 248.8), (875.8, 248.8), (880.3, 248.4), (884.9, 248.0), (889.4, 247.6), (893.9, 247.2), (898.4, 247.2), (903.0, 246.8), (907.5, 246.4), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((793.5, 92.0), (793.5, 408.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  let pts3 = (
    (1143.5, 226.7),
    (964.5, 228.7),
    (983.5, 228.7),
    (1115.5, 229.5),
    (974.5, 231.4),
    (1087.0, 238.1),
    (1096.5, 238.5),
    (1134.0, 239.3),
    (1105.5, 241.3),
    (1152.5, 242.5),
    (1002.5, 244.1),
    (1162.5, 249.6),
    (1068.5, 254.3),
    (1171.5, 257.9),
    (1181.5, 257.5),
    (1077.5, 260.7),
    (1049.5, 267.0),
    (1058.5, 270.5),
    (1021.5, 272.1),
    (1030.5, 278.4),
    (1039.5, 281.6),
    (1190.5, 286.3),
  )
  for p in pts3 { circle(p, radius: 2.2, fill: rgb("#1f4e79"), stroke: none) }
  line((964.5, 218.4), (969.0, 224.3), (973.6, 229.9), (978.1, 235.0), (982.6, 240.1), (987.1, 244.5), (991.6, 248.8), (996.2, 252.8), (1000.7, 256.3), (1005.2, 259.1), (1009.7, 261.9), (1014.3, 264.2), (1018.8, 266.2), (1023.3, 267.8), (1027.8, 269.4), (1032.3, 270.1), (1036.8, 270.5), (1041.3, 270.9), (1045.8, 270.5), (1050.4, 270.1), (1055.0, 269.4), (1059.5, 267.8), (1064.0, 266.2), (1068.5, 264.2), (1073.0, 261.9), (1077.5, 259.1), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((1087.0, 242.9), (1091.2, 240.5), (1095.3, 238.1), (1099.4, 236.2), (1103.5, 234.6), (1107.8, 233.0), (1111.9, 232.2), (1116.0, 231.8), (1120.1, 231.4), (1124.3, 231.4), (1128.4, 231.8), (1132.5, 232.6), (1136.7, 233.8), (1140.9, 235.0), (1145.0, 237.0), (1149.1, 238.9), (1153.3, 241.3), (1157.4, 244.5), (1161.5, 247.6), (1165.6, 250.8), (1169.8, 254.7), (1174.0, 259.1), (1178.1, 263.4), (1182.3, 268.2), (1186.4, 273.3), (1190.5, 278.8), stroke: (paint: rgb("#2e7d4f"), thickness: 0.75pt))
  line((1078.0, 92.0), (1078.0, 408.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  content((69.8, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-12)))
  content((108.2, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-8)))
  content((146.6, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-4)))
  content((185.0, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(0)))
  content((223.4, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(4)))
  content((261.8, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(8)))
  content((300.2, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(12)))
  content((60.0, 408.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.04"))
  line((65.0, 408.0), (305.0, 408.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((60.0, 329.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.02"))
  line((65.0, 329.0), (305.0, 329.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((60.0, 250.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "0"))
  line((65.0, 250.0), (305.0, 250.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((60.0, 171.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".02"))
  line((65.0, 171.0), (305.0, 171.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((60.0, 92.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".04"))
  line((65.0, 92.0), (305.0, 92.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((185.0, 436.0), align: (center + horizon), text(size: 7.0pt, font: "Arial", "入学人数"))
  content((353.8, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-12)))
  content((392.2, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-8)))
  content((430.6, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-4)))
  content((469.0, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(0)))
  content((507.4, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(4)))
  content((545.8, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(8)))
  content((584.2, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(12)))
  content((344.0, 408.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.04"))
  line((349.0, 408.0), (589.0, 408.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((344.0, 329.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.02"))
  line((349.0, 329.0), (589.0, 329.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((344.0, 250.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "0"))
  line((349.0, 250.0), (589.0, 250.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((344.0, 171.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".02"))
  line((349.0, 171.0), (589.0, 171.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((344.0, 92.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".04"))
  line((349.0, 92.0), (589.0, 92.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((469.0, 436.0), align: (center + horizon), text(size: 7.0pt, font: "Arial", "入学人数"))
  content((678.8, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-12)))
  content((717.0, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-8)))
  content((755.3, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-4)))
  content((793.5, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(0)))
  content((831.7, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(4)))
  content((870.0, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(8)))
  content((908.2, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(12)))
  content((669.0, 408.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.04"))
  line((674.0, 408.0), (913.0, 408.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((669.0, 329.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.02"))
  line((674.0, 329.0), (913.0, 329.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((669.0, 250.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "0"))
  line((674.0, 250.0), (913.0, 250.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((669.0, 171.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".02"))
  line((674.0, 171.0), (913.0, 171.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((669.0, 92.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".04"))
  line((674.0, 92.0), (913.0, 92.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((793.5, 436.0), align: (center + horizon), text(size: 7.0pt, font: "Arial", "入学人数"))
  content((962.8, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-12)))
  content((1001.2, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-8)))
  content((1039.6, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(-4)))
  content((1078.0, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(0)))
  content((1116.4, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(4)))
  content((1154.8, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(8)))
  content((1193.2, 421.0), align: (center + horizon), text(size: 6.4pt, font: "Arial", str(12)))
  content((953.0, 408.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.04"))
  line((958.0, 408.0), (1198.0, 408.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((953.0, 329.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "−.02"))
  line((958.0, 329.0), (1198.0, 329.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((953.0, 250.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", "0"))
  line((958.0, 250.0), (1198.0, 250.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((953.0, 171.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".02"))
  line((958.0, 171.0), (1198.0, 171.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((953.0, 92.0), align: (right + horizon), text(size: 6.4pt, font: "Arial", ".04"))
  line((958.0, 92.0), (1198.0, 92.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((1078.0, 436.0), align: (center + horizon), text(size: 7.0pt, font: "Arial", "入学人数"))
  content(P(42, 506), align: (left + horizon), text(size: 6.8pt, font: "Arial", "注：曲线由残差计算"))
})
