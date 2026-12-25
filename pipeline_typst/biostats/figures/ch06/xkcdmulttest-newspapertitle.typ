// xkcd“绿色果冻豆与痤疮相关”报纸头版（手写 CeTZ 重绘）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 7.8cm, height: 9.57cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print", "Noto Sans SC"), size: 8pt)
#let u = 7.8 / 309
#context canvas({
  bg(u, 309, 379)
  // 手绘报纸外框
  draw.rect(P(u, 12, 12), P(u, 300, 368), fill: none, stroke: 2.4pt + black, radius: 4pt)
  // 报头 News 与左右双横线
  txt(u, 155, 35, "News", size: 21pt)
  for yy in (26, 32, 38, 44) {
    ln(u, 26, yy, 74, yy, stroke: 1.6pt + black)
    ln(u, 232, yy, 282, yy, stroke: 1.6pt + black)
  }
  // 大标题
  txt(u, 160, 84, "GREEN JELLY", size: 15.5pt)
  txt(u, 155, 114, "BEANS LINKED", size: 15.5pt)
  txt(u, 120, 145, "TO ACNE!", size: 16pt)
  ln(u, 62, 158, 170, 158, stroke: 1.8pt + black)
  // 副标题与手绘波浪线
  txt(u, 105, 176, "95% CONFIDENCE", size: 12.5pt)
  for k in range(0, 3) {
    let pts = ()
    for i in range(0, 40) { let x = 55 + i * 2.8; pts.push((x, 204 + k * 7 + 1.6 * calc.sin(i * 1.7 + k))) }
    pl(u, pts, stroke: 1.1pt + black)
  }
  // 右下角果冻豆插图框
  draw.rect(P(u, 186, 158), P(u, 282, 268), fill: none, stroke: 1.8pt + black)
  // 三颗绿色果冻豆（手绘不规则椭圆近似）
  for (cx, cy, rx, ry, ang) in ((214, 180, 17, 9, 25deg), (240, 200, 19, 10, 20deg), (252, 234, 9, 18, -8deg)) {
    let pts = ()
    for k in range(0, 24) {
      let a = 15deg * k
      let rr = 1 + 0.12 * calc.sin(3 * a + 1rad * cx)
      let px = rx * rr * calc.cos(a); let py = ry * rr * calc.sin(a)
      pts.push((cx + px * calc.cos(ang) - py * calc.sin(ang), cy + px * calc.sin(ang) + py * calc.cos(ang)))
    }
    draw.line(..pts.map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#2E9E2E"), stroke: 1.6pt + black)
  }
  // 左下小标题
  txt(u, 38, 248, "ONLY 5% CHANCE", size: 10pt, anchor: "west")
  txt(u, 38, 262, "OF COINCIDENCE!", size: 10pt, anchor: "west")
  txt(u, 196, 280, "SCIENTISTS...", size: 8.5pt, anchor: "west")
  // 正文波浪线（左下两栏 + 右下）
  for k in range(0, 4) {
    let pts = (); for i in range(0, 34) { pts.push((38 + i * 2.7, 280 + k * 8 + 1.4 * calc.sin(i * 1.6 + k))) }
    pl(u, pts, stroke: 1.0pt + black)
  }
  for k in range(0, 4) {
    let pts = (); for i in range(0, 34) { pts.push((138 + i * 2.7, 280 + k * 8 + 1.4 * calc.sin(i * 1.6 + k + 1))) }
    pl(u, pts, stroke: 1.0pt + black)
  }
  for k in range(0, 5) {
    let pts = (); for i in range(0, 32) { pts.push((196 + i * 2.6, 296 + k * 8 + 1.4 * calc.sin(i * 1.6 + k + 2))) }
    pl(u, pts, stroke: 1.0pt + black)
  }
})
