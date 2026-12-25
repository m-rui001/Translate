// fig_3_3  RD 残差图（原图 1243×1015 像素坐标重建）
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 13.07cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1243
#let P(x, y) = (x, -y)
#place(top+center, dy: 1.31cm, dx: -3.45cm, text(size: 9.5pt, font: "Arial", "北部与中部"))
#place(top+center, dy: 1.31cm, dx: 4.00cm, text(size: 9.5pt, font: "Arial", "南部"))
#place(top+center, dy: 0.1cm, text(size: 12pt, font: "Arial", "二年级"))
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1243, 1015), fill: rgb("#e8eef0"), stroke: none)
  rect(P(109, 172), P(598, 815), fill: white, stroke: none)
  rect(P(688, 172), P(1177, 815), fill: white, stroke: none)
  let pts0 = (
    (294.0, 340.5),
    (313.0, 349.0),
    (274.1, 353.5),
    (276.4, 356.5),
    (332.0, 369.0),
    (254.5, 373.0),
    (257.5, 376.0),
    (351.9, 384.5),
    (234.6, 401.5),
    (237.5, 403.5),
    (215.4, 431.5),
    (218.9, 433.0),
    (197.0, 460.5),
    (200.5, 462.5),
    (582.0, 491.5),
    (176.5, 494.5),
    (179.4, 496.5),
    (562.6, 501.0),
    (564.9, 504.0),
    (543.4, 519.5),
    (158.1, 521.5),
    (161.4, 523.5),
    (545.6, 522.5),
    (523.5, 539.0),
    (138.5, 545.0),
    (141.5, 548.0),
    (370.9, 549.5),
    (120.9, 555.5),
    (504.5, 563.5),
    (507.0, 565.5),
    (390.1, 581.5),
    (484.9, 586.5),
    (487.5, 589.0),
    (466.0, 604.0),
    (467.5, 607.5),
    (447.0, 616.0),
    (409.1, 621.5),
    (448.6, 620.0),
    (428.4, 627.0),
    (430.0, 631.0),
  )
  for p in pts0 { circle(p, radius: 2.8, fill: rgb("#1f4e79"), stroke: none) }
  line((120.9, 590.3), (130.1, 570.1), (139.3, 550.7), (148.7, 532.3), (157.9, 514.7), (167.1, 498.1), (176.3, 482.5), (185.7, 467.7), (194.9, 453.9), (204.1, 441.0), (213.3, 429.0), (222.6, 417.9), (231.8, 407.8), (241.0, 398.6), (250.2, 390.3), (259.6, 382.9), (268.8, 376.5), (278.0, 370.9), (287.2, 366.3), (296.6, 362.6), (305.8, 359.9), (315.0, 358.0), (324.2, 357.1), (333.5, 357.1), (342.7, 358.0), (351.9, 359.9), stroke: (paint: rgb("#2e7d4f"), thickness: 0.9pt))
  line((370.9, 575.9), (379.3, 583.6), (387.7, 590.3), (396.1, 595.9), (404.7, 600.6), (413.2, 604.2), (421.6, 606.8), (430.0, 608.5), (438.4, 609.1), (446.8, 608.7), (455.4, 607.3), (463.8, 604.9), (472.2, 601.4), (480.6, 597.0), (489.1, 591.6), (497.5, 585.1), (506.1, 577.7), (514.5, 569.2), (522.9, 559.8), (531.3, 549.3), (539.7, 537.8), (548.1, 525.3), (556.7, 511.8), (565.1, 497.3), (573.5, 481.8), (582.0, 465.3), stroke: (paint: rgb("#2e7d4f"), thickness: 0.9pt))
  line((353.5, 172.0), (353.5, 815.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  let pts1 = (
    (872.1, 384.5),
    (873.4, 389.0),
    (853.5, 393.0),
    (892.0, 398.5),
    (832.9, 405.0),
    (834.5, 408.5),
    (814.9, 414.5),
    (911.0, 427.0),
    (795.6, 428.5),
    (930.9, 449.5),
    (775.4, 452.0),
    (778.0, 454.0),
    (1161.0, 475.5),
    (756.1, 475.5),
    (1142.0, 477.5),
    (759.0, 478.0),
    (1121.4, 494.5),
    (1124.0, 498.0),
    (737.5, 502.5),
    (740.4, 504.5),
    (1104.0, 509.0),
    (949.9, 520.5),
    (1082.9, 532.5),
    (717.9, 536.5),
    (1085.5, 535.5),
    (969.1, 545.5),
    (1063.9, 554.0),
    (1066.5, 557.0),
    (699.9, 559.5),
    (1045.0, 569.5),
    (989.0, 572.5),
    (1046.5, 573.0),
    (1008.0, 581.0),
    (1027.0, 584.5),
  )
  for p in pts1 { circle(p, radius: 2.8, fill: rgb("#1f4e79"), stroke: none) }
  line((699.9, 574.6), (709.1, 554.9), (718.3, 536.4), (727.7, 519.1), (736.9, 502.9), (746.1, 487.9), (755.3, 474.1), (764.7, 461.5), (773.9, 450.0), (783.1, 439.8), (792.3, 430.7), (801.6, 422.8), (810.8, 416.0), (820.0, 410.4), (829.2, 406.1), (838.6, 402.8), (847.8, 400.8), (857.0, 400.0), (866.2, 400.3), (875.6, 401.8), (884.8, 404.5), (894.0, 408.3), (903.2, 413.3), (912.5, 419.5), (921.7, 426.9), (930.9, 435.5), stroke: (paint: rgb("#2e7d4f"), thickness: 0.9pt))
  line((949.9, 536.7), (958.3, 543.6), (966.7, 549.7), (975.1, 554.8), (983.7, 559.1), (992.2, 562.6), (1000.6, 565.2), (1009.0, 566.9), (1017.4, 567.7), (1025.8, 567.7), (1034.4, 566.8), (1042.8, 565.1), (1051.2, 562.5), (1059.6, 559.0), (1068.1, 554.7), (1076.5, 549.4), (1085.1, 543.4), (1093.5, 536.4), (1101.9, 528.6), (1110.3, 520.0), (1118.7, 510.5), (1127.1, 500.1), (1135.7, 488.8), (1144.1, 476.7), (1152.5, 463.7), (1161.0, 449.9), stroke: (paint: rgb("#2e7d4f"), thickness: 0.9pt))
  line((932.5, 172.0), (932.5, 815.0), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt))
  content((118.8, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(-12)))
  content((197.0, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(-8)))
  content((275.3, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(-4)))
  content((353.5, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(0)))
  content((431.7, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(4)))
  content((510.0, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(8)))
  content((588.2, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(12)))
  content((104.0, 785.8), align: (right + horizon), text(size: 7.8pt, font: "Arial", "-5"))
  line((109.0, 785.8), (598.0, 785.8), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((104.0, 668.9), align: (right + horizon), text(size: 7.8pt, font: "Arial", "-3"))
  line((109.0, 668.9), (598.0, 668.9), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((104.0, 552.0), align: (right + horizon), text(size: 7.8pt, font: "Arial", "-1"))
  line((109.0, 552.0), (598.0, 552.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((104.0, 435.0), align: (right + horizon), text(size: 7.8pt, font: "Arial", "1"))
  line((109.0, 435.0), (598.0, 435.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((104.0, 318.1), align: (right + horizon), text(size: 7.8pt, font: "Arial", "3"))
  line((109.0, 318.1), (598.0, 318.1), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((104.0, 201.2), align: (right + horizon), text(size: 7.8pt, font: "Arial", "5"))
  line((109.0, 201.2), (598.0, 201.2), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((353.5, 863.0), align: (center + horizon), text(size: 8.4pt, font: "Arial", "入学人数"))
  content((697.8, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(-12)))
  content((776.0, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(-8)))
  content((854.3, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(-4)))
  content((932.5, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(0)))
  content((1010.7, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(4)))
  content((1089.0, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(8)))
  content((1167.2, 837.0), align: (center + horizon), text(size: 7.8pt, font: "Arial", str(12)))
  content((683.0, 785.8), align: (right + horizon), text(size: 7.8pt, font: "Arial", "-5"))
  line((688.0, 785.8), (1177.0, 785.8), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((683.0, 668.9), align: (right + horizon), text(size: 7.8pt, font: "Arial", "-3"))
  line((688.0, 668.9), (1177.0, 668.9), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((683.0, 552.0), align: (right + horizon), text(size: 7.8pt, font: "Arial", "-1"))
  line((688.0, 552.0), (1177.0, 552.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((683.0, 435.0), align: (right + horizon), text(size: 7.8pt, font: "Arial", "1"))
  line((688.0, 435.0), (1177.0, 435.0), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((683.0, 318.1), align: (right + horizon), text(size: 7.8pt, font: "Arial", "3"))
  line((688.0, 318.1), (1177.0, 318.1), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((683.0, 201.2), align: (right + horizon), text(size: 7.8pt, font: "Arial", "5"))
  line((688.0, 201.2), (1177.0, 201.2), stroke: (paint: rgb("#d0d7db"), thickness: 0.45pt))
  content((932.5, 863.0), align: (center + horizon), text(size: 8.4pt, font: "Arial", "入学人数"))
  content(P(360, 452), align: (center + horizon), text(size: 10pt, font: "Arial", "入学人数"))
  content(P(60, 975), align: (left + horizon), text(size: 9pt, font: "Arial", "注：曲线由残差计算"))
})
