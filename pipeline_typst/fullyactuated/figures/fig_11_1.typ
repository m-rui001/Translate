// 图 11.1 eta 和 hat eta 的响应（原图 709×510 px，LaTeX 风格上下两幅子图，带网格）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: (12 * 510 / 709) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 709
#let PH = 510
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
  let x0 = 66
  let x1 = 691
  let xts = ((66, [0]), (222.3, [2.5]), (378.5, [5]), (534.8, [7.5]), (691, [10]))
  let gridxs = (222.3, 378.5, 534.8)

  // ============ 上子图：eta1 与 hat eta1 ============
  frame(x0, 3, x1, 189)
  for gx in gridxs { draw.line(P(gx, 3), P(gx, 189), stroke: 0.6pt + grid) }
  for gy in (35, 97, 158) { draw.line(P(66, gy), P(691, gy), stroke: 0.6pt + grid) }
  yticks(x0, ((35, [0.4]), (97, [0.2]), (158, [0])))
  xticks(189, xts)
  // eta1（蓝实线）
  path(((66, 8), (71, 11), (96, 130), (111, 162), (116, 168), (136, 180), (166, 178), (211, 168), (306, 160), (671, 158), (691, 158)), c-blue)
  // hat eta1（红虚线）
  path(((66, 12), (71, 36), (78, 13), (96, 122), (106, 152), (116, 171), (126, 177), (151, 180), (226, 166), (311, 160), (396, 158), (686, 158), (691, 158)), c-red, dash: d-dash)
  // 图例
  draw.rect(P(532, 18), P(683, 105), stroke: 0.9pt + ink, fill: white)
  draw.line(P(542, 44), P(588, 44), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(594, 44), text(size: 12pt)[$eta_1$], anchor: "west")
  draw.line(..(P(542, 80), P(588, 80)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dash))
  draw.content(P(594, 80), text(size: 12pt)[$hat(eta)_1$], anchor: "west")
  draw.content(P(25, 96), text(size: 12pt, rotate(-90deg, reflow: true)[$eta_1, hat(eta)_1$]), anchor: "center")

  // ============ 下子图：eta2 与 hat eta2 ============
  frame(x0, 227, x1, 413)
  for gx in gridxs { draw.line(P(gx, 227), P(gx, 413), stroke: 0.6pt + grid) }
  for gy in (228, 290, 352) { draw.line(P(66, gy), P(691, gy), stroke: 0.6pt + grid) }
  yticks(x0, ((228, [0.2]), (290, [0.1]), (352, [0]), (413, [-0.1])))
  xticks(413, xts)
  // eta2（蓝实线）
  path(((66, 230), (71, 253), (86, 368), (91, 384), (96, 388), (116, 364), (121, 362), (191, 353), (366, 351), (671, 352), (691, 352)), c-blue)
  // hat eta2（红虚线）
  path(((66, 292), (71, 291), (76, 284), (91, 359), (101, 382), (106, 380), (126, 362), (201, 352), (686, 352), (691, 352)), c-red, dash: d-dash)
  // 图例
  draw.rect(P(532, 242), P(683, 329), stroke: 0.9pt + ink, fill: white)
  draw.line(P(542, 268), P(588, 268), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(594, 268), text(size: 12pt)[$eta_2$], anchor: "west")
  draw.line(..(P(542, 304), P(588, 304)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dash))
  draw.content(P(594, 304), text(size: 12pt)[$hat(eta)_2$], anchor: "west")
  draw.content(P(25, 320), text(size: 12pt, rotate(-90deg, reflow: true)[$eta_2, hat(eta)_2$]), anchor: "center")
  draw.content(P(378, 482), text(size: 12pt)[$t \/ thin "s"$], anchor: "center")
})
