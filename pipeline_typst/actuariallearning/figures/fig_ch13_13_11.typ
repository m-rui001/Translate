// 图 13.11 风险暴露直方图与法国各地区观测索赔频率
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1367, 459, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 60, 55, 330, 360, lw: 0.55pt)
  txt(p, 195.0, 39, [Exposure 直方图], size: f(12), weight: "bold", anchor: "center")
  txt(p, 195.0, 392, [风险暴露], size: f(12), anchor: "center")
  txt(p, 22, 207.5, [对数密度], size: f(12), rot: -90deg)
  for (xx, lab) in ((70, []), (120, []), (170, []), (220, []), (270, []), (320, [])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((5e-05, [0e+00]), (4e-05, [1e-05]), (3e-05, [2e-05]), (2e-05, [3e-05]), (1e-05, [4e-05]), (0, [5e-05])) {
    seg(p, (55, yy), (60, yy), lw: 0.45pt)
    txt(p, 52, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 65.0, 85.9, 360, 300.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 86.7, 107.5, 360, 210.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 108.3, 129.2, 360, 150.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 130.0, 150.9, 360, 105.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 151.7, 172.5, 360, 120.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 173.3, 194.2, 360, 180.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 195.0, 215.9, 360, 210.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 216.7, 237.5, 360, 240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 238.3, 259.2, 360, 270.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 260.0, 280.9, 360, 285.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 281.7, 302.5, 360, 300.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 303.3, 324.2, 360, 315.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  frame(p, 400, 55, 960, 360, lw: 0.55pt)
  txt(p, 680.0, 39, [按地区分组的总业务量], size: f(12), weight: "bold", anchor: "center")
  txt(p, 680.0, 392, [地区分组], size: f(12), anchor: "center")
  txt(p, 362, 207.5, [总业务量], size: f(12), rot: -90deg)
  for (xx, lab) in ((415, []), (460, []), (505, []), (550, []), (595, []), (640, []), (685, []), (730, []), (775, []), (820, []), (865, [])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (135, [0.05]), (190, [0.10]), (245, [0.15]), (300, [0.20])) {
    seg(p, (395, yy), (400, yy), lw: 0.45pt)
    txt(p, 392, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 410.0, 458.3, 360, 182.3, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 459.1, 507.4, 360, 160.1, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 508.2, 556.5, 360, 165.6, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 557.3, 605.6, 360, 156.1, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 606.4, 654.7, 360, 131.7, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 655.5, 703.7, 360, 149.8, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 704.5, 752.8, 360, 220.5, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 753.6, 801.9, 360, 213.5, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 802.7, 851.0, 360, 185.4, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 851.8, 900.1, 360, 193.2, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 900.9, 949.2, 360, 124.4, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  curve(p, ((440,195),(485,161),(530,185),(575,220),(620,137),(665,152),(710,219),(755,233),(800,173),(845,240),(890,200)), lw: 0.9pt, dash: (3pt,3pt), color: rgb(120,120,120))
  frame(p, 1000, 55, 1330, 360, lw: 0.55pt)
  txt(p, 1165.0, 39, [按地区分组的观测频率], size: f(12), weight: "bold", anchor: "center")
  txt(p, 1165.0, 392, [地区分组], size: f(12), anchor: "center")
  txt(p, 962, 207.5, [观测频率], size: f(12), rot: -90deg)
  for (xx, lab) in ((1010, []), (1040, []), (1070, []), (1100, []), (1130, []), (1160, []), (1190, []), (1220, []), (1250, []), (1280, [])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (135, [0.05]), (190, [0.10]), (245, [0.15]), (300, [0.20])) {
    seg(p, (995, yy), (1000, yy), lw: 0.45pt)
    txt(p, 992, yy, lab, size: f(10), anchor: "east")
  }
  draw.line(p(1143,141),p(1138,150),p(1125,152),p(1110,152),p(1108,141),p(1109,134),p(1125,127),p(1141,132), close: true, fill: rgb(220,60,50), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(1210,134),p(1199,140),p(1189,146),p(1179,143),p(1170,134),p(1178,126),p(1189,120),p(1202,127), close: true, fill: rgb(240,130,40), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(1089,181),p(1079,190),p(1071,198),p(1063,191),p(1052,181),p(1063,169),p(1071,167),p(1079,173), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(1167,181),p(1159,192),p(1146,197),p(1134,189),p(1123,181),p(1135,169),p(1146,169),p(1157,172), close: true, fill: rgb(130,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(1235,189),p(1235,200),p(1221,201),p(1208,196),p(1206,189),p(1209,180),p(1221,179),p(1233,179), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(1127,237),p(1129,246),p(1114,246),p(1099,245),p(1101,237),p(1099,230),p(1114,226),p(1128,227), close: true, fill: rgb(240,130,40), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(1208,240),p(1205,248),p(1189,249),p(1173,249),p(1173,240),p(1172,233),p(1189,227),p(1207,231), close: true, fill: rgb(220,60,50), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(1300,190), p(1315,205), p(1307,237), p(1295,220), close: true, fill: rgb(200,190,150), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
})
