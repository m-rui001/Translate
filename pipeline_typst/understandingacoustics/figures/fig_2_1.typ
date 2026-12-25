// 图 2.1：简谐振动的旋转矢量（相量）表示与 x(t) = A cos(ωt + φ) 的几何关系
#set page(width: 14cm, height: 11.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 560
#let H = 476
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  let ox = 150
  let oy = 360
  draw.line(P(30, oy), P(535, oy), stroke: 1.8pt + ink)
  draw.line(P(ox, 450), P(ox, 25), stroke: 1.8pt + ink)
  draw.line(P(535, oy), P(520, oy - 6), stroke: 1.8pt + ink)
  draw.line(P(535, oy), P(520, oy + 6), stroke: 1.8pt + ink)
  draw.line(P(ox, 25), P(ox - 6, 40), stroke: 1.8pt + ink)
  draw.line(P(ox, 25), P(ox + 6, 40), stroke: 1.8pt + ink)
  draw.content(P(548, oy), anchor: "east", text(size: 18pt, style: "italic", fill: ink)[Re])
  draw.content(P(ox, 12), anchor: "center", text(size: 18pt, style: "italic", fill: ink)[Im])
  // 参考圆
  let R = 150
  draw.circle(P(ox, oy), radius: R * u, stroke: (paint: luma(110), thickness: 1.2pt, dash: (7pt, 5pt)))
  // 旋转矢量（相角 50°）
  let ang = 50deg
  let tip = (ox + R * calc.cos(ang), oy - R * calc.sin(ang))
  draw.line(P(ox, oy), P(tip.at(0), tip.at(1)), stroke: 2.6pt + ink)
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0) - 20, tip.at(1) + 4), stroke: 2.6pt + ink)
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0) - 8, tip.at(1) + 18), stroke: 2.6pt + ink)
  // 投影虚线
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0), oy), stroke: (paint: ink, thickness: 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(tip.at(0), tip.at(1)), P(ox, tip.at(1)), stroke: (paint: ink, thickness: 1.4pt, dash: (7pt, 5pt)))
  // 标注
  draw.content(P(ox + 95, oy - 105), anchor: "center", text(size: 20pt, style: "italic", fill: ink)[A])
  draw.content(P(tip.at(0) + 6, oy - 22), anchor: "west", text(size: 18pt, fill: ink)[$x(t) = A cos(omega t + phi)$])
  // 相角弧
  let arc = range(0, 26).map(i => {
    let a = i * ang / 25
    P(ox + 62 * calc.cos(a), oy - 62 * calc.sin(a))
  })
  draw.line(..arc, stroke: 1.8pt + ink)
  draw.content(P(ox + 92, oy - 38), anchor: "center", text(size: 18pt, fill: ink)[$omega t + phi$])
  // 旋转方向弧箭头
  let arc2 = range(0, 26).map(i => {
    let a = 110deg + i * 60deg / 25
    P(ox + R * 0.78 * calc.cos(a), oy - R * 0.78 * calc.sin(a))
  })
  draw.line(..arc2, stroke: 1.6pt + ink)
  draw.line(P(ox + R * 0.78 * calc.cos(170deg), oy - R * 0.78 * calc.sin(170deg)),
    P(ox + R * 0.78 * calc.cos(170deg) - 14, oy - R * 0.78 * calc.sin(170deg) - 2), stroke: 1.6pt + ink)
  draw.line(P(ox + R * 0.78 * calc.cos(170deg), oy - R * 0.78 * calc.sin(170deg)),
    P(ox + R * 0.78 * calc.cos(170deg) + 2, oy - R * 0.78 * calc.sin(170deg) - 14), stroke: 1.6pt + ink)
  draw.content(P(ox - 55, oy - 115), anchor: "center", text(size: 18pt, style: "italic", fill: ink)[$omega$])
})
