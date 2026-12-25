// 图 12.2 状态与控制输入响应（原图 886×710 px，LaTeX 风格上下两幅子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 710 / 886) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 886
#let PH = 710
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb("#e02018")
#let c-blue = rgb("#2c3fa0")
#let c-green = rgb("#2e9e3a")
#let ink = rgb("#111111")

#let path(pts, color, thick: 1.15pt) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  draw.line(..xy, stroke: (paint: color, thickness: thick, cap: "round", join: "round"))
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.9pt + ink)
#let axes(x0, y0, x1, y1, yts) = {
  frame(x0, y0, x1, y1)
  for (py, lab) in yts {
    draw.line(P(x0, py), P(x0 + 9, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
  for (i, px) in (80, 159.1, 238.2, 317.3, 396.4, 475.5, 554.6, 633.7, 712.8, 791.9, 871).enumerate() {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.9pt + ink)
    if calc.even(i) { draw.content(P(px, y1 + 14), text(size: 11pt, str(i)), anchor: "north") }
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 80
  let x1 = 871

  // ============ 上子图：x1, x2, dot x2 ============
  axes(x0, 10, x1, 273, ((11, [2]), (97.5, [0]), (185.5, [-2]), (272, [-4])))
  // 图例
  draw.rect(P(745, 55), P(865, 183), stroke: 0.9pt + ink, fill: white)
  let items = ((c-red, [$x_1$]), (c-blue, [$x_2$]), (c-green, [$dot(x)_2$]))
  for (i, it) in items.enumerate() {
    let cy = 78 + i * 38
    draw.line(P(753, cy), P(800, cy), stroke: (paint: it.at(0), thickness: 1.15pt))
    draw.content(P(807, cy), text(size: 11pt, it.at(1)), anchor: "west")
  }
  // x1（红）
  path(((80, 11), (84, 29), (94, 52), (114, 73), (144, 86), (174, 92), (244, 96), (349, 96), (359, 98), (699, 96), (871, 96)), c-red)
  // x2（蓝）
  path(((80, 50), (84, 62), (114, 110), (134, 134), (154, 148), (179, 156), (194, 156), (214, 152), (334, 102), (384, 90), (424, 86), (469, 86), (599, 96), (729, 100), (871, 96)), c-blue)
  // dot x2（绿）
  path(((80, 231), (84, 231), (94, 230), (104, 221), (124, 192), (159, 132), (184, 98), (204, 81), (219, 72), (239, 64), (254, 62), (299, 64), (409, 92), (479, 102), (579, 104), (729, 98), (871, 96)), c-green)
  draw.content(P(45, 145), text(size: 11pt, rotate(-90deg, reflow: true)[$x_1, x_2, dot(x)_2$]), anchor: "center")

  // ============ 下子图：u1, u2 ============
  axes(x0, 374, x1, 637, ((382.5, [10]), (466.5, [0]), (551.5, [-10]), (636, [-20])))
  // 图例
  draw.rect(P(745, 410), P(865, 475), stroke: 0.9pt + ink, fill: white)
  let items2 = ((c-red, [$u_1$]), (c-blue, [$u_2$]))
  for (i, it) in items2.enumerate() {
    let cy = 427 + i * 33
    draw.line(P(753, cy), P(800, cy), stroke: (paint: it.at(0), thickness: 1.15pt))
    draw.content(P(807, cy), text(size: 11pt, it.at(1)), anchor: "west")
  }
  // u1（红）
  path(((80, 600), (89, 601), (99, 589), (129, 517), (144, 492), (159, 478), (174, 472), (249, 466), (599, 466), (871, 466)), c-red)
  // u2（蓝）
  path(((80, 382), (84, 388), (99, 380), (134, 446), (149, 461), (164, 467), (194, 466), (219, 462), (309, 462), (464, 468), (729, 467), (871, 466)), c-blue)
  draw.content(P(45, 505), text(size: 11pt, rotate(-90deg, reflow: true)[$u_1, u_2$]), anchor: "center")
  draw.content(P(475, 694), text(size: 12pt)[时间（秒）], anchor: "center")
})
