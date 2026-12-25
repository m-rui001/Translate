// 图 3.8 例 1 控制输入（原图 887×627 px，LaTeX 风格单幅折线图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 627 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 627
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb("#e02018")
#let c-blue = rgb("#1f3fa8")
#let ink = rgb("#111111")

#let path(pts, color, thick: 1.3pt) = {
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

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 102
  let x1 = 870
  frame(x0, 11, x1, 536)
  yticks(x0, ((12, [5]), (117, [0]), (222, [-5]), (326.5, [-10]), (431.5, [-15]), (536, [-20])))
  let xr = (x1 - x0) / 10
  xticks(536, ((x0, [0]), (x0 + xr * 2, [2]), (x0 + xr * 4, [4]), (x0 + xr * 6, [6]), (x0 + xr * 8, [8]), (x1, [10])))

  // u1（红）：初值约 -0.7，缓慢升至约 0.25 后衰减到 0
  path(((102, 135), (109, 130), (117, 125), (125, 120), (135, 117), (149, 114), (161, 113), (185, 112), (221, 112), (245, 113), (281, 114), (353, 114), (450, 115), (600, 116), (870, 117)), c-red)
  // u2（蓝）：初值 -20，冲高至约 3 后回到 0
  path(((101, 535), (102, 440), (104, 370), (106, 295), (108, 240), (110, 190), (112, 152), (114, 122), (116, 99), (118, 81), (120, 70), (122, 60), (124, 55), (127, 54), (129, 52), (131, 54), (135, 58), (139, 64), (149, 84), (161, 101), (173, 112), (185, 118), (197, 120), (209, 120), (221, 120), (233, 119), (245, 118), (281, 117), (317, 117), (365, 116), (450, 116), (600, 116), (870, 117)), c-blue)

  // 图例
  draw.rect(P(748, 25), P(857, 105), stroke: 0.8pt + ink, fill: white)
  draw.line(P(756, 49), P(800, 49), stroke: (paint: c-red, thickness: 1.3pt))
  draw.content(P(808, 49), text(size: 11pt)[$u_1$], anchor: "west")
  draw.line(P(756, 85), P(800, 85), stroke: (paint: c-blue, thickness: 1.3pt))
  draw.content(P(808, 85), text(size: 11pt)[$u_2$], anchor: "west")

  // 轴标题
  draw.content(P(30, 273), text(size: 12pt, rotate(-90deg, reflow: true)[控制输入]), anchor: "center")
  draw.content(P(486, 607), text(size: 12pt)[时间（秒）], anchor: "center")
})
