// 图 6.12 热流与水流场中的控制体（控制体 R、表面 S、微元 dR、dS）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1068
#let ph = 712
#let u = 12.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.8pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 不规则封闭控制体边界 S（平滑闭合曲线）
  let boundary = (
    (440, 62), (560, 50), (690, 78), (790, 150), (838, 255), (840, 380),
    (812, 500), (760, 580), (650, 635), (520, 650), (400, 628), (300, 590),
    (215, 540), (150, 470), (120, 390), (105, 300), (140, 205), (230, 128),
    (330, 82), (440, 62),
  )
  // 用闭合折线近似（点足够密时平滑）
  let pts = ()
  for i in range(0, boundary.len()) {
    let p = boundary.at(i)
    pts = pts + (P(p.at(0), p.at(1)),)
  }
  draw.line(..pts, stroke: 4.4pt, close: true)
  // 左下角阴影（灰度点/短线示意阴影）
  for k in range(0, 130) {
    let x = 100 + calc.rem(k * 37, 190)
    let y = 300 + calc.rem(k * 53, 290)
    // 仅取靠近左下边界内部的点
    draw.circle(P(x, y), radius: 2.2 * u, fill: rgb(60, 60, 60), stroke: none)
  }
  // R 标签
  L(320, 300, [R], size: 22pt)
  // S 标签（底部边界断开处）
  draw.rect(P(355, 618), P(420, 652), fill: white, stroke: none)
  L(388, 640, [S], size: 20pt)
  // dR 虚线微元与标注
  draw.rect(P(560, 448), P(650, 528), stroke: 2.4pt, dash: (12pt, 8pt))
  draw.line(P(650, 488), P(725, 500), P(745, 500), stroke: 2.2pt)
  draw.line(P(680, 448), P(650, 500), stroke: 2.0pt)
  L(455, 500, [dR], size: 20pt)
  L(605, 488, [•], size: 16pt)
  // 微元内散点
  draw.circle(P(605, 490), radius: 6 * u, fill: black, stroke: none)
  // 热源项 qdot W/m³ 标注
  draw.circle(P(622, 330), radius: 8 * u, fill: black, stroke: none)
  draw.line(P(630, 340), P(690, 372), P(700, 372), stroke: 2.4pt)
  draw.line(P(700, 360), P(700, 385), stroke: 2.4pt)
  draw.line(P(700, 372), P(760, 372), stroke: 4.6pt)
  L(830, 372, $dot(q) " W/m"^3$, size: 20pt)
  // 表面微元 dS（弯曲小片）
  draw.line(P(610, 190), P(700, 155), P(765, 205), P(800, 265), P(700, 255), P(640, 235), P(610, 190), stroke: 3.0pt, fill: white)
  // dS 标注引线
  draw.line(P(520, 190), P(590, 190), P(625, 205), stroke: 2.2pt)
  L(480, 190, [dS], size: 20pt)
  // 法向矢量 n、速度 u、热流 q 箭头
  arrow((735, 215), (900, 100), stroke: 3.2pt)
  L(915, 85, $n$, size: 20pt)
  arrow((735, 215), (1000, 160), stroke: 3.2pt)
  L(1015, 150, $u$, size: 20pt)
  arrow((735, 230), (1000, 255), stroke: 3.2pt)
  L(1015, 262, $q$, size: 20pt)
  draw.circle(P(735, 220), radius: 7 * u, fill: black, stroke: none)
})
