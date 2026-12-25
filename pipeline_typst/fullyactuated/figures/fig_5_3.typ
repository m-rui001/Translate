// 图 5.3 仿真结果（原图 887×860 px，LaTeX 风格上中下三幅子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 860 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 860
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
  let x0 = 114
  let x1 = 879
  let xts = ((114, [0]), (305.3, [0.5]), (496.5, [1]), (687.8, [1.5]), (879, [2]))

  // ============ (a) 状态响应 ============
  frame(x0, 13, x1, 196)
  yticks(x0, ((13, [20]), (74, [0]), (135, [-20]), (196, [-40])))
  let xts_top = xts
  for (px, lab) in xts_top { draw.line(P(px, 196), P(px, 186), stroke: 0.9pt + ink) }
  // \dot x（绿虚线）
  path(((114, 74), (122, 71), (146, 74), (206, 88), (242, 88), (294, 82), (414, 82), (578, 76), (879, 74)), c-green, dash: d-dash)
  // \ddot x（红点划线）
  path(((114, 70), (126, 106), (146, 150), (158, 164), (166, 169), (174, 168), (190, 152), (242, 44), (250, 34), (266, 27), (282, 35), (326, 72), (346, 79), (362, 79), (410, 65), (438, 60), (586, 68), (878, 73)), c-red, dash: d-dotdash)
  // x（蓝实线）
  path(((114, 66), (122, 65), (514, 73), (858, 74), (879, 74)), c-blue)
  // 图例
  draw.rect(P(533, 108), P(850, 168), stroke: 0.8pt + ink, fill: white)
  draw.line(P(541, 126), P(600, 126), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(608, 126), text(size: 11pt)[$x$], anchor: "west")
  draw.line(..(P(645, 126), P(704, 126)), stroke: (paint: c-green, thickness: 1.15pt, dash: d-dash))
  draw.content(P(712, 126), text(size: 11pt)[$dot(x)$], anchor: "west")
  draw.line(..(P(750, 126), P(809, 126)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dotdash))
  draw.content(P(817, 126), text(size: 11pt)[$dot.double(x)$], anchor: "west")
  draw.content(P(496, 240), text(size: 12.5pt)[(a) 状态响应], anchor: "center")
  draw.content(P(40, 104), text(size: 11pt, rotate(-90deg, reflow: true)[$x$]), anchor: "center")

  // ============ (b) \tilde θ 的响应 ============
  frame(x0, 275, x1, 460)
  yticks(x0, ((275, [3]), (336.7, [2]), (398.3, [1]), (460, [0])))
  for (px, lab) in xts { draw.line(P(px, 460), P(px, 450), stroke: 0.9pt + ink) }
  path(((114, 283), (118, 284), (126, 296), (134, 302), (166, 302), (178, 306), (194, 320), (234, 372), (258, 399), (274, 411), (290, 417), (314, 416), (382, 392), (406, 388), (430, 388), (446, 391), (498, 406), (522, 410), (546, 410), (558, 408), (610, 393), (646, 386), (674, 387), (742, 406), (758, 409), (782, 410), (798, 408), (870, 388), (879, 388)), c-blue)
  draw.content(P(496, 505), text(size: 12.5pt)[(b) $tilde(theta)$ 的响应], anchor: "center")
  draw.content(P(42, 370), text(size: 11pt, rotate(-90deg, reflow: true)[$tilde(theta)$]), anchor: "center")

  // ============ (c) 控制输入 ============
  frame(x0, 538, x1, 720)
  yticks(x0, ((538, [500]), (629, [0]), (720, [-500])))
  xticks(720, xts)
  path(((114, 720), (122, 698), (138, 641), (158, 584), (174, 554), (178, 549), (186, 545), (190, 545), (198, 549), (210, 562), (258, 647), (266, 657), (274, 664), (286, 668), (294, 667), (306, 662), (346, 635), (366, 628), (374, 627), (398, 628), (454, 635), (554, 631), (870, 629), (879, 629)), c-blue)
  draw.content(P(496, 772), text(size: 11pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(496, 818), text(size: 12.5pt)[(c) 控制输入], anchor: "center")
  draw.content(P(38, 630), text(size: 11pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
})
