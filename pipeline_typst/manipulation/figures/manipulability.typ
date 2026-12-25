// =====================================================================
// manipulability —— 可操作度椭圆：关节空间圆经 J(q) 映射到操作空间椭圆
// 原图：pipeline_typst/manipulation/figures/manipulability.png（484×423 px）
// 左：单位圆（q1,q2）+ J(q) 箭头；右上/右下：两种臂形的速度椭圆。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 484
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 423 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

// 旋转椭圆轮廓
#let rot-ellipse(cx, cy, rx, ry, ang, stroke: 1.8pt) = {
  let a = ang * 1deg
  let pts = range(72).map(i => {
    let t = 2 * calc.pi * i / 72
    let px = rx * calc.cos(t)
    let py = ry * calc.sin(t)
    P(cx + px * calc.cos(a) - py * calc.sin(a), cy + px * calc.sin(a) + py * calc.cos(a))
  })
  draw.line(..pts, close: true, stroke: stroke)
}
#let axis-arrow(x1, y1, x2, y2, stroke: 1.6pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: stroke)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - 11 * ux + 4 * uy, y2 - 11 * uy - 4 * ux), stroke: stroke)
  draw.line(P(x2, y2), P(x2 - 11 * ux - 4 * uy, y2 - 11 * uy + 4 * ux), stroke: stroke)
}
// 小底座符号
#let base(cx, cy) = {
  draw.circle(P(cx, cy), radius: 5 * u * 1cm, stroke: 1.4pt, fill: white)
  draw.line(P(cx, cy), P(cx, cy + 6), stroke: 1.4pt)
  draw.line(P(cx - 8, cy + 6), P(cx + 8, cy + 6), stroke: 1.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(484, 423), fill: white, stroke: none)

  // ---- 左侧：单位圆与关节轴 q1,q2 ----
  draw.circle(P(80, 255), radius: 78 * u * 1cm, stroke: 2.6pt)
  axis-arrow(0, 255, 190, 255)
  axis-arrow(80, 430, 80, 85)
  // 轴刻度短线
  draw.line(P(55, 250), P(55, 260), stroke: 1.4pt)
  draw.line(P(130, 250), P(130, 260), stroke: 1.4pt)
  draw.line(P(75, 175), P(85, 175), stroke: 1.4pt)
  draw.line(P(75, 333), P(85, 333), stroke: 1.4pt)
  draw.content(P(52, 163), $dot(q)_2$, anchor: "center")
  draw.content(P(172, 282), $dot(q)_1$, anchor: "center")

  // J(q) 映射箭头
  axis-arrow(190, 230, 255, 198, stroke: 2.6pt)
  axis-arrow(190, 278, 255, 310, stroke: 2.6pt)
  draw.content(P(230, 260), $J(q)$, anchor: "center")

  // ---- 右上：臂形 1 与椭圆 ----
  base(238, 165)
  draw.line(P(238, 165), P(320, 165), P(375, 110), stroke: 2.4pt)
  axis-arrow(295, 110, 480, 110)
  axis-arrow(375, 190, 375, 8)
  draw.line(P(305, 105), P(305, 115), stroke: 1.2pt)
  draw.line(P(435, 105), P(435, 115), stroke: 1.2pt)
  draw.line(P(370, 175), P(380, 175), stroke: 1.2pt)
  draw.line(P(370, 60), P(380, 60), stroke: 1.2pt)
  rot-ellipse(372, 112, 86, 22, 68, stroke: 2.6pt)
  draw.content(P(355, 14), $dot(x)_2$, anchor: "center")
  draw.content(P(470, 127), $dot(x)_1$, anchor: "center")

  // ---- 右下：臂形 2 与椭圆 ----
  base(345, 405)
  draw.line(P(345, 405), P(435, 405), P(378, 337), stroke: 2.4pt)
  axis-arrow(295, 337, 490, 337)
  axis-arrow(378, 415, 378, 240)
  draw.line(P(370, 395), P(380, 395), stroke: 1.2pt)
  draw.line(P(370, 280), P(380, 280), stroke: 1.2pt)
  rot-ellipse(380, 337, 56, 24, -32, stroke: 2.6pt)
  draw.content(P(355, 248), $dot(x)_2$, anchor: "center")
  draw.content(P(472, 356), $dot(x)_1$, anchor: "center")
})
