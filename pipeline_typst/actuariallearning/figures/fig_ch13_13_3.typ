// 图 13.3 total volumes per area code groups、average area code per regional groups与observed frequency per area code groups按区域组划分
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1367, 463, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 60, 55, 330, 360, lw: 0.55pt)
  txt(p, 195.0, 39, [按区域代码分组的总业务量], size: f(12), weight: "bold", anchor: "center")
  txt(p, 195.0, 392, [区域代码分组], size: f(12), anchor: "center")
  txt(p, 22, 207.5, [总业务量], size: f(12), rot: -90deg)
  for (xx, lab) in ((80, [A]), (125, [B]), (170, [C]), (215, [D]), (260, [E]), (305, [F])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (130, [0.20]), (180, [0.40]), (230, [0.60]), (280, [0.80]), (330, [1.00])) {
    seg(p, (55, yy), (60, yy), lw: 0.45pt)
    txt(p, 52, yy, lab, size: f(10), anchor: "east")
  }
  bar(p, 65.0, 96.7, 360, -5040.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 97.5, 129.2, 360, -8640.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 130.0, 161.7, 360, -9240.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 162.5, 194.2, 360, -8040.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 195.0, 226.7, 360, -5640.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 227.5, 259.2, 360, -2640.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 260.0, 291.7, 360, -1440.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  bar(p, 292.5, 324.2, 360, -840.0, fill: rgb(190,190,190), stroke: rgb(90,90,90), lw: 0.45pt)
  frame(p, 400, 55, 650, 360, lw: 0.55pt)
  txt(p, 525.0, 39, [按地区分组的平均区域代码], size: f(12), weight: "bold", anchor: "center")
  for (xx, lab) in ((420, []), (450, []), (480, []), (510, []), (540, []), (570, [])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (130, [0.20]), (180, [0.40]), (230, [0.60]), (280, [0.80]), (330, [1.00])) {
    seg(p, (395, yy), (400, yy), lw: 0.45pt)
    txt(p, 392, yy, lab, size: f(10), anchor: "east")
  }
  draw.line(p(510,141),p(506,150),p(496,152),p(485,152),p(484,141),p(485,134),p(496,127),p(508,132), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(558,134),p(550,140),p(542,146),p(535,143),p(529,134),p(534,126),p(542,120),p(551,127), close: true, fill: rgb(240,130,40), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(470,181),p(463,190),p(457,198),p(452,191),p(444,181),p(452,169),p(457,167),p(463,173), close: true, fill: rgb(130,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(526,181),p(521,192),p(511,197),p(503,189),p(495,181),p(503,169),p(511,169),p(519,172), close: true, fill: rgb(220,60,50), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(575,189),p(576,200),p(566,201),p(556,196),p(554,189),p(557,180),p(566,179),p(574,179), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(497,237),p(499,246),p(488,246),p(478,245),p(479,237),p(478,230),p(488,226),p(498,227), close: true, fill: rgb(240,130,40), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(556,240),p(554,248),p(542,249),p(530,249),p(531,240),p(530,233),p(542,227),p(555,231), close: true, fill: rgb(240,200,60), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(615,190), p(630,205), p(622,237), p(610,220), close: true, fill: rgb(200,190,150), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  frame(p, 760, 55, 1330, 360, lw: 0.55pt)
  txt(p, 1045.0, 39, [按区域代码分组的观测频率], size: f(12), weight: "bold", anchor: "center")
  txt(p, 1045.0, 392, [分组], size: f(12), anchor: "center")
  txt(p, 722, 207.5, [观测频率], size: f(12), rot: -90deg)
  for (xx, lab) in ((790, [A]), (880, [B]), (970, [C]), (1060, [D]), (1150, [E]), (1240, [F])) {
    seg(p, (xx, 360), (xx, 365), lw: 0.45pt)
    txt(p, xx, 374, lab, size: f(10), anchor: "center")
  }
  for (yy, lab) in ((80, [0.00]), (130, [0.20]), (180, [0.40]), (230, [0.60]), (280, [0.80]), (330, [1.00])) {
    seg(p, (755, yy), (760, yy), lw: 0.45pt)
    txt(p, 752, yy, lab, size: f(10), anchor: "east")
  }
  curve(p, ((790,299),(880,293),(970,276),(1060,259),(1150,292),(1240,293)), lw: 1.0pt, color: rgb(40,70,190))
  draw.circle(p(790,299), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(880,293), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(970,276), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1060,259), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1150,292), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
  draw.circle(p(1240,293), radius: 2.0*u, fill: white, stroke: (paint: rgb(40,70,190), thickness: 0.7pt))
})
