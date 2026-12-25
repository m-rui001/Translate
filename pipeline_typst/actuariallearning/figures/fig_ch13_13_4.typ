// 图 13.4 total volumes per vehicle power groups、average vehicle power per regional groups与observed frequency per vehicle power groups按区域组划分
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1367, 463, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 60, 55, 330, 360, lw: 0.55pt)
  txt(p, 195.0, 39, [按车辆功率分组的总业务量], size: f(12), weight: "bold", anchor: "center")
  txt(p, 195.0, 392, [区域代码分组], size: f(12), anchor: "center")
  txt(p, 22, 207.5, [总业务量], size: f(12), rot: -90deg)
  for (xx, lab) in ((80, [4]), (125, [5]), (170, [6]), (215, [7]), (260, [8]), (305, [9]), (350, [10]), (395, [11]), (440, [12]), (485, [13]), (530, [14]), (575, [15])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (130, [0.20]), (180, [0.40]), (230, [0.60]), (280, [0.80]), (330, [1.00])) {
    seg(p, (55, yy), (60, yy), lw: 0.45pt)
    txt(p, 52, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 65.0, 85.9, 360, -5640.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 86.7, 107.5, 360, -7440.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 108.3, 129.2, 360, -9840.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 130.0, 150.9, 360, -8640.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 151.7, 172.5, 360, -6240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 173.3, 194.2, 360, -5640.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 195.0, 215.9, 360, -4440.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 216.7, 237.5, 360, -3840.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 238.3, 259.2, 360, -2040.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 260.0, 280.9, 360, -840.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 281.7, 302.5, 360, -240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 303.3, 324.2, 360, 60.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  frame(p, 400, 55, 650, 360, lw: 0.55pt)
  txt(p, 525.0, 39, [按地区分组的平均区域代码], size: f(12), weight: "bold", anchor: "center")
  for (xx, lab) in ((420, []), (450, []), (480, []), (510, []), (540, []), (570, []), (600, []), (630, []), (660, []), (690, []), (720, []), (750, [])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (130, [0.20]), (180, [0.40]), (230, [0.60]), (280, [0.80]), (330, [1.00])) {
    seg(p, (395, yy), (400, yy), lw: 0.45pt)
    txt(p, 392, yy, lab, size: f(10), anchor: "east")
  }
  draw.line(p(510,141),p(506,150),p(496,152),p(485,152),p(484,141),p(485,134),p(496,127),p(508,132), close: true, fill: rgb(130,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(558,134),p(550,140),p(542,146),p(535,143),p(529,134),p(534,126),p(542,120),p(551,127), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(470,181),p(463,190),p(457,198),p(452,191),p(444,181),p(452,169),p(457,167),p(463,173), close: true, fill: rgb(220,60,50), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(526,181),p(521,192),p(511,197),p(503,189),p(495,181),p(503,169),p(511,169),p(519,172), close: true, fill: rgb(240,130,40), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(575,189),p(576,200),p(566,201),p(556,196),p(554,189),p(557,180),p(566,179),p(574,179), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(497,237),p(499,246),p(488,246),p(478,245),p(479,237),p(478,230),p(488,226),p(498,227), close: true, fill: rgb(130,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(556,240),p(554,248),p(542,249),p(530,249),p(531,240),p(530,233),p(542,227),p(555,231), close: true, fill: rgb(130,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(615,190), p(630,205), p(622,237), p(610,220), close: true, fill: rgb(200,190,150), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  frame(p, 760, 55, 1330, 360, lw: 0.55pt)
  txt(p, 1045.0, 39, [按车辆功率分组的观测频率], size: f(12), weight: "bold", anchor: "center")
  txt(p, 1045.0, 392, [分组], size: f(12), anchor: "center")
  txt(p, 722, 207.5, [观测频率], size: f(12), rot: -90deg)
  for (xx, lab) in ((790, [4]), (880, [5]), (970, [6]), (1060, [7]), (1150, [8]), (1240, [9]), (1330, [10]), (1420, [11]), (1510, [12]), (1600, [13]), (1690, [14]), (1780, [15])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (130, [0.20]), (180, [0.40]), (230, [0.60]), (280, [0.80]), (330, [1.00])) {
    seg(p, (755, yy), (760, yy), lw: 0.45pt)
    txt(p, 752, yy, lab, size: f(10), anchor: "east")
  }
  curve(p, ((790,277),(880,286),(970,290),(1060,245),(1150,265),(1240,259),(1330,267),(1420,277),(1510,256),(1600,265),(1690,253),(1780,260)), lw: 1.0pt, color: rgb(40,70,190))
  draw.circle(p(790,277), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(880,286), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(970,290), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1060,245), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1150,265), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1240,259), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1330,267), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1420,277), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1510,256), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1600,265), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1690,253), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1780,260), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
})
