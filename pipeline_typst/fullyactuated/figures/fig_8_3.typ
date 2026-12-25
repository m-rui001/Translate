// 图 8.3 仿真结果（原图 886×826 px，MATLAB 风格三幅纵排子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 826 / 886) * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, fill: black, lang: "en")

#let PW = 886
#let PH = 826
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb("#de2f28")
#let c-blue = rgb("#2c3fa0")
#let c-green = rgb("#4fb53f")
#let c-cyan = rgb("#6cc8c4")
#let c-black = rgb("#111111")
#let c-magenta = rgb("#b74cad")
#let ink = rgb("#111111")

#let path(pts, color, thick: 1.15pt) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  draw.line(..xy, stroke: (paint: color, thickness: thick, cap: "round", join: "round"))
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.8pt + ink)
#let yticks(x0, pairs) = {
  for (py, lab) in pairs {
    draw.line(P(x0, py), P(x0 + 9, py), stroke: 0.8pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
}
#let xticks(y1) = {
  for (i, px) in (90, 168, 246, 324, 402, 480, 558, 636, 714, 792, 870).enumerate() {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.8pt + ink)
    draw.content(P(px, y1 + 13), text(size: 11pt, str(i * 2)), anchor: "north")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 90
  let x1 = 870

  // ============ (a) x1~x3 ============
  frame(x0, 11, x1, 211)
  yticks(x0, ((11, [2]), (51, [1]), (91, [0]), (131, [-1]), (171, [-2])))
  xticks(211)
  // 图例
  draw.rect(P(548, 25), P(845, 70), stroke: 0.8pt + ink, fill: white)
  let items1 = ((c-red, [$x_1$]), (c-blue, [$x_2$]), (c-green, [$x_3$]))
  for (i, it) in items1.enumerate() {
    let cx = 558 + i * 96
    draw.line(P(cx, 48), P(cx + 40, 48), stroke: (paint: it.at(0), thickness: 1.2pt))
    draw.content(P(cx + 46, 48), text(size: 11pt, it.at(1)), anchor: "west")
  }
  // x1（红）
  path(((90, 52), (122, 50), (158, 42), (178, 42), (198, 46), (250, 66), (298, 80), (334, 86), (386, 89), (500, 91), (870, 91)), c-red)
  // x2（蓝）
  path(((90, 71), (98, 72), (102, 76), (122, 107), (134, 114), (142, 114), (182, 86), (194, 80), (214, 74), (254, 74), (314, 86), (354, 88), (358, 90), (422, 90), (600, 91), (870, 91)), c-blue)
  // x3（绿）
  path(((90, 199), (96, 196), (102, 192), (106, 176), (110, 148), (114, 95), (118, 58), (122, 40), (126, 36), (130, 40), (134, 48), (140, 68), (148, 104), (156, 126), (162, 134), (170, 138), (182, 140), (214, 138), (234, 134), (250, 127), (286, 106), (310, 98), (334, 94), (370, 92), (482, 91), (870, 90)), c-green)
  draw.content(P(42, 111), text(size: 11pt, rotate(-90deg, reflow: true)[$x_(1 tilde 3)$]), anchor: "center")

  // ============ (b) z^(0~5) ============
  frame(x0, 270, x1, 478)
  yticks(x0, ((270, [8]), (322, [4]), (374, [0]), (426, [-4]), (478, [-8])))
  xticks(478)
  // 图例（两行三列）
  draw.rect(P(548, 282), P(845, 365), stroke: 0.8pt + ink, fill: white)
  let row1 = ((c-red, [$z$]), (c-blue, [$dot(z)$]), (c-green, [$dot.double(z)$]))
  let row2 = ((c-cyan, [$z^((3))$]), (c-black, [$z^((4))$]), (c-magenta, [$z^((5))$]))
  for (i, it) in row1.enumerate() {
    let cx = 556 + i * 96
    draw.line(P(cx, 303), P(cx + 40, 303), stroke: (paint: it.at(0), thickness: 1.2pt))
    draw.content(P(cx + 46, 303), text(size: 11pt, it.at(1)), anchor: "west")
  }
  for (i, it) in row2.enumerate() {
    let cx = 556 + i * 96
    draw.line(P(cx, 343), P(cx + 40, 343), stroke: (paint: it.at(0), thickness: 1.2pt))
    draw.content(P(cx + 46, 343), text(size: 11pt, it.at(1)), anchor: "west")
  }
  // z（红）
  path(((90, 360), (96, 360), (150, 358), (198, 360), (228, 363), (264, 368), (300, 370), (340, 372), (400, 374), (870, 374)), c-red)
  // zdot（蓝）
  path(((90, 374), (102, 374), (114, 372), (144, 372), (162, 374), (180, 376), (204, 378), (228, 378), (270, 378), (294, 377), (318, 376), (348, 376), (400, 374), (870, 374)), c-blue)
  // zddot（绿）
  path(((90, 374), (96, 372), (114, 370), (126, 372), (144, 376), (162, 378), (180, 379), (198, 378), (216, 375), (234, 373), (276, 375), (340, 374), (870, 374)), c-green)
  // z^(3)（青）
  path(((90, 364), (96, 365), (102, 367), (114, 376), (126, 382), (138, 384), (150, 380), (168, 374), (180, 372), (192, 369), (204, 370), (228, 371), (240, 372), (264, 374), (340, 374), (870, 374)), c-cyan)
  // z^(4)（黑）
  path(((90, 376), (94, 379), (98, 386), (102, 396), (106, 402), (110, 404), (114, 402), (122, 393), (130, 380), (138, 370), (146, 364), (154, 361), (158, 361), (162, 362), (170, 364), (178, 366), (186, 369), (198, 372), (206, 374), (214, 376), (234, 377), (246, 376), (270, 376), (290, 375), (302, 374), (318, 375), (400, 374), (870, 374)), c-black)
  // z^(5)（品红）
  path(((90, 460), (96, 464), (99, 462), (105, 421), (111, 368), (117, 332), (123, 316), (126, 314), (129, 316), (135, 325), (141, 340), (147, 354), (153, 368), (159, 377), (165, 383), (171, 386), (177, 388), (183, 388), (189, 386), (195, 384), (204, 382), (216, 378), (228, 376), (240, 374), (252, 372), (282, 372), (340, 374), (870, 374)), c-magenta)
  draw.content(P(42, 374), text(size: 11pt, rotate(-90deg, reflow: true)[$z^((0 tilde 5))$]), anchor: "center")

  // ============ (c) u ============
  frame(x0, 536, x1, 744)
  yticks(x0, ((536, [20]), (588, [10]), (640, [0]), (692, [-10]), (744, [-20])))
  xticks(744)
  path(((90, 740), (91, 738), (92, 692), (93, 665), (94, 652), (95, 644), (96, 640), (98, 634), (100, 628), (102, 621), (104, 616), (106, 610), (108, 603), (110, 593), (112, 578), (114, 568), (116, 584), (118, 605), (120, 619), (122, 628), (124, 632), (128, 640), (132, 647), (136, 654), (140, 660), (144, 664), (148, 660), (152, 655), (156, 651), (162, 646), (170, 642), (180, 640), (200, 638), (220, 638), (270, 636), (302, 638), (310, 640), (500, 640), (870, 640)), c-red)
  draw.content(P(42, 640), text(size: 11pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
  draw.content(P(480, 806), text(size: 12pt)[时间（秒）], anchor: "center")
})
