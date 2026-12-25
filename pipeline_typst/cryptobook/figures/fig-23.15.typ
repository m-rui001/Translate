// 图 23.15：协议 Π 与其理想化版本 Π_{F*}：(a) 真实协议；(b) 用理想功能 F* 替代内部子协议
#set page(width: 14cm, height: 14 * 272 / 1048 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 1048.0
#let P(x, y) = (x * u, -y * u)
#let box(x1, y1, x2, y2, label, fs: 12pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1.1pt))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs)[$#label$], anchor: "center")
}
#let darrow(x1, y1, x2, y2, hl: 8, hw: 4) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x1 - ux * hl - uy * hw, y1 - uy * hl + ux * hw), P(x1, y1), P(x1 - ux * hl + uy * hw, y1 - uy * hl - ux * hw), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x2 - ux * hl - uy * hw, y2 - uy * hl + ux * hw), P(x2, y2), P(x2 - ux * hl + uy * hw, y2 - uy * hl - ux * hw), stroke: (paint: black, thickness: 0.9pt))
}

#canvas({
  draw.rect(P(0, 0), P(1048, 272), fill: white, stroke: none)
  // ============ (a) 协议 Π ============
  box(19, 18, 85, 76, $P_1$, fs: 12pt)
  box(152, 18, 333, 76, $cal(C)$, fs: 13pt)
  box(405, 18, 472, 76, $P_2$, fs: 12pt)
  box(19, 138, 85, 196, $P_1^*$, fs: 12pt)
  box(156, 138, 335, 196, $cal(C)^*$, fs: 13pt)
  box(406, 138, 471, 196, $P_2^*$, fs: 12pt)
  darrow(85, 47, 152, 47)
  darrow(333, 47, 405, 47)
  darrow(50, 76, 50, 138)
  darrow(438, 76, 438, 138)
  darrow(85, 166, 156, 166)
  darrow(335, 166, 406, 166)
  draw.content(P(225, 230), text(size: 10.5pt)[(a) 协议 $Pi$], anchor: "center")

  // ============ (b) 协议 Π_{F*} ============
  box(575, 18, 641, 76, $P_1$, fs: 12pt)
  box(708, 18, 889, 76, $cal(C)$, fs: 13pt)
  box(961, 18, 1028, 76, $P_2$, fs: 12pt)
  box(575, 138, 1029, 196, $cal(F)^*$, fs: 13pt)
  darrow(641, 47, 708, 47)
  darrow(889, 47, 961, 47)
  darrow(608, 76, 608, 138)
  darrow(995, 76, 995, 138)
  draw.content(P(780, 230), text(size: 10.5pt)[(b) 协议 $Pi_(cal(F)^*)$], anchor: "center")
})
