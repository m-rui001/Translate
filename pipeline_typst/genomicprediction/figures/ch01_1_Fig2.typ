// 图 1.2：各环境籽粒产量箱线图
#import "../fig_common.typ": *
#let W = 1384
#let H = 949
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框
  draw.line(P(106, 5), P(1380, 5), P(1380, 819), P(106, 819), close: true, stroke: (paint: black, thickness: 0.7pt))
  // y 轴刻度：5.5→776, 6.0→588, 6.5→402, 7.0→214.5, 7.5→25.5
  for (v, y) in ((5.5, 776), (6.0, 588), (6.5, 402), (7.0, 214.5), (7.5, 25.5)) {
    draw.line(P(106, y), P(94, y), stroke: 0.6pt)
    draw.content(P(78, y), text(font: sans-font, size: 9pt, str(v)), anchor: "east", padding: 0pt)
  }
  // x 轴刻度与标签
  for (i, x) in ((1, 271.5), (2, 507), (3, 743), (4, 981), (5, 1214.5)) {
    draw.line(P(x, 819), P(x, 830), stroke: 0.6pt)
    draw.content(P(x, 855), text(font: sans-font, size: 9pt, str(i)), anchor: "center", padding: 0pt)
  }
  draw.content(P(42, 412), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, "每公顷产量（吨）")), anchor: "center", padding: 0pt)
  draw.content(P(743, 905), text(font: sans-font, size: 10pt, "环境"), anchor: "center", padding: 0pt)
  // 各环境箱线（y 像素按 375 px/单位换算）
  boxp(P, 271.5, 76, 105, 71, 52, 35, 28)   // 环境1：中位 7.43
  boxp(P, 507, 76, 258, 233, 214, 191, 173) // 环境2：中位 7.00
  boxp(P, 743, 76, 544, 514, 488, 465, 454) // 环境3：中位 6.27
  boxp(P, 981, 76, 786, 769, 754, 738, 731) // 环境4：中位 5.56
  boxp(P, 1214.5, 76, 667, 649, 637, 626, 615) // 环境5
})
