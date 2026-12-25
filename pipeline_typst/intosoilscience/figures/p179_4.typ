// =====================================================================
// 图：1:1 与 2:1 层状硅酸盐的层型结构比较（T=四面体片，O=八面体片）
// 原图：figures/p179_4.jpg（936×412 px）
// 每个 T 片画成上宽下窄的梯形，每个 O 片画成矩形，颜色与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PW = 936
#let PH = 412
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

#let olive = rgb(105, 100, 62)
#let green = rgb(191, 206, 173)
#let titlecol = rgb(126, 138, 60)
#let edgecol = rgb(170, 170, 160)
#let ink = rgb(20, 20, 20)

// 画四面体片（上宽下窄梯形），标签白色
#let tetra(x0, x1, y0, y1, lab) = {
  let ins = 9
  let pts = ((x0, y0), (x1, y0), (x1 - ins, y1), (x0 + ins, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: olive, stroke: 0.6pt + edgecol)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 - 1), text(size: 10pt, fill: white)[#lab], anchor: "center")
}

// 画八面体片（矩形），标签黑色
#let octa(x0, x1, y0, y1, lab) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: green, stroke: 0.6pt + edgecol)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 10pt, fill: ink)[#lab], anchor: "center")
}

// 向右的小箭头（文本 “sheet” 之后）
#let arrow-r(x, y) = {
  draw.line(P(x, y), P(x + 12, y), stroke: 0.9pt + ink)
  draw.line(P(x + 12, y), P(x + 6, y - 4), stroke: 0.9pt + ink)
  draw.line(P(x + 12, y), P(x + 6, y + 4), stroke: 0.9pt + ink)
}
// 向左的小箭头（文本 “sheet” 之前）
#let arrow-l(x, y) = {
  draw.line(P(x, y), P(x - 12, y), stroke: 0.9pt + ink)
  draw.line(P(x - 12, y), P(x - 6, y - 4), stroke: 0.9pt + ink)
  draw.line(P(x - 12, y), P(x - 6, y + 4), stroke: 0.9pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ============ 左侧：1:1 PHYLLOSILICATE（TO-TO） ============
  draw.content(P(220, 18), text(size: 10.5pt, fill: titlecol, weight: "bold")[1:1 层状硅酸盐], anchor: "center")
  draw.content(P(253, 62), text(size: 10.5pt, fill: titlecol, weight: "bold")[TO-TO], anchor: "center")

  tetra(134, 381, 92, 136, "四面体")
  octa(145, 370, 138, 180, "八面体")
  tetra(134, 381, 183, 227, "四面体")
  octa(145, 370, 229, 269, "八面体")

  // 右侧 T / O 行标
  for (y, ch) in ((114, "T"), (158, "O"), (205, "T"), (250, "O")) {
    draw.content(P(403, y), text(size: 11pt, fill: ink)[#ch], anchor: "center")
  }

  // 左侧层括号与旋转标签 “layer”
  let bx = 51
  let bt = 93
  let bb = 183
  let bm = 138
  draw.line(P(bx, bt), P(bx, bb), stroke: 0.8pt + ink)
  draw.line(P(bx, bt), P(bx + 10, bt), stroke: 0.8pt + ink)
  draw.line(P(bx, bb), P(bx + 10, bb), stroke: 0.8pt + ink)
  draw.line(P(bx, bm), P(bx + 10, bm), stroke: 0.8pt + ink)
  draw.content(P(21, 155), rotate(-90deg, reflow: true, text(size: 10pt, fill: ink)[层]), anchor: "center")

  // sheet → 标签（两行）
  draw.content(P(65, 115), text(size: 9.5pt, fill: ink)[片层], anchor: "west")
  arrow-r(122, 115)
  draw.content(P(65, 160), text(size: 9.5pt, fill: ink)[片层], anchor: "west")
  arrow-r(122, 160)

  // 左下方 “No interlayer”（斜体）
  draw.content(P(263, 322), text(size: 9.5pt, fill: ink, font: ("Arial", "Noto Sans SC"), style: "italic")[无层间], anchor: "center")

  // ============ 右侧：2:1 PHYLLOSILICATE（TOT-TOT） ============
  draw.content(P(673, 18), text(size: 10.5pt, fill: titlecol, weight: "bold")[2:1 层状硅酸盐], anchor: "center")
  draw.content(P(690, 62), text(size: 10.5pt, fill: titlecol, weight: "bold")[TOT-TOT], anchor: "center")

  // 上半组 T-O-T
  tetra(540, 787, 98, 141, "四面体")
  octa(551, 776, 144, 188, "八面体")
  tetra(540, 786, 189, 234, "四面体")
  // 层间域标注
  draw.content(P(685, 250), text(size: 9.5pt, fill: ink)[---夹层---], anchor: "center")
  // 下半组 T-O-T
  tetra(540, 788, 268, 311, "四面体")
  octa(551, 776, 314, 358, "八面体")
  tetra(540, 786, 360, 404, "四面体")

  // 左侧 T / O 行标（上、下两组）
  for (y, ch) in ((114, "T"), (158, "O"), (205, "T"), (290, "T"), (335, "O"), (383, "T")) {
    draw.content(P(521, y), text(size: 11pt, fill: ink)[#ch], anchor: "center")
  }

  // 右侧 ← sheet 标签（三行）
  for y in (122, 163, 208) {
    draw.content(P(866, y), text(size: 9.5pt, fill: ink)[片层], anchor: "east")
    arrow-l(812, y)
  }

  // 右侧层括号与旋转标签 “layer”
  let rx = 890
  draw.line(P(rx, 98), P(rx, 234), stroke: 0.8pt + ink)
  draw.line(P(rx, 98), P(rx - 10, 98), stroke: 0.8pt + ink)
  draw.line(P(rx, 234), P(rx - 10, 234), stroke: 0.8pt + ink)
  draw.line(P(rx, 166), P(rx - 10, 166), stroke: 0.8pt + ink)
  draw.content(P(918, 158), rotate(90deg, reflow: true, text(size: 10pt, fill: ink)[层]), anchor: "center")
})
