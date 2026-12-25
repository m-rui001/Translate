// 图 8.1 仿真结果（原图 886×755 px，MATLAB 风格四幅纵排子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 755 / 886) * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, fill: black, lang: "en")

#let PW = 886
#let PH = 755
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb("#de2f28")
#let c-blue = rgb("#2c3fa0")
#let c-green = rgb("#4fb53f")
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
  for (i, px) in (91, 169.2, 247.4, 325.6, 403.8, 482, 560.2, 638.4, 716.6, 794.8, 873).enumerate() {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.8pt + ink)
    draw.content(P(px, y1 + 13), text(size: 11pt, str(i * 2)), anchor: "north")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 91
  let x1 = 873

  // ============ 子图 1：x1~x3 ============
  frame(x0, 9, x1, 136)
  yticks(x0, ((10, [0.2]), (60, [0]), (111, [-0.2])))
  xticks(136)
  let items1 = ((c-red, [$x_1$]), (c-blue, [$x_2$]), (c-green, [$x_3$]))
  draw.rect(P(548, 15), P(845, 62), stroke: 0.8pt + ink, fill: white)
  for (i, it) in items1.enumerate() {
    let cx = 558 + i * 96
    draw.line(P(cx, 47), P(cx + 40, 47), stroke: (paint: it.at(0), thickness: 1.2pt))
    draw.content(P(cx + 46, 47), text(size: 11pt, it.at(1)), anchor: "west")
  }
  // x3（绿）
  path(((91, 90), (94, 106), (96, 116), (99, 126), (102, 127), (105, 124), (110, 114), (115, 100), (120, 88), (126, 73), (131, 62), (143, 46), (159, 40), (171, 40), (223, 52), (251, 56), (323, 60), (600, 60), (873, 60)), c-green)
  // x2（蓝）
  path(((91, 61), (95, 64), (111, 90), (119, 98), (123, 101), (135, 103), (143, 102), (187, 80), (203, 74), (231, 67), (275, 62), (367, 61), (600, 60), (873, 60)), c-blue)
  // x1（红）
  path(((91, 34), (99, 30), (119, 27), (155, 38), (167, 44), (199, 52), (243, 58), (287, 60), (400, 60), (873, 60)), c-red)
  draw.content(P(44, 72), text(size: 11pt, rotate(-90deg, reflow: true)[$x_(1 tilde 3)$]), anchor: "center")

  // ============ 子图 2：z^(0~2) ============
  frame(x0, 192, x1, 318)
  yticks(x0, ((195, [0.2]), (243, [0]), (294, [-0.2])))
  xticks(318)
  let items2 = ((c-red, [$z$]), (c-blue, [$dot(z)$]), (c-green, [$dot.double(z)$]))
  draw.rect(P(580, 198), P(845, 246), stroke: 0.8pt + ink, fill: white)
  for (i, it) in items2.enumerate() {
    let cx = 590 + i * 84
    draw.line(P(cx, 230), P(cx + 36, 230), stroke: (paint: it.at(0), thickness: 1.2pt))
    draw.content(P(cx + 42, 230), text(size: 11pt, it.at(1)), anchor: "west")
  }
  // zddot（绿）
  path(((91, 248), (99, 290), (103, 297), (107, 296), (115, 286), (123, 270), (135, 252), (143, 244), (159, 236), (171, 234), (203, 236), (215, 237), (307, 242), (400, 243), (873, 243)), c-green)
  // zdot（蓝）
  path(((91, 217), (95, 219), (119, 247), (135, 257), (143, 258), (167, 256), (223, 246), (251, 244), (303, 244), (400, 243), (873, 243)), c-blue)
  // z（红）
  path(((91, 213), (95, 214), (103, 210), (119, 209), (143, 216), (171, 227), (199, 234), (215, 235), (300, 240), (500, 243), (873, 243)), c-red)
  draw.content(P(44, 255), text(size: 11pt, rotate(-90deg, reflow: true)[$z^((0 tilde 2))$]), anchor: "center")

  // ============ 子图 3：\hat u ============
  frame(x0, 374, x1, 500)
  yticks(x0, ((374.5, [1]), (405.5, [0]), (437, [-1]), (468.5, [-2]), (499.5, [-3])))
  xticks(500)
  path(((91, 470), (99, 431), (103, 420), (111, 408), (123, 402), (150, 402), (199, 405), (300, 406), (873, 406)), c-red)
  draw.content(P(44, 437), text(size: 11pt, rotate(-90deg, reflow: true)[$hat(u)$]), anchor: "center")

  // ============ 子图 4：u ============
  frame(x0, 556, x1, 682)
  yticks(x0, ((556, [4]), (619, [2]), (682, [0])))
  xticks(682)
  path(((91, 569), (92, 568), (93, 572), (95, 590), (97, 605), (100, 620), (105, 635), (110, 640), (140, 641), (300, 640), (873, 640)), c-red)
  draw.content(P(44, 619), text(size: 11pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
  draw.content(P(482, 733), text(size: 12pt)[时间（秒）], anchor: "center")
})
