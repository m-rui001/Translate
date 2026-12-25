// 图 3.6 系统输出及导数响应（原图 886×582 px，MATLAB 风格两幅纵排子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 582 / 886) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 886
#let PH = 582
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb("#d6271c")
#let c-blue = rgb("#2f3e9e")
#let c-green = rgb("#2e9e3a")
#let ink = rgb("#111111")

#let path(pts, color, thick: 1.2pt) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  draw.line(..xy, stroke: (paint: color, thickness: thick, cap: "round", join: "round"))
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
#let legend(x0, y0, items) = {
  let w = 112
  let h = 34 * items.len() + 12
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), stroke: 0.8pt + ink, fill: white)
  for (i, it) in items.enumerate() {
    let cy = y0 + 22 + i * 34
    draw.line(P(x0 + 12, cy), P(x0 + 58, cy), stroke: (paint: it.at(0), thickness: 1.2pt))
    draw.content(P(x0 + 65, cy), text(size: 11pt, it.at(1)), anchor: "west")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 119
  let x1 = 870
  let xr = (x1 - x0) / 10
  let xts = ((x0, [0]), (x0 + xr * 2, [2]), (x0 + xr * 4, [4]), (x0 + xr * 6, [6]), (x0 + xr * 8, [8]), (x1, [10]))

  // ============ 上子图：y1 ============
  frame(x0, 12, x1, 232)
  yticks(x0, ((11.5, [0.2]), (85.5, [0.1]), (159.5, [0]), (232, [-0.1])))
  path(((119, 85), (131, 68), (143, 61), (155, 61), (167, 64), (179, 70), (191, 78), (203, 86), (215, 93), (227, 101), (239, 108), (251, 114), (263, 120), (275, 124), (287, 129), (299, 134), (311, 137), (323, 140), (335, 142), (347, 145), (359, 147), (371, 149), (383, 150), (395, 151), (407, 152), (431, 154), (455, 155), (479, 156), (503, 157), (539, 157), (623, 157), (800, 158), (870, 158)), c-red)
  path(((119, 16), (131, 86), (143, 138), (155, 171), (167, 190), (179, 202), (191, 206), (203, 208), (215, 206), (227, 204), (239, 200), (251, 196), (263, 192), (275, 188), (287, 185), (299, 182), (311, 179), (323, 176), (335, 174), (347, 172), (359, 170), (371, 168), (383, 167), (395, 166), (407, 165), (419, 164), (443, 163), (467, 162), (491, 160), (527, 160), (587, 160), (635, 159), (731, 158), (870, 158)), c-blue)
  legend(748, 22, ((c-red, [$y_1$]), (c-blue, [$dot(y)_1$])))
  draw.content(P(60, 122), text(size: 11pt, rotate(-90deg, reflow: true)[$y_1^((0 tilde 1))$]), anchor: "center")

  // ============ 下子图：y2 ============
  frame(x0, 318, x1, 539)
  yticks(x0, ((319.5, [0.2]), (392.5, [0]), (466.5, [-0.2]), (539, [-0.4])))
  xticks(539, xts)
  path(((119, 355), (131, 367), (143, 373), (155, 374), (167, 377), (179, 381), (191, 384), (203, 386), (215, 388), (227, 390), (239, 390), (251, 391), (263, 391), (275, 391), (400, 392), (600, 392), (870, 392)), c-red)
  path(((119, 319), (125, 345), (131, 376), (143, 397), (155, 410), (167, 414), (179, 412), (191, 409), (203, 405), (215, 402), (227, 398), (239, 397), (251, 395), (263, 394), (275, 394), (287, 393), (299, 393), (311, 394), (323, 394), (335, 393), (400, 392), (600, 392), (870, 392)), c-blue)
  path(((119, 392), (125, 470), (131, 535), (143, 504), (155, 440), (167, 396), (179, 375), (191, 368), (203, 369), (215, 373), (227, 377), (239, 381), (251, 384), (263, 386), (275, 388), (287, 390), (299, 390), (323, 391), (347, 392), (395, 392), (479, 392), (623, 392), (800, 392), (870, 392)), c-green)
  legend(748, 330, ((c-red, [$y_2$]), (c-blue, [$dot(y)_2$]), (c-green, [$dot.double(y)_2$])))
  draw.content(P(60, 428), text(size: 11pt, rotate(-90deg, reflow: true)[$y_2^((0 tilde 2))$]), anchor: "center")
  draw.content(P(495, 570), text(size: 12pt)[时间（秒）], anchor: "center")
})
