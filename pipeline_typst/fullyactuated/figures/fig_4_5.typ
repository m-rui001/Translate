// 图 4.5 控制输入（原图 887×819 px，LaTeX 风格上下两幅子图，单条蓝线）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 819 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 819
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#3b55b0")
#let ink = rgb("#111111")

#let path(pts, color, thick: 1.15pt) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  draw.line(..xy, stroke: (paint: color, thickness: thick, cap: "round", join: "round"))
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.9pt + ink)
#let yticks(x0, pairs) = {
  for (py, lab) in pairs {
    draw.line(P(x0, py), P(x0 + 10, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 10.5pt, lab), anchor: "east")
  }
}
#let xticks(y1, pairs) = {
  for (px, lab) in pairs {
    draw.line(P(px, y1), P(px, y1 - 10), stroke: 0.9pt + ink)
    draw.content(P(px, y1 + 14), text(size: 10.5pt, lab), anchor: "north")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 85
  let x1 = 875
  let xts = ((85, [0]), (348.3, [5]), (611.7, [10]), (875, [15]))

  // ============ (a) 控制输入 1 ============
  frame(x0, 9, x1, 303)
  yticks(x0, ((9, [600]), (67.8, [400]), (126.6, [200]), (185.4, [0]), (244.2, [-200]), (303, [-400])))
  xticks(303, xts)
  path(((85, 165), (91, 164), (95, 151), (100, 114), (103, 107), (108, 154), (113, 218), (116, 230), (121, 195), (127, 94), (130, 54), (135, 26), (139, 48), (145, 144), (153, 273), (159, 299), (165, 270), (175, 184), (183, 144), (187, 138), (195, 141), (217, 178), (227, 189), (235, 191), (249, 172), (265, 126), (275, 110), (287, 120), (309, 180), (317, 191), (327, 194), (341, 186), (365, 163), (391, 123), (399, 117), (405, 120), (417, 148), (437, 224), (445, 235), (457, 220), (475, 170), (489, 154), (497, 154), (519, 167), (555, 203), (565, 205), (575, 190), (595, 121), (605, 99), (611, 99), (617, 108), (637, 171), (651, 195), (671, 188), (695, 164), (729, 118), (735, 120), (743, 134), (763, 210), (775, 234), (783, 229), (803, 176), (817, 155), (827, 154), (839, 160), (871, 186), (875, 188)), c-blue)
  draw.content(P(480, 365), text(size: 11pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(480, 408), text(size: 12.5pt)[(a) 控制输入 1], anchor: "center")
  draw.content(P(42, 158), text(size: 11pt, rotate(-90deg, reflow: true)[$u_1$]), anchor: "center")

  // ============ (b) 控制输入 2 ============
  frame(x0, 433, x1, 726)
  yticks(x0, ((433, [-2700]), (491.6, [-2750]), (550.2, [-2800]), (608.8, [-2850]), (667.4, [-2900]), (726, [-2950])))
  xticks(726, xts)
  path(((85, 548), (88, 547), (95, 549), (100, 542), (109, 500), (112, 486), (118, 476), (124, 496), (136, 580), (145, 658), (151, 682), (157, 691), (160, 691), (170, 670), (184, 656), (196, 648), (211, 650), (229, 660), (244, 669), (271, 679), (313, 684), (391, 685), (490, 690), (559, 690), (664, 685), (740, 686), (800, 689), (871, 690), (875, 690)), c-blue)
  draw.content(P(480, 778), text(size: 11pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(480, 808), text(size: 12.5pt)[(b) 控制输入 2], anchor: "center")
  draw.content(P(38, 582), text(size: 11pt, rotate(-90deg, reflow: true)[$u_2$]), anchor: "center")
})
