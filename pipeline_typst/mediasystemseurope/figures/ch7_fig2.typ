// 图 7.2 报纸广告支出（百万美元）
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 13.04cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 959
#let u = 16.00 / W
#let area = (147, 90, 1120, 945)

#canvas({
  let cols = (
    blue: rgb("#5292ca"),
    orange: rgb("#e77931"),
    grey: rgb("#a5a5a5"),
    yellow: rgb("#f9bd04"),
    navy: rgb("#3f69af"),
  )
  backdrop(W, H, u)
  // blue 柱形
  bars(u, (
    (196, 59, 102, 70),
    (196, 139, 70, 70),
    (527, 139, 29, 70),
    (237, 166, 7, 16),
    (527, 174, 7, 8),
    (196, 218, 165, 70),
    (696, 218, 63, 70),
    (196, 298, 110, 70),
    (703, 298, 78, 70),
    (196, 378, 103, 69),
    (617, 378, 59, 70),
    (256, 413, 7, 8),
    (387, 537, 31, 70),
    (389, 565, 7, 15),
    (196, 616, 66, 70),
    (442, 616, 23, 70),
    (312, 696, 4, 70),
    (196, 776, 112, 70),
  ), cols.blue)
  // orange 柱形
  bars(u, (
    (301, 59, 131, 70),
    (388, 86, 7, 16),
    (269, 139, 82, 69),
    (364, 218, 134, 70),
    (469, 254, 7, 8),
    (309, 298, 152, 70),
    (302, 378, 129, 69),
    (196, 457, 119, 70),
    (265, 616, 58, 70),
    (196, 696, 43, 70),
    (311, 776, 75, 69),
    (196, 855, 139, 70),
  ), cols.orange)
  // grey 柱形
  bars(u, (
    (435, 59, 84, 70),
    (353, 139, 91, 70),
    (500, 218, 98, 70),
    (464, 298, 129, 70),
    (564, 325, 7, 9),
    (434, 378, 80, 70),
    (318, 457, 72, 70),
    (196, 537, 131, 70),
    (282, 564, 8, 16),
    (326, 616, 62, 70),
    (344, 644, 7, 9),
    (389, 776, 60, 70),
    (404, 803, 7, 9),
    (338, 855, 109, 70),
  ), cols.grey)
  // yellow 柱形
  bars(u, (
    (522, 59, 87, 70),
    (581, 94, 7, 8),
    (447, 139, 78, 69),
    (601, 218, 92, 70),
    (596, 298, 104, 70),
    (657, 333, 7, 8),
    (517, 378, 97, 69),
    (329, 537, 55, 69),
    (391, 617, 48, 69),
    (286, 696, 23, 70),
    (451, 776, 41, 69),
    (450, 855, 92, 70),
  ), cols.yellow)
  // navy 柱形
  bars(u, (
    (196, 59, 101, 70),
    (196, 139, 70, 69),
    (527, 139, 29, 69),
    (196, 219, 165, 69),
    (696, 218, 62, 70),
    (729, 255, 8, 7),
    (196, 298, 110, 69),
    (703, 298, 78, 70),
    (196, 378, 103, 69),
    (617, 378, 59, 69),
    (387, 537, 31, 70),
    (388, 564, 8, 16),
    (196, 617, 66, 69),
    (442, 616, 23, 70),
    (218, 644, 8, 16),
    (312, 696, 4, 70),
    (196, 776, 112, 69),
  ), cols.navy)
  T(139, 180.7, u, "克罗地亚", size: 24, anchor: "east")
  T(139, 434.2, u, "斯洛伐克", size: 24, anchor: "east")
  T(139, 741.5, u, "罗马尼亚", size: 24, anchor: "east")
  T(247.0, 96.0, u, "110", size: 18, anchor: "center")
  T(231.0, 176.0, u, "110", size: 18, anchor: "center")
  T(541.5, 176.0, u, "110", size: 18, anchor: "center")
  T(240.5, 176.0, u, "110", size: 18, anchor: "center")
  T(530.5, 180.0, u, "110", size: 18, anchor: "center")
  T(278.5, 255.0, u, "110", size: 18, anchor: "center")
  T(727.5, 255.0, u, "110", size: 18, anchor: "center")
  T(251.0, 335.0, u, "174", size: 18, anchor: "center")
  T(742.0, 335.0, u, "174", size: 18, anchor: "center")
  T(247.5, 414.5, u, "174", size: 18, anchor: "center")
  T(646.5, 415.0, u, "174", size: 18, anchor: "center")
  T(259.5, 419.0, u, "174", size: 18, anchor: "center")
  T(402.5, 574.0, u, "174", size: 18, anchor: "center")
  T(392.5, 574.5, u, "174", size: 18, anchor: "center")
  T(229.0, 653.0, u, "70", size: 18, anchor: "center")
  T(453.5, 653.0, u, "70", size: 18, anchor: "center")
  T(314.0, 733.0, u, "70", size: 18, anchor: "center")
  T(252.0, 813.0, u, "70", size: 18, anchor: "center")
  T(366.5, 96.0, u, "128", size: 18, anchor: "center")
  T(391.5, 96.0, u, "128", size: 18, anchor: "center")
  T(310.0, 175.5, u, "128", size: 18, anchor: "center")
  T(431.0, 255.0, u, "128", size: 18, anchor: "center")
  T(472.5, 260.0, u, "128", size: 18, anchor: "center")
  T(385.0, 335.0, u, "117", size: 18, anchor: "center")
  T(366.5, 414.5, u, "117", size: 18, anchor: "center")
  T(255.5, 494.0, u, "117", size: 18, anchor: "center")
  T(294.0, 653.0, u, "66", size: 18, anchor: "center")
  T(217.5, 733.0, u, "66", size: 18, anchor: "center")
  T(348.5, 812.5, u, "66", size: 18, anchor: "center")
  T(265.5, 892.0, u, "66", size: 18, anchor: "center")
  T(477.0, 96.0, u, "141", size: 18, anchor: "center")
  T(398.5, 176.0, u, "141", size: 18, anchor: "center")
  T(549.0, 255.0, u, "141", size: 18, anchor: "center")
  T(528.5, 335.0, u, "94", size: 18, anchor: "center")
  T(567.5, 331.5, u, "94", size: 18, anchor: "center")
  T(474.0, 415.0, u, "94", size: 18, anchor: "center")
  T(354.0, 494.0, u, "94", size: 18, anchor: "center")
  T(261.5, 574.0, u, "94", size: 18, anchor: "center")
  T(286.0, 574.0, u, "94", size: 18, anchor: "center")
  T(357.0, 653.0, u, "39", size: 18, anchor: "center")
  T(347.5, 650.5, u, "39", size: 18, anchor: "center")
  T(419.0, 813.0, u, "39", size: 18, anchor: "center")
  T(407.5, 809.5, u, "39", size: 18, anchor: "center")
  T(392.5, 892.0, u, "39", size: 18, anchor: "center")
  T(565.5, 96.0, u, "122", size: 18, anchor: "center")
  T(584.5, 100.0, u, "122", size: 18, anchor: "center")
  T(486.0, 175.5, u, "122", size: 18, anchor: "center")
  T(647.0, 255.0, u, "122", size: 18, anchor: "center")
  T(648.0, 335.0, u, "65", size: 18, anchor: "center")
  T(660.5, 339.0, u, "65", size: 18, anchor: "center")
  T(565.5, 414.5, u, "65", size: 18, anchor: "center")
  T(356.5, 573.5, u, "65", size: 18, anchor: "center")
  T(415.0, 653.5, u, "1", size: 18, anchor: "center")
  T(297.5, 733.0, u, "1", size: 18, anchor: "center")
  T(471.5, 812.5, u, "1", size: 18, anchor: "center")
  T(496.0, 892.0, u, "1", size: 18, anchor: "center")
  T(246.5, 96.0, u, "46", size: 18, anchor: "center")
  T(231.0, 175.5, u, "46", size: 18, anchor: "center")
  T(541.5, 175.5, u, "46", size: 18, anchor: "center")
  T(727.0, 255.0, u, "46", size: 18, anchor: "center")
  T(278.5, 255.5, u, "46", size: 18, anchor: "center")
  T(733.0, 260.5, u, "46", size: 18, anchor: "center")
})
