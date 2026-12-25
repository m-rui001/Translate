// 图 3.11 例 2 控制输入（原图 887×638 px，LaTeX 风格单幅折线图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 638 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 638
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
  let x0 = 85
  let x1 = 870
  frame(x0, 11, x1, 545)
  yticks(x0, ((12, [1]), (118.5, [0]), (225, [-1]), (331.5, [-2]), (438.5, [-3]), (545, [-4])))
  let xr = (x1 - x0) / 10
  xticks(545, ((x0, [0]), (x0 + xr * 2, [2]), (x0 + xr * 4, [4]), (x0 + xr * 6, [6]), (x0 + xr * 8, [8]), (x1, [10])))

  // u1（红）：初值 -2，升至约 0.28 后衰减到 0
  path(((85, 332), (99, 192), (101, 176), (103, 159), (109, 142), (111, 132), (113, 124), (115, 118), (119, 109), (121, 106), (125, 100), (129, 96), (133, 92), (139, 90), (145, 89), (157, 90), (169, 93), (181, 97), (193, 100), (205, 104), (217, 106), (241, 111), (265, 114), (289, 116), (313, 116), (349, 117), (409, 117), (520, 118), (700, 118), (870, 118)), c-red)
  // u2（蓝）：初值 -4，冲高至约 0.51 后回到 0
  path(((85, 540), (86, 480), (88, 450), (90, 395), (94, 312), (98, 242), (102, 190), (106, 150), (110, 120), (116, 95), (121, 78), (125, 70), (129, 66), (135, 64), (139, 65), (145, 68), (151, 72), (157, 78), (169, 88), (181, 96), (193, 104), (205, 110), (217, 114), (229, 116), (241, 118), (265, 120), (289, 121), (325, 121), (361, 120), (409, 119), (469, 118), (553, 118), (700, 118), (870, 118)), c-blue)

  // 图例
  draw.rect(P(748, 25), P(857, 105), stroke: 1.0pt + ink, fill: white)
  draw.line(P(756, 49), P(800, 49), stroke: (paint: c-red, thickness: 1.3pt))
  draw.content(P(808, 49), text(size: 11pt)[$u_1$], anchor: "west")
  draw.line(P(756, 85), P(800, 85), stroke: (paint: c-blue, thickness: 1.3pt))
  draw.content(P(808, 85), text(size: 11pt)[$u_2$], anchor: "west")

  // 轴标题
  draw.content(P(38, 278), text(size: 12pt, rotate(-90deg, reflow: true)[控制输入]), anchor: "center")
  draw.content(P(478, 617), text(size: 12pt)[时间（秒）], anchor: "center")
})
