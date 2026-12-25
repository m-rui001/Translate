// 图 4.4 闭环系统输出角度（原图 887×833 px，LaTeX 风格上下两幅子图，单条蓝线）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 833 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 833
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
  let x0 = 75
  let x1 = 874
  let xts = ((75, [0]), (341.3, [5]), (607.7, [10]), (874, [15]))

  // ============ (a) 粗系统输出角度 ============
  frame(x0, 9, x1, 307)
  yticks(x0, ((9, [3]), (58.7, [2]), (108.3, [1]), (158, [0]), (207.7, [-1]), (257.3, [-2]), (307, [-3])))
  xticks(307, xts)
  path(((75, 110), (87, 108), (99, 95), (111, 85), (123, 94), (135, 118), (147, 150), (159, 180), (171, 205), (183, 222), (195, 228), (207, 229), (219, 223), (231, 210), (243, 196), (255, 172), (267, 150), (279, 128), (291, 105), (303, 85), (315, 68), (327, 56), (339, 48), (351, 46), (363, 49), (375, 58), (387, 72), (399, 91), (411, 112), (423, 135), (435, 160), (447, 184), (459, 208), (471, 229), (483, 246), (495, 259), (507, 267), (519, 269), (531, 266), (543, 257), (555, 244), (567, 226), (579, 204), (591, 180), (603, 156), (615, 132), (627, 108), (639, 88), (651, 70), (663, 57), (675, 50), (687, 48), (699, 51), (711, 60), (723, 74), (735, 92), (747, 114), (759, 138), (771, 162), (783, 186), (795, 210), (807, 231), (819, 248), (831, 260), (843, 268), (855, 269), (867, 266), (874, 260)), c-blue)
  draw.content(P(472, 374), text(size: 11pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(472, 428), text(size: 12.5pt)[(a) 粗系统输出角], anchor: "center")
  draw.content(P(35, 158), text(size: 11pt, rotate(-90deg, reflow: true)[$theta_1$]), anchor: "center")

  // ============ (b) 细系统输出角度 ============
  frame(x0, 439, x1, 737)
  yticks(x0, ((439, [0.5]), (538.3, [0]), (637.7, [-0.5]), (737, [-1])))
  xticks(737, xts)
  path(((75, 636), (87, 640), (95, 650), (105, 658), (111, 655), (123, 628), (135, 582), (147, 540), (159, 510), (171, 492), (183, 484), (195, 483), (207, 487), (219, 493), (243, 505), (267, 516), (291, 522), (315, 529), (339, 532), (375, 535), (411, 537), (459, 538), (557, 539), (700, 539), (874, 539)), c-blue)
  draw.content(P(472, 790), text(size: 11pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(472, 824), text(size: 12.5pt)[(b) 细系统输出角], anchor: "center")
  draw.content(P(32, 600), text(size: 11pt, rotate(-90deg, reflow: true)[$theta_2$]), anchor: "center")
})
