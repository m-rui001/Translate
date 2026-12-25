// 图 11.6 控制输入 u1、u2、u3（原图 887×664 px，LaTeX 风格单幅折线图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 664 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 664
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#2c3fa0")
#let c-red = rgb("#e02018")
#let ink = rgb("#111111")
#let d-dash = (array: (5pt, 4pt))
#let d-dotdash = (array: (6pt, 3pt, 1.2pt, 3pt))

#let path(pts, color, thick: 1.2pt, dash: none) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  let st = if dash == none { (paint: color, thickness: thick, cap: "round", join: "round") } else { (paint: color, thickness: thick, cap: "round", join: "round", dash: dash) }
  draw.line(..xy, stroke: st)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 88
  let y0 = 11
  let x1 = 870
  let y1 = 573
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.9pt + ink)
  let yts = ((12, [20]), (152, [10]), (292, [0]), (432, [-10]), (572, [-20]))
  for (py, lab) in yts {
    draw.line(P(x0, py), P(x0 + 9, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
  let xlabs = ([0], [2], [4], [6], [8], [10])
  for (i, px) in (88, 244.4, 400.8, 557.2, 713.6, 870).enumerate() {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.9pt + ink)
    draw.content(P(px, y1 + 14), text(size: 11pt, xlabs.at(i)), anchor: "north")
  }
  // u1（蓝实线）
  path(((88, 150), (90, 140), (93, 129), (95, 112), (98, 109), (100, 112), (103, 124), (123, 324), (128, 342), (133, 348), (138, 346), (163, 324), (193, 304), (213, 298), (313, 300), (413, 290), (848, 292), (870, 292)), c-blue)
  // u2（红虚线）
  path(((88, 432), (90, 420), (93, 395), (98, 316), (103, 240), (108, 198), (113, 184), (128, 248), (138, 324), (148, 368), (158, 406), (168, 419), (173, 420), (188, 409), (243, 310), (258, 294), (278, 281), (293, 278), (313, 279), (378, 294), (418, 297), (553, 292), (870, 292)), c-red, dash: d-dash)
  // u3（黑点划线）
  path(((88, 292), (90, 230), (93, 150), (98, 86), (101, 68), (103, 66), (108, 84), (113, 126), (118, 204), (128, 304), (138, 355), (148, 376), (158, 382), (168, 380), (223, 337), (268, 308), (298, 296), (338, 288), (378, 286), (450, 290), (498, 292), (863, 292), (870, 292)), ink, thick: 1.25pt, dash: d-dotdash)

  // 图例
  draw.rect(P(686, 22), P(866, 150), stroke: 0.9pt + ink, fill: white)
  draw.line(P(698, 52), P(748, 52), stroke: (paint: c-blue, thickness: 1.2pt))
  draw.content(P(755, 52), text(size: 12pt)[$u_1$], anchor: "west")
  draw.line(..(P(698, 87), P(748, 87)), stroke: (paint: c-red, thickness: 1.2pt, dash: d-dash))
  draw.content(P(755, 87), text(size: 12pt)[$u_2$], anchor: "west")
  draw.line(..(P(698, 122), P(748, 122)), stroke: (paint: ink, thickness: 1.25pt, dash: d-dotdash))
  draw.content(P(755, 122), text(size: 12pt)[$u_3$], anchor: "west")

  draw.content(P(56, 292), text(size: 12pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
  draw.content(P(479, 628), text(size: 12pt)[$t \/ "s"$], anchor: "center")
})
