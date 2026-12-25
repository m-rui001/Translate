// 图 9.7：非线性问题与线性问题的对照（a 非线性 / b 线性）
#import "../fig_common.typ": *
#let W = 1381
#let H = 780
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  rect(P, 2, 2, 688, 625, fill: white, stroke: black, w: 1.6pt)
  rect(P, 692, 2, 1379, 625, fill: white, stroke: black, w: 1.6pt)
  rect(P, 2, 627, 688, 778, fill: white, stroke: black, w: 1.6pt)
  rect(P, 692, 627, 1379, 778, fill: white, stroke: black, w: 1.6pt)
  draw.content(P(345, 705), text(font: sans-font, size: 30pt, "a) 非线性"), anchor: "center", padding: 0pt)
  draw.content(P(1035, 705), text(font: sans-font, size: 30pt, "b) 线性"), anchor: "center", padding: 0pt)
  // ===== 左：圆内圆 / 圆外三角 =====
  let cx = 330
  let cy = 300
  draw.line(P(60, cy), P(620, cy), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(cx, 40), P(cx, 590), stroke: (paint: black, thickness: 1.6pt))
  draw.content(P(40, cy - 15), text(font: sans-font, size: 20pt, "y"), anchor: "center", padding: 0pt)
  draw.content(P(cx + 8, 615), text(font: sans-font, size: 20pt, "x"), anchor: "center", padding: 0pt)
  draw.content(P(cx - 6, 510), text(font: sans-font, size: 16pt, "0"), anchor: "center", padding: 0pt)
  draw.circle(P(cx, cy), radius: 170 * u, fill: none, stroke: (paint: black, thickness: 1.6pt))
  draw.content(P(520, 370), text(font: sans-font, size: 17pt, "Best hyperplane"), anchor: "center", padding: 0pt)
  // 圆内灰圆
  for (x, y) in ((270, 245), (330, 215), (400, 260), (440, 330), (380, 340), (320, 320), (290, 370), (350, 395), (420, 390), (470, 420), (330, 440)) {
    draw.circle(P(x, y), radius: 20 * u, fill: rgb("#c0c0c0"), stroke: rgb("#7a7a7a"))
  }
  // 圆外灰三角
  for (x, y) in ((130, 200), (240, 115), (480, 115), (600, 190), (610, 320), (590, 440), (470, 520), (350, 545), (200, 500), (110, 430), (160, 330), (250, 260), (290, 270), (520, 300), (540, 390), (430, 450), (240, 420), (180, 150), (520, 160)) {
    poly(P, ((x, y - 20), (x + 20, y + 16), (x - 20, y + 16)), fill: rgb("#c0c0c0"), stroke: rgb("#7a7a7a"), w: 1pt, close: true)
  }
  // ===== 右：左下三角、右上圆 =====
  draw.line(P(760, 580), P(1340, 580), stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(760, 580), P(760, 40), stroke: (paint: black, thickness: 2.4pt))
  draw.content(P(735, 60), text(font: sans-font, size: 20pt, "y"), anchor: "center", padding: 0pt)
  draw.content(P(1345, 605), text(font: sans-font, size: 20pt, "x"), anchor: "center", padding: 0pt)
  draw.content(P(742, 615), text(font: sans-font, size: 16pt, "0"), anchor: "center", padding: 0pt)
  // 三角（左下）
  for (x, y) in ((760, 350), (810, 495), (790, 560), (940, 360), (995, 400), (1160, 280), (1300, 220), (1215, 100), (1085, 150), (1030, 100), (975, 75), (880, 250), (1085, 240)) {
    poly(P, ((x, y - 20), (x + 20, y + 16), (x - 20, y + 16)), fill: rgb("#c0c0c0"), stroke: rgb("#7a7a7a"), w: 1pt, close: true)
  }
  // 圆（右上）
  for (x, y) in ((1390, 220), (1320, 280), (1250, 330), (1150, 415), (1040, 360), (1070, 430), (980, 470), (1110, 290), (1210, 200), (1270, 170), (930, 500), (1000, 500)) {
    draw.circle(P(calc.min(x, 1362), y), radius: 20 * u, fill: rgb("#c0c0c0"), stroke: rgb("#7a7a7a"))
  }
})
