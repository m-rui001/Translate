// 图 12.4：函数 f(x) 在 a、c、b 三点的切线与曲线位置关系
#set page(width: 12cm, height: 8.17cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1091.0
#let PH = 743.0
#let u = 12cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  let ox = 125
  let oy = 625
  draw.line(P(ox, 70), P(ox, oy), stroke: 1.4pt)
  draw.line(P(ox, oy), P(1080, oy), stroke: 1.4pt)
  draw.content(P(55, 330), anchor: "center", text(size: 20pt)[$f(x)$])

  // 曲线：左端下降 → 谷 → 上升至峰 → 右端下降
  let anchors = (
    (125, 425), (160, 480), (200, 520), (250, 545), (300, 557), (350, 555),
    (405, 540), (470, 515), (550, 475), (640, 420), (730, 360), (820, 300),
    (890, 250), (940, 230), (990, 245), (1030, 300), (1065, 420),
  )
  let curve = ()
  for i in range(anchors.len() - 1) {
    let (xa, ya) = anchors.at(i)
    let (xb, yb) = anchors.at(i + 1)
    for j in range(8) {
      let t = j / 8
      curve.push(P(xa + (xb - xa) * t, ya + (yb - ya) * t))
    }
  }
  curve.push(P(1065, 420))
  draw.line(..curve, stroke: 1.6pt)

  // 三条竖直标记线：a、c、b
  for (x, lab, ytop) in ((250, [$a$], 545), (405, [$c$], 540), (955, [$b$], 238)) {
    draw.line(P(x, ytop), P(x, oy), stroke: 1.2pt)
    draw.content(P(x, oy + 42), anchor: "center", text(size: 18pt, lab))
  }

  // 三条点状切线
  draw.line(P(130, 607), P(370, 467), stroke: (paint: black, thickness: 1.2pt, dash: "dotted"))
  draw.line(P(345, 575), P(510, 495), stroke: (paint: black, thickness: 1.2pt, dash: "dotted"))
  draw.line(P(130, 590), P(1065, 190), stroke: (paint: black, thickness: 1.2pt, dash: "dotted"))
})
