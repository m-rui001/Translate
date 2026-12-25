// 图 12.7　错误记录（左）与数据缺失（右）示例
// 左图：ITGOA/ITRAN/ITNAP 三港之间的航次，绿色为正常记录，红色为错误记录；
// 右图：ITGOA 到达 ITOLB 的航次中缺失到达港（以 ? 标示）。
#set page(width: 15cm, height: 15cm * 577 / 1353, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1353
#let H = 577
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let mainland = ((12,24),(20,12),(34,8),(46,12),(58,8),(70,12),(80,20),(82,30),(74,38),(80,48),(86,60),(80,72),(86,86),(92,98),(86,112),(92,126),(88,140),(78,148),(70,142),(72,128),(64,112),(56,96),(48,80),(42,64),(34,52),(24,44),(14,38),(8,30))
#let sicily = ((58,146),(72,143),(80,152),(78,164),(64,168),(55,158))
#let sardinia = ((16,88),(26,86),(30,100),(28,116),(20,124),(14,112),(12,98))
#let italy(ox, oy, s) = {
  for poly in (mainland, sicily, sardinia) {
    let pts = ()
    for (x, y) in poly { pts.push(P(ox + x * s, oy + y * s)) }
    draw.line(..pts, close: true, fill: white, stroke: 1.3pt + luma(15))
  }
}
#let ship(x, y, s: 0.75, col: luma(20)) = {
  draw.line(P(x - 9 * s, y - 8 * s), P(x + 9 * s, y - 8 * s), P(x + 11 * s, y + 6 * s), P(x - 11 * s, y + 6 * s), close: true, fill: col, stroke: none)
  draw.rect(P(x - 3 * s, y - 18 * s), P(x + 3 * s, y - 8 * s), fill: col, stroke: none)
  draw.line(P(x, y - 22 * s), P(x, y - 18 * s), stroke: 1.2pt + col)
}
#let port(x, y, s: 0.7) = {
  draw.circle(P(x, y), radius: 11 * s * u, fill: luma(20), stroke: none)
  draw.circle(P(x, y), radius: 4 * s * u, fill: white, stroke: none)
}
#let arr(a, b, col) = draw.line(a, b, stroke: 2.2pt + col, mark: (end: "stealth"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左图：错误记录 ----------
  italy(30, 30, 3.2)
  let ga = (95, 150)    // ITGOA
  let ran = (205, 128)  // ITRAN
  let nap = (420, 265)  // ITNAP
  let bri = (280, 330)  // 中间港口
  // 港口
  for (x, y) in (ga, ran, nap, bri) { port(x, y) }
  draw.circle(P(ran.at(0), ran.at(1)), radius: 24 * u, fill: none, stroke: 1.0pt + luma(165))
  draw.circle(P(nap.at(0), nap.at(1)), radius: 24 * u, fill: none, stroke: 1.0pt + luma(165))
  draw.content(P(90, 115), text(size: 8.6pt, weight: "bold", fill: rgb("#c0392b"))[ITGOA])
  draw.content(P(165, 92), text(size: 8.6pt, weight: "bold", fill: rgb("#c0392b"))[ITRAN])
  draw.content(P(410, 240), text(size: 8.6pt, weight: "bold", fill: rgb("#c0392b"))[ITNAP])

  // 红色错误记录箭头（自 ITRAN 出发的两条错误记录）
  arr(P(200, 145), P(130, 250), rgb("#c0392b"))
  arr(P(212, 150), P(290, 255), rgb("#c0392b"))
  // 绿色正常记录箭头
  arr(P(120, 185), P(205, 285), rgb("#27ae60"))
  arr(P(245, 320), P(330, 330), rgb("#27ae60"))
  // 船形 AIS 记录
  let ships = ((122, 152), (248, 148), (142, 262), (280, 238), (318, 305), (150, 310), (320, 345))
  for (x, y) in ships { ship(x, y) }
  // 时间/速度标签
  let labels = (
    (18, 205, [TIME=T1 SPEED=0]),
    (92, 385, [TIME=T2 SPEED=25]),
    (72, 445, [TIME=T4 SPEED=20]),
    (235, 185, [TIME=T3 SPEED=0]),
    (340, 355, [TIME=T5 SPEED=0]),
  )
  for (x, y, lab) in labels { draw.content(P(x, y), anchor: "west", text(size: 5.8pt, fill: luma(20), lab)) }

  // ---------- 右图：数据缺失 ----------
  italy(690, 35, 3.4)
  let ga2 = (760, 155)
  let cvv = (905, 180)
  let olb = (700, 290)
  port(ga2.at(0), ga2.at(1))
  port(cvv.at(0), cvv.at(1))
  port(olb.at(0), olb.at(1))
  draw.circle(P(olb.at(0), olb.at(1)), radius: 30 * u, fill: none, stroke: 1.0pt + luma(165))
  draw.content(P(735, 110), text(size: 9.2pt, weight: "bold", fill: rgb("#c0392b"))[ITGOA])
  draw.content(P(875, 150), text(size: 9.2pt, weight: "bold", fill: rgb("#c0392b"))[ITCVV])
  draw.content(P(700, 310), text(size: 9.2pt, weight: "bold", fill: rgb("#c0392b"))[ITOLB])
  draw.content(P(724, 245), text(size: 13pt, fill: rgb("#c0392b"))[?])
  // 缺失到达港的灰色船形标记（ITGOA 下方三个）
  for yy in (185, 220, 255) { ship(758, yy, col: luma(150)) }
  // 绿色与红色航次箭头
  arr(P(775, 165), P(800, 285), rgb("#27ae60"))
  arr(P(790, 168), P(820, 290), rgb("#c0392b"))
  let labels2 = (
    (610, 180, [TIME=T1 SPEED=0]),
    (612, 240, [TIME=T2 SPEED=15]),
    (830, 85, [TIME=T3 SPEED=0]),
    (832, 190, [TIME=T4 SPEED=25]),
    (880, 240, [TIME=T5 SPEED=0]),
    (622, 290, [TIME=T6 SPEED=15]),
  )
  for (x, y, lab) in labels2 { draw.content(P(x, y), anchor: "west", text(size: 5.6pt, fill: luma(20), lab)) }

  // 图例（左下）
  ship(50, 500)
  draw.content(P(70, 498), anchor: "west", text(size: 7.4pt, fill: luma(20))[AIS record])
  port(50, 540)
  draw.content(P(70, 538), anchor: "west", text(size: 7.4pt, fill: luma(20))[Port])
})
