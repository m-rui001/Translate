// =====================================================================
// 图 9.2 —— A_R^2 中不同斜率的直线通向 P_R^2 中不同的无穷远点（CeTZ 手绘）
// 原图：fig-59.png（471×455 px）—— 绿色圆角方底、坐标轴、4 条带箭头直线、
//       3 条虚线引向右侧 3 个紫色无穷远点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 471
#let Wp = 471
#let Hp = 455
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-green = rgb("#009d00")
#let c-ink = rgb("#000000")
#let c-purple = rgb("#550055")
#let dashed = (array: (3pt, 3pt), phase: 0pt)
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 绿色圆角方底（右侧留白放无穷远点）
  draw.rect(P(0, 32), P(422, 453), radius: 88 * u, fill: c-green, stroke: none)
  // 细坐标轴
  draw.line(P(42, 243), P(390, 243), stroke: (paint: c-ink, thickness: 0.8pt))
  draw.line(P(210, 150), P(210, 405), stroke: (paint: c-ink, thickness: 0.8pt))
  // 4 条实直线 + 箭头（在绿底上）
  let lw = 1.5pt
  draw.line(P(0, 201), P(393, 201), stroke: (paint: c-ink, thickness: lw), mark: (end: "stealth", scale: 0.5))
  draw.line(P(42, 158), P(400, 337), stroke: (paint: c-ink, thickness: lw), mark: (end: "stealth", scale: 0.5))
  draw.line(P(42, 367), P(405, 25), stroke: (paint: c-ink, thickness: lw), mark: (end: "stealth", scale: 0.5))
  draw.line(P(85, 410), P(390, 105), stroke: (paint: c-ink, thickness: lw), mark: (end: "stealth", scale: 0.5))
  // 3 条虚线引向无穷远点
  draw.line(P(401, 201), P(454, 201), stroke: (paint: c-ink, thickness: 1.1pt, dash: dashed))
  draw.line(P(408, 340), P(460, 368), stroke: (paint: c-ink, thickness: 1.1pt, dash: dashed))
  draw.line(P(397, 98), P(445, 12), stroke: (paint: c-ink, thickness: 1.1pt, dash: dashed))
  // 3 个无穷远点
  for q in ((447, 6), (455, 200), (464, 369)) {
    draw.circle(P(q.at(0), q.at(1)), radius: 5.5 * u, fill: c-purple, stroke: none)
  }
})
