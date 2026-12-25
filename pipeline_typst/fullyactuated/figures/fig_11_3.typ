// 图 11.3 控制输入 u1、u2（原图 709×529 px，LaTeX 风格单幅折线图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: (12 * 529 / 709) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 709
#let PH = 529
#let u = 12 / PW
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

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 34
  let y0 = 11
  let x1 = 695
  let y1 = 448
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.9pt + ink)
  let yts = ((12, [6]), (98.5, [4]), (185.5, [2]), (273, [0]), (360.5, [-2]), (448, [-4]))
  for (py, lab) in yts {
    draw.line(P(x0, py), P(x0 + 9, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
  let xlabs = ([0], [2], [4], [6], [8], [10])
  for (i, px) in (34, 166.2, 298.4, 430.6, 562.8, 695).enumerate() {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.9pt + ink)
    draw.content(P(px, y1 + 14), text(size: 11pt, xlabs.at(i)), anchor: "north")
  }
  // u1（蓝）
  path(((34, 80), (49, 82), (54, 52), (59, 68), (79, 214), (89, 265), (99, 296), (114, 316), (124, 318), (139, 317), (189, 298), (224, 288), (299, 278), (364, 275), (389, 276), (394, 274), (689, 273), (695, 273)), c-blue)
  // u2（红虚线）
  path(((34, 80), (39, 79), (44, 51), (49, 70), (64, 336), (69, 365), (79, 374), (94, 324), (99, 318), (114, 306), (144, 289), (169, 280), (214, 275), (349, 272), (684, 273), (695, 273)), c-red, dash: d-dash)

  draw.content(P(15, 230), text(size: 12pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
  draw.content(P(365, 490), text(size: 12pt)[$t (thin "s")$], anchor: "center")
})
