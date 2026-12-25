// 图 7.3 控制输入，例 2（原图 631×390 px，LaTeX 风格单幅折线图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: (10 * 390 / 631) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 7.5pt, fill: black, lang: "en")

#let PW = 631
#let PH = 390
#let u = 10 / PW
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#3b64b0")
#let c-red = rgb("#e02018")
#let ink = rgb("#111111")
#let d-dash = (array: (4pt, 3pt))
#let d-dotdash = (array: (4.5pt, 2.5pt, 1pt, 2.5pt))

#let path(pts, color, thick: 1.0pt, dash: none) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  let st = if dash == none { (paint: color, thickness: thick, cap: "round", join: "round") } else { (paint: color, thickness: thick, cap: "round", join: "round", dash: dash) }
  draw.line(..xy, stroke: st)
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.8pt + ink)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 54
  let x1 = 607
  frame(x0, 35, x1, 323)
  // y 刻度：6,5,4,3,2,1,0,-1
  let yts = ((35, [6]), (76.1, [5]), (117.3, [4]), (158.4, [3]), (199.6, [2]), (240.7, [1]), (282, [0]), (323, [-1]))
  for (py, lab) in yts {
    draw.line(P(x0, py), P(x0 + 8, py), stroke: 0.8pt + ink)
    draw.content(P(x0 - 6, py), text(size: 8.5pt, lab), anchor: "east")
  }
  // x 刻度：0..8
  let xlabs = ([0], [1], [2], [3], [4], [5], [6], [7], [8])
  let xs = (54, 123.1, 192.3, 261.4, 330.5, 399.6, 468.8, 537.9, 607)
  for (i, px) in xs.enumerate() {
    draw.line(P(px, 323), P(px, 315), stroke: 0.8pt + ink)
    draw.content(P(px, 334), text(size: 8.5pt, xlabs.at(i)), anchor: "north")
  }

  // u_c（黑点划线，恒为 0）
  path(((54, 282), (607, 282)), ink, thick: 1.0pt, dash: d-dotdash)
  // u_a（蓝实线）
  path(((54, 62), (62, 44), (70, 36), (78, 39), (86, 50), (98, 78), (130, 176), (154, 238), (174, 273), (190, 291), (202, 299), (218, 304), (234, 305), (250, 303), (326, 286), (386, 280), (570, 281), (607, 281)), c-blue)
  // u_b（红虚线）
  path(((54, 140), (66, 210), (78, 256), (86, 273), (110, 294), (130, 295), (174, 288), (210, 285), (458, 283), (607, 282)), c-red, dash: d-dash)

  // 图例
  draw.rect(P(529, 40), P(603, 112), stroke: 0.8pt + ink, fill: white)
  draw.line(P(535, 51), P(558, 51), stroke: (paint: c-blue, thickness: 1.0pt))
  draw.content(P(561, 51), text(size: 9pt)[$u_a$], anchor: "west")
  draw.line(..(P(535, 71), P(558, 71)), stroke: (paint: c-red, thickness: 1.0pt, dash: d-dash))
  draw.content(P(561, 71), text(size: 9pt)[$u_b$], anchor: "west")
  draw.line(..(P(535, 90), P(558, 90)), stroke: (paint: ink, thickness: 1.0pt, dash: d-dotdash))
  draw.content(P(561, 90), text(size: 9pt)[$u_c$], anchor: "west")

  draw.content(P(330, 355), text(size: 9.5pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(24, 179), text(size: 9.5pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
})
