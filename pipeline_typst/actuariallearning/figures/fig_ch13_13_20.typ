// 图 13.20 VehAge 与 BonusClass 的性别划分风险暴露、观测频率与平均索赔额
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1371, 909, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 70, 80, 420, 410, lw: 0.55pt)
  txt(p, 245.0, 64, [总风险暴露], size: f(13), weight: "bold", anchor: "center")
  txt(p, 245.0, 442, [车辆车龄], size: f(10), anchor: "center")
  txt(p, 32, 245.0, [风险暴露], size: f(10), rot: -90deg)
  for (xx, lab) in ((95, [1]), (140, [2]), (185, [3]), (230, [4]), (275, [5]), (320, [6]), (365, [7])) {
    seg(p, (xx, 410), (xx, 415), lw: 0.45pt)
    txt(p, xx, 424, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((130, [10000]), (190, [8000]), (250, [6000]), (310, [4000]), (370, [2000])) {
    seg(p, (65, yy), (70, yy), lw: 0.45pt)
    txt(p, 62, yy, lab, size: f(8), anchor: "east")
  }
  bar(p, 85, 121, 410, 146, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 85, 121, 410, 240, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 130, 166, 410, 93, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 130, 166, 410, 243, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 175, 211, 410, 81, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 175, 211, 410, 237, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 220, 256, 410, 149, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 220, 256, 410, 228, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 265, 301, 410, 137, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 265, 301, 410, 249, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 310, 346, 410, 128, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 310, 346, 410, 227, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 355, 391, 410, 135, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 355, 391, 410, 207, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  frame(p, 480, 80, 840, 410, lw: 0.55pt)
  txt(p, 660.0, 64, [按车辆车龄分组的观测频率], size: f(13), weight: "bold", anchor: "center")
  txt(p, 660.0, 442, [车辆车龄], size: f(10), anchor: "center")
  txt(p, 442, 245.0, [频率], size: f(10), rot: -90deg)
  for (xx, lab) in ((505, [1]), (550, [2]), (595, [3]), (640, [4]), (685, [5]), (730, [6]), (775, [7])) {
    seg(p, (xx, 410), (xx, 415), lw: 0.45pt)
    txt(p, xx, 424, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((120, [0.00]), (175, [0.01]), (230, [0.02]), (285, [0.03]), (340, [0.04]), (395, [0.05])) {
    seg(p, (475, yy), (480, yy), lw: 0.45pt)
    txt(p, 472, yy, lab, size: f(8), anchor: "east")
  }
  curve(p, ((505,230),(550,220),(595,213),(640,210),(685,212),(730,218),(775,227)), lw: 1.0pt, color: rgb(40,70,190))
  frame(p, 900, 80, 1340, 410, lw: 0.55pt)
  txt(p, 1120.0, 64, [按 VehAge 的平均索赔额], size: f(13), weight: "bold", anchor: "center")
  txt(p, 1120.0, 442, [车辆车龄], size: f(10), anchor: "center")
  txt(p, 862, 245.0, [对数平均索赔额], size: f(10), rot: -90deg)
  for (xx, lab) in ((925, [1]), (980, [2]), (1035, [3]), (1090, [4]), (1145, [5]), (1200, [6]), (1255, [7])) {
    seg(p, (xx, 410), (xx, 415), lw: 0.45pt)
    txt(p, xx, 424, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((120, [14]), (170, [12]), (220, [10]), (270, [8]), (320, [6]), (370, [4])) {
    seg(p, (895, yy), (900, yy), lw: 0.45pt)
    txt(p, 892, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 925, 30, 283, 251, 233, 215, 183, fill: rgb(200,200,200), outs: ())
  boxplot(p, 980, 30, 312, 280, 262, 244, 212, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1035, 30, 286, 254, 236, 218, 186, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1090, 30, 296, 264, 246, 228, 196, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1145, 30, 269, 237, 219, 201, 169, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1200, 30, 299, 267, 249, 231, 199, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1255, 30, 269, 237, 219, 201, 169, fill: rgb(200,200,200), outs: ())
  frame(p, 70, 500, 420, 830, lw: 0.55pt)
  txt(p, 245.0, 484, [总风险暴露], size: f(13), weight: "bold", anchor: "center")
  txt(p, 245.0, 862, [奖惩等级], size: f(10), anchor: "center")
  txt(p, 32, 665.0, [风险暴露], size: f(10), rot: -90deg)
  for (xx, lab) in ((95, [1]), (140, [2]), (185, [3]), (230, [4]), (275, [5]), (320, [6]), (365, [7])) {
    seg(p, (xx, 830), (xx, 835), lw: 0.45pt)
    txt(p, xx, 844, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((550, [10000]), (610, [8000]), (670, [6000]), (730, [4000]), (790, [2000])) {
    seg(p, (65, yy), (70, yy), lw: 0.45pt)
    txt(p, 62, yy, lab, size: f(8), anchor: "east")
  }
  bar(p, 85, 121, 830, 145, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 85, 121, 830, 234, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 130, 166, 830, 150, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 130, 166, 830, 236, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 175, 211, 830, 90, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 175, 211, 830, 215, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 220, 256, 830, 112, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 220, 256, 830, 212, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 265, 301, 830, 114, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 265, 301, 830, 207, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 310, 346, 830, 101, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 310, 346, 830, 243, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 355, 391, 830, 105, fill: rgb(190,190,190), stroke: rgb(80,80,80), lw: 0.3pt)
  bar(p, 355, 391, 830, 226, fill: rgb(60,160,160), stroke: rgb(80,80,80), lw: 0.3pt)
  frame(p, 480, 500, 840, 830, lw: 0.55pt)
  txt(p, 660.0, 484, [按奖惩等级分组的观测频率], size: f(13), weight: "bold", anchor: "center")
  txt(p, 660.0, 862, [奖惩等级], size: f(10), anchor: "center")
  txt(p, 442, 665.0, [频率], size: f(10), rot: -90deg)
  for (xx, lab) in ((505, [1]), (550, [2]), (595, [3]), (640, [4]), (685, [5]), (730, [6]), (775, [7])) {
    seg(p, (xx, 830), (xx, 835), lw: 0.45pt)
    txt(p, xx, 844, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((540, [0.00]), (595, [0.01]), (650, [0.02]), (705, [0.03]), (760, [0.04]), (815, [0.05])) {
    seg(p, (475, yy), (480, yy), lw: 0.45pt)
    txt(p, 472, yy, lab, size: f(8), anchor: "east")
  }
  curve(p, ((505,650),(550,640),(595,633),(640,630),(685,632),(730,638),(775,647)), lw: 1.0pt, color: rgb(40,70,190))
  frame(p, 900, 500, 1340, 830, lw: 0.55pt)
  txt(p, 1120.0, 484, [按 BonusClass 的平均索赔额], size: f(13), weight: "bold", anchor: "center")
  txt(p, 1120.0, 862, [奖惩等级], size: f(10), anchor: "center")
  txt(p, 862, 665.0, [对数平均索赔额], size: f(10), rot: -90deg)
  for (xx, lab) in ((925, [1]), (980, [2]), (1035, [3]), (1090, [4]), (1145, [5]), (1200, [6]), (1255, [7])) {
    seg(p, (xx, 830), (xx, 835), lw: 0.45pt)
    txt(p, xx, 844, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((540, [14]), (590, [12]), (640, [10]), (690, [8]), (740, [6]), (790, [4])) {
    seg(p, (895, yy), (900, yy), lw: 0.45pt)
    txt(p, 892, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 925, 30, 700, 668, 650, 632, 600, fill: rgb(200,200,200), outs: ())
  boxplot(p, 980, 30, 708, 676, 658, 640, 608, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1035, 30, 707, 675, 657, 639, 607, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1090, 30, 701, 669, 651, 633, 601, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1145, 30, 707, 675, 657, 639, 607, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1200, 30, 721, 689, 671, 653, 621, fill: rgb(200,200,200), outs: ())
  boxplot(p, 1255, 30, 709, 677, 659, 641, 609, fill: rgb(200,200,200), outs: ())
})
