// =====================================================================
// sdf_box —— 二维方盒的有符号距离示意（绿色方盒 + 双向箭头）
// 原图：pipeline_typst/manipulation/figures/sdf_box.png（210×194 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let u = W / 210
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 194 * u * 1cm, margin: 0pt)

#let arrowhead(x, y, ang, len) = {
  let a = ang + 0.48
  let b = ang - 0.48
  draw.line(P(x, y), P(x - len * calc.cos(a), y - len * calc.sin(a)), stroke: 1.6pt)
  draw.line(P(x, y), P(x - len * calc.cos(b), y - len * calc.sin(b)), stroke: 1.6pt)
}

#context canvas({
  draw.rect(P(0, 0), P(210, 194), fill: white, stroke: none)

  // 网格
  for px in (8, 49, 90, 131, 172) {
    draw.line(P(px, 0), P(px, 194), stroke: (paint: rgb("#b8b8b8"), thickness: 1.2pt))
  }
  for py in (3, 42, 81, 120, 159) {
    draw.line(P(0, py), P(210, py), stroke: (paint: rgb("#b8b8b8"), thickness: 1.2pt))
  }

  // 绿色方盒
  draw.rect(P(58, 55), P(148, 145), fill: rgb("#a6f7a6"), stroke: none)

  // 水平双向箭头
  draw.line(P(40, 96), P(170, 96), stroke: 2.4pt)
  draw.line(P(192, 96), P(164, 86), P(164, 106), close: true, fill: black, stroke: none)
  draw.line(P(18, 96), P(46, 86), P(46, 106), close: true, fill: black, stroke: none)
  // 垂直双向箭头
  draw.line(P(103, 34), P(103, 166), stroke: 2.4pt)
  draw.line(P(103, 8), P(93, 36), P(113, 36), close: true, fill: black, stroke: none)
  draw.line(P(103, 187), P(93, 159), P(113, 159), close: true, fill: black, stroke: none)
})
