// 图 5.4 仿真结果（原图 887×858 px，LaTeX 风格上中下三幅子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 858 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 858
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#2c3fa0")
#let c-green = rgb("#1f7a2a")
#let c-red = rgb("#e02018")
#let ink = rgb("#111111")
#let d-dash = (array: (5pt, 4pt))
#let d-dotdash = (array: (6pt, 3pt, 1.2pt, 3pt))

#let path(pts, color, thick: 1.15pt, dash: none) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  let st = if dash == none { (paint: color, thickness: thick, cap: "round", join: "round") } else { (paint: color, thickness: thick, cap: "round", join: "round", dash: dash) }
  draw.line(..xy, stroke: st)
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.9pt + ink)
#let yticks(x0, pairs) = {
  for (py, lab) in pairs {
    draw.line(P(x0, py), P(x0 + 10, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
}
#let xticks(y1, pairs) = {
  for (px, lab) in pairs {
    draw.line(P(px, y1), P(px, y1 - 10), stroke: 0.9pt + ink)
    draw.content(P(px, y1 + 14), text(size: 11pt, lab), anchor: "north")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 113
  let x1 = 879
  let xts = ((113, [0]), (240.7, [0.5]), (368.3, [1]), (496, [1.5]), (623.7, [2]), (751.3, [2.5]), (879, [3]))

  // ============ (a) 状态响应 ============
  frame(x0, 13, x1, 196)
  yticks(x0, ((13, [10]), (74, [0]), (135, [-10]), (196, [-20])))
  for (px, lab) in xts { draw.line(P(px, 196), P(px, 186), stroke: 0.9pt + ink) }
  // \dot x（绿虚线）
  path(((113, 78), (125, 78), (149, 84), (173, 94), (197, 98), (229, 92), (313, 94), (369, 86), (493, 78), (701, 74), (857, 74), (879, 74)), c-green, dash: d-dash)
  // \ddot x（红点划线）
  path(((113, 80), (117, 86), (149, 166), (157, 177), (165, 174), (169, 166), (177, 146), (205, 44), (213, 32), (217, 31), (225, 36), (257, 93), (265, 97), (281, 89), (305, 55), (317, 44), (325, 40), (337, 41), (373, 54), (393, 57), (449, 58), (573, 69), (717, 74), (869, 75), (879, 75)), c-red, dash: d-dotdash)
  // x（蓝实线）
  path(((113, 54), (129, 53), (385, 70), (605, 75), (879, 75)), c-blue)
  // 图例
  draw.rect(P(533, 112), P(850, 172), stroke: 0.8pt + ink, fill: white)
  draw.line(P(541, 130), P(600, 130), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(608, 130), text(size: 11pt)[$x$], anchor: "west")
  draw.line(..(P(645, 130), P(704, 130)), stroke: (paint: c-green, thickness: 1.15pt, dash: d-dash))
  draw.content(P(712, 130), text(size: 11pt)[$dot(x)$], anchor: "west")
  draw.line(..(P(750, 130), P(809, 130)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dotdash))
  draw.content(P(817, 130), text(size: 11pt)[$dot.double(x)$], anchor: "west")
  draw.content(P(496, 238), text(size: 12.5pt)[(a) 状态响应], anchor: "center")
  draw.content(P(40, 104), text(size: 11pt, rotate(-90deg, reflow: true)[$x$]), anchor: "center")

  // ============ (b) \tilde θ 的响应 ============
  frame(x0, 275, x1, 460)
  yticks(x0, ((275, [2]), (336.7, [1.5]), (398.3, [1]), (460, [0.5])))
  for (px, lab) in xts { draw.line(P(px, 460), P(px, 450), stroke: 0.9pt + ink) }
  path(((113, 460), (117, 447), (137, 376), (153, 329), (157, 322), (173, 316), (185, 337), (213, 414), (221, 429), (229, 438), (233, 440), (241, 439), (249, 434), (285, 394), (297, 385), (305, 382), (317, 381), (325, 383), (333, 387), (373, 419), (381, 423), (397, 425), (405, 423), (421, 412), (453, 382), (473, 374), (489, 378), (497, 383), (533, 415), (541, 420), (553, 423), (561, 422), (577, 414), (605, 388), (617, 379), (629, 374), (637, 374), (653, 380), (693, 415), (701, 420), (713, 423), (725, 421), (733, 417), (777, 379), (797, 374), (813, 380), (853, 415), (865, 421), (879, 423)), c-blue)
  draw.content(P(496, 505), text(size: 12.5pt)[(b) $tilde(theta)$ 的响应], anchor: "center")
  draw.content(P(40, 368), text(size: 11pt, rotate(-90deg, reflow: true)[$tilde(theta)$]), anchor: "center")

  // ============ (c) 控制输入 ============
  frame(x0, 542, x1, 720)
  yticks(x0, ((542, [200]), (631, [0]), (720, [-200])))
  xticks(720, xts)
  path(((113, 662), (125, 660), (133, 650), (137, 641), (165, 552), (173, 543), (177, 544), (181, 549), (189, 570), (217, 676), (221, 686), (229, 698), (233, 700), (245, 691), (269, 648), (277, 638), (285, 634), (289, 634), (301, 641), (321, 660), (333, 667), (357, 664), (377, 656), (397, 651), (425, 648), (549, 644), (877, 643), (879, 643)), c-blue)
  draw.content(P(496, 773), text(size: 11pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(496, 818), text(size: 12.5pt)[(c) 控制输入], anchor: "center")
  draw.content(P(40, 630), text(size: 11pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
})
