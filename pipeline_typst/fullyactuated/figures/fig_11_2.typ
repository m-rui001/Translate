// 图 11.2 dot eta 和 dot hat eta 的响应（原图 710×509 px，LaTeX 风格上下两幅子图，带网格）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: (12 * 509 / 710) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 710
#let PH = 509
#let u = 12 / PW
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#2c3fa0")
#let c-red = rgb("#e02018")
#let ink = rgb("#111111")
#let grid = rgb("#d0d0d0")
#let d-dash = (array: (5pt, 4pt))

#let path(pts, color, thick: 1.15pt, dash: none) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  let st = if dash == none { (paint: color, thickness: thick, cap: "round", join: "round") } else { (paint: color, thickness: thick, cap: "round", join: "round", dash: dash) }
  draw.line(..xy, stroke: st)
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.9pt + ink)
#let yticks(x0, pairs) = {
  for (py, lab) in pairs {
    draw.line(P(x0, py), P(x0 + 9, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
}
#let xticks(y1, pairs) = {
  for (px, lab) in pairs {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.9pt + ink)
    draw.content(P(px, y1 + 14), text(size: 11pt, lab), anchor: "north")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 67
  let x1 = 692
  let xts = ((67, [0]), (223.3, [2.5]), (379.5, [5]), (535.8, [7.5]), (692, [10]))
  let gridxs = (223.3, 379.5, 535.8)

  // ============ 上子图：dot eta1 与 dot hat eta1 ============
  frame(x0, 2, x1, 188)
  for gx in gridxs { draw.line(P(gx, 2), P(gx, 188), stroke: 0.6pt + grid) }
  for gy in (34, 96, 158) { draw.line(P(67, gy), P(692, gy), stroke: 0.6pt + grid) }
  yticks(x0, ((34, [1]), (96, [0]), (158, [-1])))
  xticks(188, xts)
  // dot eta1（蓝实线）
  path(((67, 96), (68, 100), (70, 116), (75, 145), (80, 160), (82, 162), (87, 158), (112, 114), (127, 101), (132, 98), (157, 93), (182, 92), (250, 92), (379, 95), (560, 96), (692, 96)), c-blue)
  // dot hat eta1（红虚线）
  path(((67, 34), (72, 31), (78, 55), (82, 84), (97, 128), (106, 114), (122, 104), (137, 96), (167, 92), (250, 92), (379, 95), (560, 96), (692, 96)), c-red, dash: d-dash)
  // 图例
  draw.rect(P(530, 17), P(683, 105), stroke: 0.9pt + ink, fill: white)
  draw.line(P(540, 44), P(588, 44), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(594, 44), text(size: 12pt)[$dot(eta)_1$], anchor: "west")
  draw.line(..(P(540, 80), P(588, 80)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dash))
  draw.content(P(594, 80), text(size: 12pt)[$dot(hat(eta))_1$], anchor: "west")
  draw.content(P(23, 96), text(size: 12pt, rotate(-90deg, reflow: true)[$dot(eta)_1, dot(hat(eta))_1$]), anchor: "center")

  // ============ 下子图：dot eta2 与 dot hat eta2 ============
  frame(x0, 226, x1, 412)
  for gx in gridxs { draw.line(P(gx, 226), P(gx, 412), stroke: 0.6pt + grid) }
  for gy in (228, 289, 351, 413) { draw.line(P(67, gy), P(692, gy), stroke: 0.6pt + grid) }
  yticks(x0, ((228, [0.5]), (289, [0]), (351, [-0.5]), (413, [-1])))
  xticks(412, xts)
  // dot eta2（蓝实线）
  path(((67, 240), (70, 300), (73, 388), (77, 402), (81, 386), (85, 361), (91, 315), (97, 284), (103, 270), (107, 270), (117, 279), (132, 287), (202, 288), (492, 288), (692, 288)), c-blue)
  // dot hat eta2（红虚线）
  path(((67, 284), (71, 278), (79, 292), (85, 300), (97, 299), (109, 291), (117, 282), (147, 286), (202, 288), (492, 288), (692, 288)), c-red, dash: d-dash)
  // 图例
  draw.rect(P(530, 238), P(683, 326), stroke: 0.9pt + ink, fill: white)
  draw.line(P(540, 265), P(588, 265), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(594, 265), text(size: 12pt)[$dot(eta)_2$], anchor: "west")
  draw.line(..(P(540, 301), P(588, 301)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dash))
  draw.content(P(594, 301), text(size: 12pt)[$dot(hat(eta))_2$], anchor: "west")
  draw.content(P(23, 319), text(size: 12pt, rotate(-90deg, reflow: true)[$dot(eta)_2, dot(hat(eta))_2$]), anchor: "center")
  draw.content(P(379, 482), text(size: 12pt)[$t \/ thin "s"$], anchor: "center")
})
