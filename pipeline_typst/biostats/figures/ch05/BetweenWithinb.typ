// 两簇的簇内与簇间距离结构（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 12.08cm, margin: 0pt)
#let u = 10.0 / 1193
#context canvas({
  bg(u, 1193, 1441)
  draw.rect((0, 0), (10, -12.08), fill: rgb("#4C7A4C"), stroke: none)
  let orange = rgb("#FC6C4C"); let green = rgb("#56C55A"); let dark = rgb("#2B2B2B")
  let c1 = (360, 370); let c2 = (680, 1050)
  // 两簇的成员点，以中心呈星形连线
  let g1 = ((60, 360), (230, 60), (590, 100), (420, 300), (175, 555), (360, 490), (475, 545), (560, 535), (70, 545), (280, 700), (640, 410), (690, 470), (530, 690))
  let g2 = ((130, 1200), (370, 990), (580, 1310), (800, 950), (930, 1060), (1120, 980), (1150, 1140), (880, 1150), (410, 1260), (600, 1400), (560, 1150), (900, 1220))
  for p in g1 {
    ln(u, c1.at(0), c1.at(1), p.at(0), p.at(1), stroke: 5pt + rgb("#222222"))
    draw.circle(P(u, p.at(0), p.at(1)), radius: 24 * u, fill: none, stroke: 6pt + dark)
  }
  for p in g2 {
    ln(u, c2.at(0), c2.at(1), p.at(0), p.at(1), stroke: 5pt + rgb("#222222"))
    draw.circle(P(u, p.at(0), p.at(1)), radius: 24 * u, fill: none, stroke: 6pt + dark)
  }
  // 两个簇中心（橙色大圆点）与簇间连线
  dot(u, c1.at(0), c1.at(1), r: 58, fill: orange)
  dot(u, c2.at(0), c2.at(1), r: 58, fill: orange)
  ln(u, c1.at(0), c1.at(1), c2.at(0), c2.at(1), stroke: 10pt + orange)
})
