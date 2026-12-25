// 图 13.2 Exposure 直方图、箱线图与观测索赔次数
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1367, 450, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 70, 60, 420, 360, lw: 0.55pt)
  txt(p, 245.0, 44, [Exposure 直方图], size: f(12), weight: "bold", anchor: "center")
  txt(p, 245.0, 392, [风险暴露], size: f(12), anchor: "center")
  txt(p, 32, 210.0, [频率], size: f(12), rot: -90deg)
  for (xx, lab) in ((80, [0.0]), (135, [0.2]), (190, [0.4]), (245, [0.6]), (300, [0.8]), (355, [1.0])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((90, [10]), (140, [8]), (190, [6]), (240, [4]), (290, [2]), (340, [0])) {
    seg(p, (65, yy), (70, yy), lw: 0.45pt)
    txt(p, 62, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 75.0, 95.5, 360, -8490.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 96.2, 116.7, 360, -35040.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 117.5, 137.9, 360, -70440.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 138.8, 159.2, 360, -82240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 160.0, 180.4, 360, -64540.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 181.2, 201.7, 360, -46840.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 202.5, 222.9, 360, -35040.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 223.8, 244.2, 360, -27665.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 245.0, 265.4, 360, -20290.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 266.2, 286.7, 360, -17340.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 287.5, 307.9, 360, -12915.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 308.8, 329.2, 360, -11440.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 330.0, 350.4, 360, -9965.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 351.2, 371.7, 360, -8490.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 372.5, 392.9, 360, -7015.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 393.8, 414.2, 360, -5540.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  frame(p, 500, 60, 820, 360, lw: 0.55pt)
  txt(p, 660.0, 44, [Exposure 箱线图], size: f(12), weight: "bold", anchor: "center")
  txt(p, 660.0, 392, [风险暴露], size: f(12), anchor: "center")
  for (xx, lab) in ((530, [0]), (590, [100000]), (650, [200000]), (710, [300000])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((90, [10]), (140, [8]), (190, [6]), (240, [4]), (290, [2]), (340, [0])) {
    seg(p, (495, yy), (500, yy), lw: 0.45pt)
    txt(p, 492, yy, lab, size: f(10), anchor: "east")
  }
  boxplot(p, 650, 180, 350, 250, 140, 110, 70, fill: rgb(200,200,200))
  frame(p, 900, 60, 1300, 360, lw: 0.55pt)
  txt(p, 1100.0, 44, [索赔次数直方图], size: f(12), weight: "bold", anchor: "center")
  txt(p, 1100.0, 392, [索赔次数], size: f(12), anchor: "center")
  for (xx, lab) in ((930, [0]), (1020, [1]), (1110, [2]), (1200, [3])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((90, [50000]), (140, [40000]), (190, [30000]), (240, [20000]), (290, [10000]), (340, [0])) {
    seg(p, (895, yy), (900, yy), lw: 0.45pt)
    txt(p, 892, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 920, 990, 360, -120, fill: rgb(180,180,180), stroke: rgb(90,90,90))
  bar(p, 1010, 1080, 360, 216, fill: rgb(180,180,180), stroke: rgb(90,90,90))
  bar(p, 1100, 1170, 360, 336, fill: rgb(180,180,180), stroke: rgb(90,90,90))
  bar(p, 1190, 1260, 360, 353, fill: rgb(180,180,180), stroke: rgb(90,90,90))
})
