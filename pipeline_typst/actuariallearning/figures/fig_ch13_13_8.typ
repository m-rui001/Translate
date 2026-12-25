// 图 13.8 按 VehBrand 划分的风险暴露与观测频率
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1371, 463, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 60, 55, 340, 360, lw: 0.55pt)
  txt(p, 22, 207.5, [总业务量], size: f(12), rot: -90deg)
  for (xx, lab) in ((70, [B1]), (92, [B2]), (114, [B3]), (136, [B4]), (158, [B5]), (180, [B6]), (202, [B10]), (224, [B11]), (246, [B12]), (268, [B13]), (290, [B14])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0]), (135, [20000]), (190, [40000]), (245, [60000]), (300, [80000])) {
    seg(p, (55, yy), (60, yy), lw: 0.45pt)
    txt(p, 52, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 65.0, 88.7, 360, 90.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 89.5, 113.3, 360, 75.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 114.1, 137.8, 360, 240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 138.6, 162.4, 360, 255.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 163.2, 186.9, 360, 225.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 187.7, 211.5, 360, 255.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 212.3, 236.0, 360, 300.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 236.8, 260.6, 360, 315.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 261.4, 285.1, 360, 240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 285.9, 309.7, 360, 324.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 310.5, 334.2, 360, 345.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  frame(p, 385, 55, 960, 360, lw: 0.55pt)
  txt(p, 672.5, 39, [按汽车品牌分组的总业务量], size: f(16), weight: "bold", anchor: "center")
  txt(p, 672.5, 392, [汽车品牌分组], size: f(12), anchor: "center")
  for (xx, lab) in ((395, [B1]), (443, [B2]), (491, [B3]), (539, [B4]), (587, [B5]), (635, [B6]), (683, [B10]), (731, [B11]), (779, [B12]), (827, [B13]), (875, [B14])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0]), (135, [20000]), (190, [40000]), (245, [60000]), (300, [80000])) {
    seg(p, (380, yy), (385, yy), lw: 0.45pt)
    txt(p, 377, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 390.0, 440.6, 360, 90.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 441.4, 491.9, 360, 75.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 492.7, 543.3, 360, 240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 544.1, 594.7, 360, 255.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 595.5, 646.0, 360, 225.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 646.8, 697.4, 360, 255.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 698.2, 748.7, 360, 300.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 749.5, 800.1, 360, 315.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 800.9, 851.5, 360, 240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 852.3, 902.8, 360, 324.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 903.6, 954.2, 360, 345.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  frame(p, 1010, 55, 1330, 360, lw: 0.55pt)
  txt(p, 1170.0, 39, [按汽车品牌分组的观测频率], size: f(16), weight: "bold", anchor: "center")
  txt(p, 1170.0, 392, [汽车品牌分组], size: f(12), anchor: "center")
  for (xx, lab) in ((1020, [B1]), (1046, [B2]), (1072, [B3]), (1098, [B4]), (1124, [B5]), (1150, [B6]), (1176, [B10]), (1202, [B11]), (1228, [B12]), (1254, [B13]), (1280, [B14])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (135, [0.05]), (190, [0.10]), (245, [0.15]), (300, [0.20])) {
    seg(p, (1005, yy), (1010, yy), lw: 0.45pt)
    txt(p, 1002, yy, lab, size: f(10), anchor: "east")
  }
})
