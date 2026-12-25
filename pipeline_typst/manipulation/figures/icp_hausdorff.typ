// =====================================================================
// icp_hausdorff —— ICP 对应点网格（黑点 b 为源点、红点 r 为目标点）
// 原图：pipeline_typst/manipulation/figures/icp_hausdorff.png（366×235 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 366
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 235 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(366, 235), fill: white, stroke: none)

  // 灰色网格
  let gx = (23, 69, 114, 161, 208, 252, 298, 343)
  let gy = (36, 77, 119, 162, 204)
  for x in gx { draw.line(P(x, 0), P(x, 235), stroke: (paint: rgb("#d4d4d4"), thickness: 0.7pt)) }
  for y in gy { draw.line(P(0, y), P(366, y), stroke: (paint: rgb("#d4d4d4"), thickness: 0.7pt)) }

  // 黑点 b
  let black = rgb("#111111")
  for (x, y, lb, lx, ly) in (
    (24, 36, [b₁], 48, 13),
    (24, 160, [b₂], 44, 134),
    (159, 160, [b₃], 176, 134),
    (159, 36, [b₄], 176, 14),
  ) {
    draw.circle(P(x, y), radius: 6 * u * 1cm, fill: black, stroke: none)
    draw.content(P(lx, ly), text(size: 16pt, style: "italic")[#lb], anchor: "center")
  }
  // 红点 r
  let red = rgb("#e00000")
  for (x, y, lb, lx, ly) in (
    (70, 77, [r₁], 88, 50),
    (206, 204, [r₂], 190, 224),
    (70, 204, [r₃], 50, 224),
    (206, 77, [r₄], 226, 50),
    (343, 36, [r₅], 330, 68),
  ) {
    draw.circle(P(x, y), radius: 6 * u * 1cm, fill: red, stroke: none)
    draw.content(P(lx, ly), text(size: 16pt, fill: red, style: "italic")[#lb], anchor: "center")
  }
})
