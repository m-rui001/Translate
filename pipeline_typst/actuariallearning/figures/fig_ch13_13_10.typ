// 图 13.10 按人口密度（对数尺度）划分的风险暴露、地区均值与观测频率
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1367, 463, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 60, 55, 330, 360, lw: 0.55pt)
  txt(p, 195.0, 39, [按密度（对数尺度）分组的总业务量], size: f(12), weight: "bold", anchor: "center")
  txt(p, 195.0, 392, [密度（对数尺度）分组], size: f(12), anchor: "center")
  txt(p, 22, 207.5, [总业务量], size: f(12), rot: -90deg)
  for (xx, lab) in ((70, [0]), (90, [1]), (110, [2]), (130, [3]), (150, [4]), (170, [5]), (190, [6]), (210, [7]), (230, [8]), (250, [9]), (270, [10])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0]), (135, [100000]), (190, [200000]), (245, [300000]), (300, [400000])) {
    seg(p, (55, yy), (60, yy), lw: 0.45pt)
    txt(p, 52, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 65.0, 87.8, 360, 225.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 88.6, 111.5, 360, 255.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 112.3, 135.1, 360, 195.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 135.9, 158.7, 360, 165.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 159.5, 182.4, 360, 150.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 183.2, 206.0, 360, 135.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 206.8, 229.7, 360, 105.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 230.5, 253.3, 360, 150.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 254.1, 276.9, 360, 165.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 277.7, 300.6, 360, 180.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 301.4, 324.2, 360, 195.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  frame(p, 400, 55, 650, 360, lw: 0.55pt)
  txt(p, 525.0, 39, [按地区分组的平均人口密度], size: f(12), weight: "bold", anchor: "center")
  for (xx, lab) in ((410, []), (440, []), (470, []), (500, []), (530, []), (560, []), (590, [])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0]), (135, [2]), (190, [4]), (245, [6]), (300, [8])) {
    seg(p, (395, yy), (400, yy), lw: 0.45pt)
    txt(p, 392, yy, lab, size: f(10), anchor: "east")
  }
  draw.line(p(510,141),p(506,150),p(496,152),p(485,152),p(484,141),p(485,134),p(496,127),p(508,132), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(558,134),p(550,140),p(542,146),p(535,143),p(529,134),p(534,126),p(542,120),p(551,127), close: true, fill: rgb(130,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(470,181),p(463,190),p(457,198),p(452,191),p(444,181),p(452,169),p(457,167),p(463,173), close: true, fill: rgb(240,130,40), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(526,181),p(521,192),p(511,197),p(503,189),p(495,181),p(503,169),p(511,169),p(519,172), close: true, fill: rgb(220,60,50), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(575,189),p(576,200),p(566,201),p(556,196),p(554,189),p(557,180),p(566,179),p(574,179), close: true, fill: rgb(130,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(497,237),p(499,246),p(488,246),p(478,245),p(479,237),p(478,230),p(488,226),p(498,227), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(556,240),p(554,248),p(542,249),p(530,249),p(531,240),p(530,233),p(542,227),p(555,231), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(615,190), p(630,205), p(622,237), p(610,220), close: true, fill: rgb(200,190,150), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  frame(p, 760, 55, 1330, 360, lw: 0.55pt)
  txt(p, 1045.0, 39, [按密度（对数尺度）分组的观测频率], size: f(12), weight: "bold", anchor: "center")
  txt(p, 1045.0, 392, [密度（对数尺度）分组], size: f(12), anchor: "center")
  txt(p, 722, 207.5, [观测频率], size: f(12), rot: -90deg)
  for (xx, lab) in ((780, [0]), (835, [1]), (890, [2]), (945, [3]), (1000, [4]), (1055, [5]), (1110, [6]), (1165, [7]), (1220, [8]), (1275, [9]), (1330, [10])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (135, [0.05]), (190, [0.10]), (245, [0.15]), (300, [0.20])) {
    seg(p, (755, yy), (760, yy), lw: 0.45pt)
    txt(p, 752, yy, lab, size: f(10), anchor: "east")
  }
  curve(p, ((780,299),(835,294),(890,278),(945,253),(1000,240),(1055,253),(1110,278),(1165,294),(1220,299),(1275,300),(1330,300)), lw: 1.0pt, color: rgb(40,70,190))
})
