// 图 11.4 状态及导数响应 x1、dot x1、ddot x1（原图 886×1026 px，LaTeX 风格三幅纵排子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 1026 / 886) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 886
#let PH = 1026
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#2c3fa0")
#let c-red = rgb("#e02018")
#let ink = rgb("#111111")
#let d-dash = (array: (5pt, 4pt))

#let path(pts, color, thick: 1.2pt, dash: none) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  let st = if dash == none { (paint: color, thickness: thick, cap: "round", join: "round") } else { (paint: color, thickness: thick, cap: "round", join: "round", dash: dash) }
  draw.line(..xy, stroke: st)
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.9pt + ink)
#let axes(x0, y0, x1, y1, yts) = {
  frame(x0, y0, x1, y1)
  for (py, lab) in yts {
    draw.line(P(x0, py), P(x0 + 9, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
  for (i, px) in (104, 256.4, 408.8, 561.2, 713.6, 866).enumerate() {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.9pt + ink)
    if y1 > 900 or y1 < 350 { draw.content(P(px, y1 + 14), text(size: 11pt, str(i * 2)), anchor: "north") }
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 104
  let x1 = 866

  // ============ 上子图：x1 ============
  axes(x0, 13, x1, 236, ((13, [0.5]), (124.5, [0]), (236, [-0.5])))
  // x11（蓝实线）
  path(((104, 14), (109, 16), (124, 22), (139, 26), (169, 20), (184, 20), (199, 26), (219, 46), (274, 120), (294, 138), (319, 150), (354, 152), (464, 126), (509, 122), (554, 121), (609, 124), (744, 125), (866, 125)), c-blue)
  // x12（红虚线）
  path(((104, 18), (109, 20), (129, 44), (134, 46), (164, 76), (214, 158), (224, 171), (244, 186), (259, 188), (279, 184), (339, 143), (359, 132), (379, 124), (414, 117), (459, 116), (594, 126), (754, 126), (866, 125)), c-red, dash: d-dash)
  draw.content(P(50, 124), text(size: 12pt, rotate(-90deg, reflow: true)[$x_1$]), anchor: "center")
  draw.content(P(485, 290), text(size: 12pt)[$t \/ "s"$], anchor: "center")

  // ============ 中子图：dot x1 ============
  axes(x0, 361, x1, 585, ((361, [0.5]), (437, [0]), (511, [-0.5]), (585, [-1])))
  // x11（蓝实线）
  path(((104, 452), (109, 453), (114, 461), (119, 464), (129, 455), (149, 428), (154, 424), (164, 424), (174, 433), (214, 494), (224, 504), (234, 509), (244, 510), (259, 504), (319, 450), (334, 440), (354, 430), (379, 424), (419, 424), (539, 438), (679, 438), (866, 437)), c-blue)
  // x12（红虚线）
  path(((104, 508), (109, 508), (129, 479), (134, 478), (149, 486), (169, 514), (184, 526), (189, 526), (204, 519), (219, 500), (249, 450), (274, 418), (284, 410), (304, 402), (324, 402), (359, 412), (399, 428), (439, 438), (459, 440), (519, 442), (529, 440), (674, 436), (866, 437)), c-red, dash: d-dash)
  draw.content(P(50, 473), text(size: 12pt, rotate(-90deg, reflow: true)[$dot(x)_1$]), anchor: "center")
  draw.content(P(485, 640), text(size: 12pt)[$t \/ "s"$], anchor: "center")

  // ============ 下子图：ddot x1 ============
  axes(x0, 700, x1, 935, ((700, [1]), (779, [0]), (857, [-1]), (935, [-2])))
  // x11（蓝实线）
  path(((104, 880), (109, 876), (124, 752), (129, 735), (134, 728), (139, 731), (144, 740), (174, 832), (184, 849), (189, 852), (194, 852), (204, 846), (244, 782), (259, 764), (269, 756), (284, 750), (294, 750), (304, 752), (364, 778), (399, 788), (429, 792), (494, 792), (499, 790), (539, 790), (549, 788), (679, 787), (866, 786)), c-blue)
  // x12（红虚线）
  path(((104, 745), (109, 744), (114, 724), (124, 738), (149, 832), (159, 842), (164, 840), (174, 825), (209, 740), (224, 724), (229, 722), (244, 724), (249, 727), (289, 767), (314, 788), (334, 797), (354, 802), (379, 802), (449, 792), (514, 786), (669, 787), (866, 788)), c-red, dash: d-dash)
  draw.content(P(50, 818), text(size: 12pt, rotate(-90deg, reflow: true)[$dot.double(x)_1$]), anchor: "center")
  draw.content(P(485, 990), text(size: 12pt)[$t \/ "s"$], anchor: "center")
})
