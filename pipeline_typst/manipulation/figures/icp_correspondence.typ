// =====================================================================
// icp_correspondence —— ICP 对应点匹配示意（两个点集 + 坐标系 W/O）
// 原图：pipeline_typst/manipulation/figures/icp_correspondence.png（1014×437 px）
// 左：轴对齐矩形与坐标系 W；右：旋转矩形与坐标系 O；红/绿为对应点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1014
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 437 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")

#let arrowhead(x, y, dx, dy) = {
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x, y), P(x - 12 * ux + 5 * uy, y - 12 * uy - 5 * ux), stroke: 2.2pt)
  draw.line(P(x, y), P(x - 12 * ux - 5 * uy, y - 12 * uy + 5 * ux), stroke: 2.2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1014, 437), fill: white, stroke: none)

  // 左侧轴对齐矩形
  let r1 = ((198, 122), (528, 122), (528, 272), (198, 272))
  draw.line(..r1.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.4pt)
  draw.line(P(198, 272), P(198, 122), stroke: 1.4pt)
  // 坐标系 W
  draw.line(P(363, 197), P(363, 123), stroke: 2.2pt)
  arrowhead(363, 123, 0, -1)
  draw.line(P(363, 197), P(437, 197), stroke: 2.2pt)
  arrowhead(437, 197, 1, 0)
  draw.content(P(322, 205), text(size: 15pt, style: "italic")[W], anchor: "center")

  // 右侧旋转矩形（四角按原图量取）
  let r2 = ((766, 57), (853, 183), (580, 371), (497, 246))
  draw.line(..r2.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.4pt)
  draw.line(P(497, 246), P(766, 57), stroke: 1.4pt)
  // 坐标系 O
  draw.line(P(680, 212), P(637, 167), stroke: 2.2pt)
  arrowhead(637, 167, -1, -1)
  draw.line(P(680, 212), P(722, 178), stroke: 2.2pt)
  arrowhead(722, 178, 1, -1)
  draw.content(P(676, 235), text(size: 15pt, style: "italic")[O], anchor: "center")

  // 红/绿对应点
  let red = rgb("#e00000")
  let green = rgb("#00b050")
  for (x, y, c) in ((198, 196, red), (540, 305, red), (528, 198, green), (807, 119, green)) {
    draw.circle(P(x, y), radius: 9 * u * 1cm, fill: c, stroke: none)
  }
})
