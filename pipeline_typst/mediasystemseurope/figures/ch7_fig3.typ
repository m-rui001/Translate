// 图 7.3 报刊广告支出（%）
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 7.90cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 581
#let u = 16.00 / W
#let area = (185, 120, 1110, 560)

#canvas({
  let cols = (
    blue: rgb("#5292ca"),
    orange: rgb("#e77931"),
    green: rgb("#8bb273"),
    yellow: rgb("#f9bd04"),
    red: rgb("#be242d"),
    grey: rgb("#a5a5a5"),
  )
  backdrop(W, H, u)
  // blue 柱形
  bars(u, (
    (186, 146, 170, 41),
    (186, 190, 226, 42),
    (186, 234, 167, 42),
    (186, 279, 221, 41),
    (186, 368, 114, 41),
    (186, 457, 166, 41),
  ), cols.blue)
  // orange 柱形
  bars(u, (
    (186, 101, 110, 42),
    (359, 146, 146, 41),
    (415, 190, 224, 42),
    (356, 235, 103, 41),
    (410, 279, 162, 41),
    (186, 323, 172, 42),
    (302, 368, 99, 41),
    (186, 412, 42, 42),
    (355, 456, 69, 42),
    (186, 501, 103, 42),
  ), cols.orange)
  // green 柱形
  bars(u, (
    (299, 101, 93, 42),
    (508, 146, 143, 42),
    (641, 190, 207, 42),
    (461, 234, 157, 42),
    (575, 279, 157, 42),
    (361, 323, 75, 42),
    (404, 368, 108, 41),
    (231, 412, 107, 42),
    (427, 456, 52, 42),
    (291, 501, 113, 42),
  ), cols.green)
  // yellow 柱形
  bars(u, (
    (394, 101, 98, 42),
    (653, 146, 86, 41),
    (851, 190, 129, 42),
    (620, 235, 124, 41),
    (735, 279, 73, 41),
    (439, 323, 106, 42),
    (515, 368, 68, 41),
    (341, 412, 31, 42),
    (482, 457, 89, 41),
    (407, 501, 176, 42),
  ), cols.yellow)
  // red 柱形
  bars(u, (
    (495, 101, 69, 42),
    (742, 146, 60, 41),
    (983, 190, 101, 42),
    (747, 235, 88, 41),
    (811, 279, 54, 42),
    (548, 323, 75, 42),
    (586, 368, 43, 41),
    (375, 412, 17, 42),
    (574, 456, 59, 42),
    (586, 501, 74, 42),
  ), cols.red)
  // grey 柱形
  bars(u, (
    (565, 101, 38, 42),
    (803, 146, 40, 42),
    (838, 234, 58, 42),
    (868, 279, 29, 42),
    (626, 323, 49, 42),
    (631, 368, 24, 41),
    (394, 412, 8, 42),
    (634, 456, 23, 42),
    (663, 501, 49, 42),
  ), cols.grey)
  T(177, 122.0, u, "保加利亚", size: 24, anchor: "east")
  T(177, 166.7, u, "克罗地亚", size: 24, anchor: "east")
  T(177, 211.0, u, "捷克", size: 24, anchor: "east")
  T(177, 255.2, u, "爱沙尼亚", size: 24, anchor: "east")
  T(177, 299.5, u, "匈牙利", size: 24, anchor: "east")
  T(177, 300.0, u, "拉脱维亚", size: 24, anchor: "east")
  T(177, 344.0, u, "立陶宛", size: 24, anchor: "east")
  T(177, 388.5, u, "波兰", size: 24, anchor: "east")
  T(177, 433.0, u, "罗马尼亚", size: 24, anchor: "east")
  T(177, 477.2, u, "斯洛伐克", size: 24, anchor: "east")
  T(177, 522.0, u, "斯洛文尼亚", size: 24, anchor: "east")
  T(299.0, 213.0, u, "46", size: 18, anchor: "center")
  T(269.5, 257.0, u, "61", size: 18, anchor: "center")
  T(296.5, 301.5, u, "45", size: 18, anchor: "center")
  T(243.0, 390.5, u, "31", size: 18, anchor: "center")
  T(269.0, 479.5, u, "45", size: 18, anchor: "center")
  T(432.0, 168.5, u, "30", size: 18, anchor: "center")
  T(527.0, 213.0, u, "40", size: 18, anchor: "center")
  T(407.5, 257.5, u, "60", size: 18, anchor: "center")
  T(491.0, 301.5, u, "28", size: 18, anchor: "center")
  T(272.0, 346.0, u, "47", size: 18, anchor: "center")
  T(351.5, 390.5, u, "27", size: 18, anchor: "center")
  T(389.5, 479.0, u, "19", size: 18, anchor: "center")
  T(237.5, 524.0, u, "28", size: 18, anchor: "center")
  T(345.5, 124.0, u, "22", size: 18, anchor: "center")
  T(579.5, 169.0, u, "25", size: 18, anchor: "center")
  T(744.5, 213.0, u, "39", size: 18, anchor: "center")
  T(539.5, 257.0, u, "56", size: 18, anchor: "center")
  T(653.5, 302.0, u, "43", size: 18, anchor: "center")
  T(398.5, 346.0, u, "21", size: 18, anchor: "center")
  T(458.0, 390.5, u, "29", size: 18, anchor: "center")
  T(284.5, 435.0, u, "29", size: 18, anchor: "center")
  T(453.0, 479.0, u, "15", size: 18, anchor: "center")
  T(347.5, 524.0, u, "31", size: 18, anchor: "center")
  T(443.0, 124.0, u, "18", size: 18, anchor: "center")
  T(696.0, 168.5, u, "27", size: 18, anchor: "center")
  T(915.5, 213.0, u, "24", size: 18, anchor: "center")
  T(682.0, 257.5, u, "35", size: 18, anchor: "center")
  T(771.5, 301.5, u, "34", size: 18, anchor: "center")
  T(492.0, 346.0, u, "29", size: 18, anchor: "center")
  T(549.0, 390.5, u, "19", size: 18, anchor: "center")
  T(356.5, 435.0, u, "9", size: 18, anchor: "center")
  T(526.5, 479.5, u, "25", size: 18, anchor: "center")
  T(495.0, 524.0, u, "48", size: 18, anchor: "center")
  T(529.5, 124.0, u, "33", size: 18, anchor: "center")
  T(772.0, 168.5, u, "19", size: 18, anchor: "center")
  T(1033.5, 213.0, u, "17", size: 18, anchor: "center")
  T(791.0, 257.5, u, "28", size: 18, anchor: "center")
  T(838.0, 302.0, u, "15", size: 18, anchor: "center")
  T(585.5, 346.0, u, "21", size: 18, anchor: "center")
  T(607.5, 390.5, u, "12", size: 18, anchor: "center")
  T(383.5, 435.0, u, "5", size: 18, anchor: "center")
  T(603.5, 479.0, u, "16", size: 18, anchor: "center")
  T(623.0, 524.0, u, "21", size: 18, anchor: "center")
  T(584.0, 124.0, u, "3", size: 18, anchor: "center")
  T(823.0, 169.0, u, "11", size: 18, anchor: "center")
  T(867.0, 257.0, u, "20", size: 18, anchor: "center")
  T(882.5, 302.0, u, "9", size: 18, anchor: "center")
  T(650.5, 346.0, u, "14", size: 18, anchor: "center")
  T(643.0, 390.5, u, "7", size: 18, anchor: "center")
  T(398.0, 435.0, u, "3", size: 18, anchor: "center")
  T(645.5, 479.0, u, "6", size: 18, anchor: "center")
  T(687.5, 524.0, u, "14", size: 18, anchor: "center")
  legend-line(u, (
    (208, 30, 20, cols.blue, "1995"),
    (338, 30, 20, cols.orange, "2000"),
    (468, 30, 20, cols.green, "2005"),
    (598, 30, 20, cols.yellow, "2010*"),
    (728, 30, 20, cols.red, "2015"),
    (858, 30, 20, cols.grey, "2019"),
  ), size: 24)
})
