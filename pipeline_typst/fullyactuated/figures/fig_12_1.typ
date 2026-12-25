// 图 12.1 状态、系统输出与控制输入响应（原图 887×708 px，LaTeX 风格三幅纵排子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 708 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 708
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb("#e02018")
#let c-blue = rgb("#2c3fa0")
#let c-green = rgb("#2e9e3a")
#let c-magenta = rgb("#b02ca0")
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
  for (i, px) in (70, 150.5, 231, 311.5, 392, 472.5, 553, 633.5, 714, 794.5, 875).enumerate() {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.9pt + ink)
    if calc.even(i) { draw.content(P(px, y1 + 14), text(size: 11pt, str(i)), anchor: "north") }
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 70
  let x1 = 875

  // ============ 上子图：x^(0~3) ============
  axes(x0, 9, x1, 178, ((10, [10]), (80, [5]), (150, [0])))
  // 图例
  draw.rect(P(733, 18), P(868, 118), stroke: 0.9pt + ink, fill: white)
  let items = ((c-red, [$x$]), (c-blue, [$dot(x)$]), (c-green, [$dot.double(x)$]), (c-magenta, [$x^((3))$]))
  for (i, it) in items.enumerate() {
    let cy = 32 + i * 23
    draw.line(P(741, cy), P(780, cy), stroke: (paint: it.at(0), thickness: 1.15pt))
    draw.content(P(786, cy), text(size: 11pt, it.at(1)), anchor: "west")
  }
  // x（红）
  path(((70, 150), (75, 137), (85, 145), (100, 150), (140, 150), (185, 154), (315, 152), (600, 150), (875, 150)), c-red)
  // dot x（蓝）
  path(((70, 150), (75, 165), (85, 168), (105, 168), (180, 152), (225, 148), (355, 148), (600, 150), (875, 150)), c-blue)
  // ddot x（绿）
  path(((70, 150), (75, 175), (85, 160), (100, 144), (115, 134), (130, 130), (140, 130), (190, 142), (230, 148), (360, 152), (435, 151), (600, 150), (875, 150)), c-green)
  // x^(3)（品红）
  path(((70, 150), (74, 110), (80, 48), (85, 44), (90, 48), (100, 80), (115, 116), (130, 146), (145, 162), (160, 168), (185, 168), (215, 160), (250, 154), (300, 150), (870, 150), (875, 150)), c-magenta)
  draw.content(P(38, 94), text(size: 11pt, rotate(-90deg, reflow: true)[$x^((0 tilde 3))$]), anchor: "center")

  // ============ 中子图：z^(0~1) ============
  axes(x0, 243, x1, 411, ((262, [2]), (299.5, [1]), (337, [0]), (374.5, [-1]), (412, [-2])))
  // 图例
  draw.rect(P(733, 251), P(868, 326), stroke: 0.9pt + ink, fill: white)
  let items2 = ((c-red, [$z$]), (c-blue, [$dot(z)$]))
  for (i, it) in items2.enumerate() {
    let cy = 274 + i * 36
    draw.line(P(741, cy), P(780, cy), stroke: (paint: it.at(0), thickness: 1.15pt))
    draw.content(P(786, cy), text(size: 11pt, it.at(1)), anchor: "west")
  }
  // z（红）
  path(((70, 262), (80, 274), (95, 277), (150, 312), (185, 326), (220, 332), (265, 336), (355, 336), (600, 337), (875, 337)), c-red)
  // dot z（蓝）
  path(((70, 270), (75, 284), (80, 318), (90, 361), (100, 384), (105, 389), (115, 393), (130, 390), (165, 368), (195, 354), (215, 348), (265, 340), (305, 338), (870, 338), (875, 338)), c-blue)
  draw.content(P(38, 328), text(size: 11pt, rotate(-90deg, reflow: true)[$z^((0 tilde 1))$]), anchor: "center")

  // ============ 下子图：u ============
  axes(x0, 477, x1, 645, ((508.5, [20]), (560.5, [0]), (613.5, [-20])))
  path(((70, 560), (75, 520), (80, 490), (85, 480), (90, 490), (95, 560), (100, 605), (105, 625), (110, 608), (115, 588), (125, 574), (150, 566), (200, 560), (225, 558), (265, 560), (870, 560), (875, 560)), c-red)
  draw.content(P(38, 560), text(size: 11pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
  draw.content(P(472, 692), text(size: 12pt)[时间（秒）], anchor: "center")
})
