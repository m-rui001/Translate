// 图 9.9  聚焦与散焦透镜中正负粒子（红实线/蓝虚线）的轨迹交替振荡
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9cm, height: 2.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 213
#let H = 60
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 中心轴
  draw.line(P(0, 30), P(213, 30), stroke: (paint: black, thickness: 0.5pt), mark: (end: "stealth", fill: black, scale: 0.4))
  // 透镜平面（等间距竖虚线）
  for k in range(13) {
    let x = 8 + k * 16.2
    draw.line(P(x, 2), P(x, 58), stroke: (paint: black, thickness: 0.45pt, dash: "dashed"))
  }
  // 红色实线：先聚焦后散焦的逐节振荡轨迹
  let red = ((0, 14), (8, 9), (24, 26), (40, 44), (56, 44), (72, 29), (88, 29), (104, 11),
    (120, 26), (136, 30), (152, 29), (168, 17), (184, 23), (200, 39), (213, 44))
  draw.line(..red.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#d22b2b"), thickness: 0.8pt))
  // 蓝色虚线：与之反相的轨迹
  let blue = ((0, 18), (8, 18), (24, 15), (40, 13), (56, 27), (72, 30), (88, 30), (104, 43),
    (120, 30), (136, 18), (152, 18), (168, 32), (184, 30), (200, 18), (213, 14))
  draw.line(..blue.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#2f5cc7"), thickness: 0.8pt, dash: "dashed"))
  // 左端入射方向红箭头、右端出射标记
  draw.line(P(0, 12), P(12, 12), stroke: (paint: rgb("#d22b2b"), thickness: 0.7pt), mark: (start: "stealth", fill: rgb("#d22b2b"), scale: 0.4))
  draw.circle(P(210, 23), radius: 1.6 * u, fill: black, stroke: none)
  draw.line(P(205, 39), P(213, 44), stroke: (paint: rgb("#2f5cc7"), thickness: 0.7pt), mark: (end: "stealth", fill: rgb("#2f5cc7"), scale: 0.4))
})
