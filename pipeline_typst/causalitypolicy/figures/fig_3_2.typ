// 图 3.2  改革前二年级学生按注册人数划分的班级规模（Grade 2, before 2010）
// 蓝点：实际班级规模；红折线：迈蒙尼德规则（enrollment / ceil(enrollment/25)）。
#import "@preview/cetz:0.5.3"
#set page(width: 16cm, height: 14.12cm, margin: 0pt, fill: white)
#let S = 16cm / 1012
#let P(x, y) = (x, -y)
// 迈蒙尼德规则在若干注册人数处的折点（班级规模=注册人数/班级数，每班上限25人）
#let rule = (
  (10, 10), (25, 12.5), (30, 15), (40, 20), (50, 25), (51, 17), (75, 25), (76, 19),
  (100, 25), (101, 20.2), (125, 25), (126, 21), (150, 25)
)
// 实际班级规模散点（由原图读取的注册人数—班级规模关系，含随机变异）
#let actual = (
  (10, 11), (12, 13), (15, 17.5), (18, 20), (20, 21), (22, 21.3), (24, 24), (25, 15.5), (26, 13.8),
  (27, 17), (28, 17), (29, 15.2), (30, 15), (32, 17), (34, 18.5), (36, 20), (38, 21.5), (40, 22.5),
  (42, 22.2), (44, 22.5), (46, 22), (48, 22.5), (49, 22.1), (50, 22.4), (51, 22), (52, 20), (54, 18.3),
  (55, 18.2), (57, 15.5), (58, 18.3), (60, 18.5), (62, 20), (64, 20.8), (66, 21.2), (68, 21), (70, 21.7),
  (72, 22.8), (74, 21.2), (75, 22.8), (76, 21), (78, 20.3), (80, 20.5), (82, 20), (84, 20.2), (86, 20.5),
  (88, 21.3), (90, 21.2), (92, 21.3), (94, 21.2), (96, 22.5), (98, 22.8), (99, 23.8), (100, 22.8),
  (101, 21), (104, 21.2), (106, 21), (108, 21.5), (112, 21.8), (116, 22.0), (120, 22.2), (122, 22.1),
  (124, 20.5), (126, 20.1), (127, 18.8), (128, 22.0), (131, 21.3), (134, 20.6), (135, 22.2), (137, 23.8),
  (140, 22.5), (142, 23.2), (145, 22.8), (148, 19.8)
)
#let xs(v) = 100 + v / 150 * 860
#let ys(v) = 680 - (v - 10) / 20 * 580
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1012, 893), fill: rgb("#e8eef0"), stroke: none)
  rect(P(48, 52), P(964, 760), fill: rgb("#e8eef0"), stroke: none)
  rect(P(100, 100), P(960, 680), fill: white, stroke: none)
  // 网格
  for v in (10, 15, 20, 25, 30) {
    line(P(100, ys(v)), P(960, ys(v)), stroke: (paint: rgb("#e5e5e5"), thickness: 0.7pt))
    content(P(88, ys(v)), align: (right + horizon), text(size: 10pt, font: "Arial", str(v)))
  }
  // 迈蒙尼德规则折线
  line(
    (xs(10), ys(10)), (xs(25), ys(12.5)), (xs(25), ys(24)), (xs(50), ys(25)), (xs(50), ys(17)),
    (xs(75), ys(25)), (xs(75), ys(19)), (xs(100), ys(25)), (xs(100), ys(20.2)),
    (xs(125), ys(25)), (xs(125), ys(21)), (xs(150), ys(25)),
    stroke: (paint: rgb("#9c3b3b"), thickness: 1.1pt)
  )
  // 实际班级规模散点
  for (e, c) in actual {
    circle(P(xs(e), ys(c)), radius: 2.6, fill: rgb("#1f4e79"), stroke: none)
  }
  // 坐标轴
  for v in (25, 50, 75, 100, 125, 150) {
    content(P(xs(v), 706), align: (center + horizon), text(size: 10pt, font: "Arial", str(v)))
  }
  content(P(530, 752), align: (center + horizon), text(size: 11pt, font: "Arial", "入学人数"))
  content(P(530, 88), align: (center + horizon), text(size: 13pt, font: "Arial", "二年级（2010 年之前）"))
  // 图例
  rect(P(248, 790), P(810, 852), fill: white, stroke: (paint: rgb("#333333"), thickness: 1pt))
  circle(P(272, 821), radius: 2.8, fill: rgb("#1f4e79"), stroke: none)
  content(P(290, 821), align: (left + horizon), text(size: 10.5pt, font: "Arial", "实际班级规模"))
  line(P(470, 821), P(560, 821), stroke: (paint: rgb("#9c3b3b"), thickness: 1.1pt))
  content(P(578, 821), align: (left + horizon), text(size: 10.5pt, font: "Arial", "迈蒙尼德规则"))
})
