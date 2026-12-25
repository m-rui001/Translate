// 图 7.5 广播广告支出（%）
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 9.05cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 666
#let u = 16.00 / W
#let area = (172, 120, 1110, 640)

#canvas({
  let cols = (
    blue: rgb("#5292ca"),
    orange: rgb("#e77931"),
    grey: rgb("#a5a5a5"),
    yellow: rgb("#f9bd04"),
    navy: rgb("#3f69af"),
    green: rgb("#69a749"),
  )
  backdrop(W, H, u)
  // blue 柱形
  bars(u, (
    (293, 142, 68, 43),
    (172, 192, 52, 43),
    (347, 192, 34, 43),
    (172, 242, 60, 93),
    (464, 242, 78, 43),
    (401, 291, 40, 44),
    (172, 341, 29, 43),
    (508, 341, 94, 43),
    (328, 391, 63, 43),
    (172, 441, 60, 43),
    (396, 441, 62, 43),
    (308, 491, 44, 43),
    (172, 541, 91, 42),
    (434, 541, 47, 42),
    (285, 590, 33, 44),
  ), cols.blue)
  // orange 柱形
  bars(u, (
    (227, 192, 20, 43),
    (235, 242, 82, 42),
    (235, 292, 36, 42),
    (204, 342, 121, 42),
    (172, 391, 37, 43),
    (235, 441, 44, 43),
    (172, 491, 37, 43),
    (265, 541, 37, 42),
  ), cols.orange)
  // grey 柱形
  bars(u, (
    (172, 142, 53, 43),
    (250, 192, 52, 43),
    (320, 242, 65, 43),
    (273, 291, 75, 44),
    (328, 341, 88, 43),
    (211, 391, 52, 43),
    (281, 441, 55, 43),
    (211, 491, 41, 43),
    (305, 541, 47, 42),
    (172, 590, 54, 44),
  ), cols.grey)
  // yellow 柱形
  bars(u, (
    (227, 142, 64, 43),
    (304, 192, 40, 43),
    (388, 242, 73, 42),
    (351, 292, 48, 42),
    (419, 342, 86, 42),
    (266, 391, 59, 43),
    (338, 441, 56, 43),
    (255, 491, 51, 43),
    (354, 541, 78, 42),
    (228, 591, 54, 42),
  ), cols.yellow)
  // navy 柱形
  bars(u, (
    (293, 142, 68, 43),
    (173, 192, 51, 42),
    (347, 192, 34, 43),
    (173, 242, 59, 92),
    (464, 242, 78, 42),
    (402, 292, 38, 42),
    (173, 342, 28, 42),
    (508, 342, 94, 42),
    (328, 391, 62, 43),
    (173, 441, 59, 43),
    (396, 441, 62, 43),
    (308, 491, 44, 43),
    (173, 541, 90, 42),
    (434, 541, 46, 42),
    (285, 590, 33, 43),
  ), cols.navy)
  // green 柱形
  bars(u, (
    (363, 142, 55, 43),
    (383, 192, 24, 43),
    (545, 242, 85, 42),
    (443, 292, 26, 42),
    (605, 342, 98, 42),
    (393, 391, 70, 43),
    (461, 441, 58, 43),
    (355, 491, 43, 43),
    (483, 541, 36, 42),
    (321, 590, 32, 43),
  ), cols.green)
  T(164, 163.5, u, "保加利亚", size: 24, anchor: "east")
  T(164, 213.4, u, "克罗地亚", size: 24, anchor: "east")
  T(164, 263.2, u, "捷克", size: 24, anchor: "east")
  T(164, 306.8, u, "爱沙尼亚", size: 24, anchor: "east")
  T(164, 362.5, u, "匈牙利", size: 24, anchor: "east")
  T(164, 363.0, u, "拉脱维亚", size: 24, anchor: "east")
  T(164, 412.5, u, "立陶宛", size: 24, anchor: "east")
  T(164, 462.5, u, "波兰", size: 24, anchor: "east")
  T(164, 512.5, u, "罗马尼亚", size: 24, anchor: "east")
  T(164, 562.0, u, "斯洛伐克", size: 24, anchor: "east")
  T(164, 611.8, u, "斯洛文尼亚", size: 24, anchor: "east")
  T(202.0, 290.5, u, "8", size: 18, anchor: "center")
  T(503.0, 265.5, u, "7", size: 18, anchor: "center")
  T(421.0, 315.0, u, "8", size: 18, anchor: "center")
  T(186.5, 364.5, u, "8", size: 18, anchor: "center")
  T(555.0, 364.5, u, "8", size: 18, anchor: "center")
  T(202.0, 464.5, u, "8", size: 18, anchor: "center")
  T(427.0, 464.5, u, "8", size: 18, anchor: "center")
  T(217.5, 564.0, u, "12", size: 18, anchor: "center")
  T(457.5, 564.0, u, "12", size: 18, anchor: "center")
  T(276.0, 265.0, u, "3", size: 18, anchor: "center")
  T(253.0, 315.0, u, "11", size: 18, anchor: "center")
  T(264.5, 365.0, u, "16", size: 18, anchor: "center")
  T(190.5, 414.5, u, "5", size: 18, anchor: "center")
  T(257.0, 464.5, u, "6", size: 18, anchor: "center")
  T(190.5, 514.5, u, "5", size: 18, anchor: "center")
  T(283.5, 564.0, u, "5", size: 18, anchor: "center")
  T(198.5, 165.5, u, "22", size: 18, anchor: "center")
  T(276.0, 215.5, u, "7", size: 18, anchor: "center")
  T(352.5, 265.5, u, "7", size: 18, anchor: "center")
  T(310.5, 315.0, u, "9", size: 18, anchor: "center")
  T(372.0, 364.5, u, "10", size: 18, anchor: "center")
  T(237.0, 414.5, u, "7", size: 18, anchor: "center")
  T(308.5, 464.5, u, "7", size: 18, anchor: "center")
  T(231.5, 514.5, u, "6", size: 18, anchor: "center")
  T(328.5, 564.0, u, "6", size: 18, anchor: "center")
  T(199.0, 614.0, u, "7", size: 18, anchor: "center")
  T(259.0, 165.5, u, "20", size: 18, anchor: "center")
  T(324.0, 215.5, u, "9", size: 18, anchor: "center")
  T(424.5, 265.0, u, "6", size: 18, anchor: "center")
  T(375.0, 315.0, u, "10", size: 18, anchor: "center")
  T(462.0, 365.0, u, "12", size: 18, anchor: "center")
  T(295.5, 414.5, u, "8", size: 18, anchor: "center")
  T(366.0, 464.5, u, "8", size: 18, anchor: "center")
  T(280.5, 514.5, u, "7", size: 18, anchor: "center")
  T(393.0, 564.0, u, "10", size: 18, anchor: "center")
  T(255.0, 614.0, u, "7", size: 18, anchor: "center")
  T(327.0, 165.5, u, "1", size: 18, anchor: "center")
  T(198.5, 215.0, u, "9", size: 18, anchor: "center")
  T(364.0, 215.5, u, "9", size: 18, anchor: "center")
  T(202.5, 290.0, u, "11", size: 18, anchor: "center")
  T(503.0, 265.0, u, "5", size: 18, anchor: "center")
  T(421.0, 315.0, u, "11", size: 18, anchor: "center")
  T(187.0, 365.0, u, "13", size: 18, anchor: "center")
  T(555.0, 365.0, u, "13", size: 18, anchor: "center")
  T(359.0, 414.5, u, "8", size: 18, anchor: "center")
  T(202.5, 464.5, u, "8", size: 18, anchor: "center")
  T(427.0, 464.5, u, "8", size: 18, anchor: "center")
  T(330.0, 514.5, u, "6", size: 18, anchor: "center")
  T(218.0, 564.0, u, "6", size: 18, anchor: "center")
  T(457.0, 564.0, u, "6", size: 18, anchor: "center")
  T(301.5, 613.5, u, "5", size: 18, anchor: "center")
  T(390.5, 165.5, u, "1", size: 18, anchor: "center")
  T(395.0, 215.5, u, "7", size: 18, anchor: "center")
  T(587.5, 265.0, u, "3", size: 18, anchor: "center")
  T(456.0, 315.0, u, "11", size: 18, anchor: "center")
  T(654.0, 365.0, u, "13", size: 18, anchor: "center")
  T(428.0, 414.5, u, "9", size: 18, anchor: "center")
  T(490.0, 464.5, u, "8", size: 18, anchor: "center")
  T(376.5, 514.5, u, "6", size: 18, anchor: "center")
  T(501.0, 564.0, u, "5", size: 18, anchor: "center")
  T(337.0, 613.5, u, "5", size: 18, anchor: "center")
  legend-line(u, (
    (210, 32, 20, cols.blue, "1995"),
    (340, 32, 20, cols.orange, "2000"),
    (470, 32, 20, cols.grey, "2005"),
    (600, 32, 20, cols.yellow, "2010"),
    (730, 32, 20, cols.navy, "2015"),
    (860, 32, 20, cols.green, "2019"),
  ), size: 24)
})
