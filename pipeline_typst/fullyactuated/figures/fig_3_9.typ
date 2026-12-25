// 图 3.9 系统输出及导数响应（原图 886×583 px，MATLAB 风格两幅纵排子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 583 / 886) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 886
#let PH = 583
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
  let x0 = 120
  let x1 = 868
  let xr = (x1 - x0) / 10
  let xts = ((x0, [0]), (x0 + xr * 2, [2]), (x0 + xr * 4, [4]), (x0 + xr * 6, [6]), (x0 + xr * 8, [8]), (x1, [10]))

  // ============ 上子图：y1 ============
  frame(x0, 13, x1, 232)
  yticks(x0, ((13.5, [0.2]), (85, [0.1]), (156.5, [0]), (228, [-0.1])))
  path(((120, 83), (132, 75), (144, 80), (156, 92), (168, 104), (180, 115), (192, 124), (204, 132), (216, 138), (228, 142), (240, 146), (252, 148), (264, 150), (276, 152), (288, 153), (300, 153), (312, 154), (336, 154), (384, 154), (500, 155), (700, 156), (868, 156)), c-red)
  path(((120, 22), (132, 155), (144, 216), (156, 232), (168, 230), (180, 220), (192, 208), (204, 196), (216, 186), (228, 180), (240, 174), (252, 170), (264, 166), (276, 163), (288, 161), (300, 160), (312, 158), (324, 158), (336, 157), (360, 157), (384, 156), (432, 156), (600, 156), (868, 156)), c-blue)
  legend(748, 22, ((c-red, [$y_1$]), (c-blue, [$dot(y)_1$])))
  draw.content(P(62, 122), text(size: 11pt, rotate(-90deg, reflow: true)[$y_1^((0 tilde 1))$]), anchor: "center")

  // ============ 下子图：y2 ============
  frame(x0, 318, x1, 539)
  yticks(x0, ((350.5, [0.2]), (410.5, [0]), (471.5, [-0.2]), (533.5, [-0.4])))
  xticks(539, xts)
  path(((120, 381), (132, 370), (144, 362), (156, 357), (168, 354), (180, 355), (192, 357), (204, 360), (216, 364), (228, 368), (240, 373), (252, 377), (264, 380), (276, 384), (288, 387), (300, 390), (312, 393), (324, 395), (336, 397), (348, 398), (360, 400), (372, 401), (450, 407), (550, 410), (700, 410), (868, 410)), c-red)
  path(((120, 350), (132, 350), (144, 368), (156, 388), (168, 405), (180, 418), (192, 428), (216, 436), (228, 437), (240, 436), (252, 435), (264, 433), (276, 431), (288, 429), (300, 427), (312, 425), (324, 423), (336, 422), (348, 420), (360, 419), (372, 418), (384, 416), (396, 416), (408, 415), (420, 414), (444, 413), (468, 412), (516, 412), (624, 411), (868, 411)), c-blue)
  path(((120, 331), (126, 420), (132, 485), (144, 537), (156, 532), (168, 506), (180, 478), (192, 454), (204, 434), (216, 420), (228, 410), (240, 404), (252, 400), (264, 398), (276, 397), (300, 397), (324, 399), (348, 401), (384, 404), (420, 406), (456, 407), (516, 409), (624, 410), (868, 410)), c-green)
  legend(748, 330, ((c-red, [$y_2$]), (c-blue, [$dot(y)_2$]), (c-green, [$dot.double(y)_2$])))
  draw.content(P(62, 428), text(size: 11pt, rotate(-90deg, reflow: true)[$y_2^((0 tilde 2))$]), anchor: "center")
  draw.content(P(494, 570), text(size: 12pt)[时间（秒）], anchor: "center")
})
