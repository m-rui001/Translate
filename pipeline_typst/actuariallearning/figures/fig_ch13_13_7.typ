// 图 13.7 按 BonusMalus 水平划分的风险暴露、地区均值与观测频率
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1367, 463, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 60, 55, 330, 360, lw: 0.55pt)
  txt(p, 195.0, 39, [按奖惩等级分组的总业务量], size: f(12), weight: "bold", anchor: "center")
  txt(p, 195.0, 392, [奖惩等级], size: f(12), anchor: "center")
  txt(p, 22, 207.5, [总业务量], size: f(12), rot: -90deg)
  for (xx, lab) in ((70, [50]), (92, [60]), (114, [70]), (136, [80]), (158, [90]), (180, [100]), (202, [110]), (224, [120]), (246, [130]), (268, [140]), (290, [150])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0]), (135, [20000]), (190, [40000]), (245, [60000]), (300, [80000])) {
    seg(p, (55, yy), (60, yy), lw: 0.45pt)
    txt(p, 52, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 65.0, 87.8, 360, 150.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 88.6, 111.5, 360, 240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 112.3, 135.1, 360, 285.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 135.9, 158.7, 360, 315.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 159.5, 182.4, 360, 330.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 183.2, 206.0, 360, 342.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 206.8, 229.7, 360, 351.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 230.5, 253.3, 360, 354.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 254.1, 276.9, 360, 357.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 277.7, 300.6, 360, 357.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 301.4, 324.2, 360, 360.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  frame(p, 400, 55, 650, 360, lw: 0.55pt)
  txt(p, 525.0, 39, [按地区分组的平均奖惩等级], size: f(12), weight: "bold", anchor: "center")
  for (xx, lab) in ((410, []), (440, []), (470, []), (500, []), (530, []), (560, []), (590, [])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0]), (135, [10]), (190, [20]), (245, [30]), (300, [40])) {
    seg(p, (395, yy), (400, yy), lw: 0.45pt)
    txt(p, 392, yy, lab, size: f(10), anchor: "east")
  }
  draw.line(p(510,141),p(506,150),p(496,152),p(485,152),p(484,141),p(485,134),p(496,127),p(508,132), close: true, fill: rgb(220,60,50), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(558,134),p(550,140),p(542,146),p(535,143),p(529,134),p(534,126),p(542,120),p(551,127), close: true, fill: rgb(240,130,40), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(470,181),p(463,190),p(457,198),p(452,191),p(444,181),p(452,169),p(457,167),p(463,173), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(526,181),p(521,192),p(511,197),p(503,189),p(495,181),p(503,169),p(511,169),p(519,172), close: true, fill: rgb(130,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(575,189),p(576,200),p(566,201),p(556,196),p(554,189),p(557,180),p(566,179),p(574,179), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(497,237),p(499,246),p(488,246),p(478,245),p(479,237),p(478,230),p(488,226),p(498,227), close: true, fill: rgb(240,130,40), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(556,240),p(554,248),p(542,249),p(530,249),p(531,240),p(530,233),p(542,227),p(555,231), close: true, fill: rgb(220,60,50), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(615,190), p(630,205), p(622,237), p(610,220), close: true, fill: rgb(200,190,150), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  frame(p, 760, 55, 1330, 360, lw: 0.55pt)
  txt(p, 1045.0, 39, [按奖惩等级分组的观测频率], size: f(12), weight: "bold", anchor: "center")
  txt(p, 1045.0, 392, [奖惩等级分组], size: f(12), anchor: "center")
  txt(p, 722, 207.5, [观测频率], size: f(12), rot: -90deg)
  for (xx, lab) in ((780, [50]), (835, [60]), (890, [70]), (945, [80]), (1000, [90]), (1055, [100]), (1110, [110]), (1165, [120]), (1220, [130]), (1275, [140]), (1330, [150])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (135, [0.05]), (190, [0.10]), (245, [0.15]), (300, [0.20])) {
    seg(p, (755, yy), (760, yy), lw: 0.45pt)
    txt(p, 752, yy, lab, size: f(10), anchor: "east")
  }
  curve(p, ((780,200),(835,204),(890,214),(945,228),(1000,242),(1055,254),(1110,260),(1165,258),(1220,250),(1275,236),(1330,221)), lw: 1.0pt, color: rgb(40,70,190))
})
