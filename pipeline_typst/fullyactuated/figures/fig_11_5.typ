// 图 11.5 x2、dot x2 与误差变量响应（原图 840×691 px，LaTeX 风格上下两幅子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12.5cm, height: (12.5 * 691 / 840) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 840
#let PH = 691
#let u = 12.5 / PW
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#2c3fa0")
#let c-red = rgb("#e02018")
#let ink = rgb("#111111")
#let d-dash = (array: (5pt, 4pt))

#let path(pts, color, thick: 1.15pt, dash: none) = {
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
  for (i, px) in (65, 215.8, 366.6, 517.4, 668.2, 819).enumerate() {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.9pt + ink)
    draw.content(P(px, y1 + 14), text(size: 11pt, str(i * 2)), anchor: "north")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 65
  let x1 = 819

  // ============ 上子图：x2 与 dot x2 ============
  axes(x0, 6, x1, 234, ((6, [3]), (82, [1.5]), (158, [0]), (234, [-1.5])))
  // x2（蓝实线）
  path(((65, 138), (80, 136), (90, 124), (110, 88), (120, 77), (135, 70), (155, 76), (170, 86), (200, 112), (235, 138), (280, 158), (320, 164), (375, 164), (475, 158), (510, 159), (600, 158), (819, 158)), c-blue)
  // dot x2（红虚线）
  path(((65, 178), (70, 192), (75, 153), (85, 58), (90, 36), (95, 21), (100, 21), (105, 34), (130, 134), (145, 183), (155, 200), (170, 216), (185, 222), (210, 218), (255, 192), (290, 174), (315, 164), (350, 157), (410, 154), (505, 158), (819, 158)), c-red, dash: d-dash)
  // 图例
  draw.rect(P(601, 35), P(811, 122), stroke: 0.9pt + ink, fill: white)
  draw.line(P(611, 62), P(661, 62), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(668, 62), text(size: 12pt)[$x_2$], anchor: "west")
  draw.line(..(P(611, 98), P(661, 98)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dash))
  draw.content(P(668, 98), text(size: 12pt)[$dot(x)_2$], anchor: "west")
  draw.content(P(38, 120), text(size: 12pt, rotate(-90deg, reflow: true)[$x_2, dot(x)_2$]), anchor: "center")

  // ============ 下子图：e1 与 e2 ============
  axes(x0, 374, x1, 600, ((374, [8]), (449, [4]), (524, [0]), (600, [-4])))
  // e1（蓝实线）
  path(((65, 538), (80, 521), (95, 506), (105, 500), (125, 494), (145, 494), (175, 500), (190, 506), (245, 520), (300, 526), (515, 524), (819, 524)), c-blue)
  // e2（红虚线）
  path(((65, 405), (75, 418), (95, 467), (105, 486), (125, 515), (140, 529), (155, 539), (180, 546), (220, 544), (270, 532), (310, 526), (385, 522), (450, 524), (815, 524)), c-red, dash: d-dash)
  // 图例
  draw.rect(P(601, 395), P(811, 489), stroke: 0.9pt + ink, fill: white)
  draw.line(P(611, 426), P(661, 426), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(668, 426), text(size: 12pt)[$e_1$], anchor: "west")
  draw.line(..(P(611, 463), P(661, 463)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dash))
  draw.content(P(668, 463), text(size: 12pt)[$e_2$], anchor: "west")
  draw.content(P(38, 487), text(size: 12pt, rotate(-90deg, reflow: true)[$e_1, e_2$]), anchor: "center")
  draw.content(P(442, 660), text(size: 12pt)[$t \/ "s"$], anchor: "center")
})
