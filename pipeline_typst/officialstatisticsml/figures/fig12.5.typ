// 图 12.5　AIS 数据集中 ITBRI（巴里）与 ITRAN（拉文纳）两港之间航次示例
// 意大利示意地图上：红色箭头为航次方向（ITBRI → ITRAN），船形图标为 AIS 记录，
// 并标注各记录的 TIME 与 SPEED；圆形符号为港口。
#set page(width: 15cm, height: 15cm * 670 / 776, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 776
#let H = 670
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 简化意大利轮廓（归一化坐标 0..100 × 0..170，向下为 y 正）
#let mainland = ((12,24),(20,12),(34,8),(46,12),(58,8),(70,12),(80,20),(82,30),(74,38),(80,48),(86,60),(80,72),(86,86),(92,98),(86,112),(92,126),(88,140),(78,148),(70,142),(72,128),(64,112),(56,96),(48,80),(42,64),(34,52),(24,44),(14,38),(8,30))
#let sicily = ((58,146),(72,143),(80,152),(78,164),(64,168),(55,158))
#let sardinia = ((16,88),(26,86),(30,100),(28,116),(20,124),(14,112),(12,98))
#let italy(ox, oy, s) = {
  for poly in (mainland, sicily, sardinia) {
    let pts = ()
    for (x, y) in poly { pts.push(P(ox + x * s, oy + y * s)) }
    draw.line(..pts, close: true, fill: white, stroke: 1.4pt + luma(15))
  }
}
// 船形 AIS 记录图标
#let ship(x, y, s: 1.0) = {
  draw.line(P(x - 9 * s, y - 8 * s), P(x + 9 * s, y - 8 * s), P(x + 11 * s, y + 6 * s), P(x - 11 * s, y + 6 * s), close: true, fill: luma(20), stroke: none)
  draw.rect(P(x - 3 * s, y - 18 * s), P(x + 3 * s, y - 8 * s), fill: luma(20), stroke: none)
  draw.line(P(x, y - 22 * s), P(x, y - 18 * s), stroke: 1.6pt + luma(20))
  draw.line(P(x - 8 * s, y + 9 * s), P(x + 8 * s, y + 9 * s), stroke: 1.2pt + luma(20))
}
// 港口图标
#let port(x, y, s: 1.0) = {
  draw.circle(P(x, y), radius: 12 * s * u, fill: luma(20), stroke: none)
  draw.circle(P(x, y), radius: 5 * s * u, fill: white, stroke: none)
  draw.line(P(x - 8 * s, y), P(x + 8 * s, y), stroke: 1.2pt + white)
  draw.line(P(x, y - 8 * s), P(x, y + 8 * s), stroke: 1.2pt + white)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  italy(18, 25, 4.0)

  // 港口与航迹
  let pRAN = (360, 160)
  let pBRI = (410, 430)
  // 港口高亮圆圈
  draw.circle(P(pRAN.at(0), pRAN.at(1)), radius: 38 * u, fill: none, stroke: 1.0pt + luma(175))
  draw.circle(P(pBRI.at(0), pBRI.at(1)), radius: 38 * u, fill: none, stroke: 1.0pt + luma(175))
  // 红色航次箭头（ITBRI → ITRAN）
  draw.line(P(pBRI.at(0) - 30, pBRI.at(1) - 35), P(pRAN.at(0) + 40, pRAN.at(1) + 42), stroke: 3.2pt + rgb("#c0392b"), mark: (end: "stealth"))
  port(pRAN.at(0), pRAN.at(1))
  port(pBRI.at(0), pBRI.at(1))
  draw.content(P(290, 132), text(size: 11pt, weight: "bold", fill: rgb("#c0392b"))[ITRAN])
  draw.content(P(330, 452), text(size: 11pt, weight: "bold", fill: rgb("#c0392b"))[ITBRI])

  // AIS 记录船与时间标签（沿航线）
  let records = (
    (470, 120, [TIME=T5 SPEED=0]),
    (520, 160, [TIME=T4 SPEED=15]),
    (540, 220, [TIME=T3 SPEED=25]),
    (530, 300, [TIME=T2 SPEED=10]),
    (545, 380, [TIME=T1 SPEED=0]),
  )
  for (x, y, lab) in records {
    ship(x, y)
    draw.content(P(x + 20, y - 4), anchor: "west", text(size: 9.5pt, fill: luma(15), lab))
  }

  // 图例
  ship(48, 620)
  draw.content(P(66, 618), anchor: "west", text(size: 9pt, fill: luma(15))[AIS record])
  port(48, 650)
  draw.content(P(66, 648), anchor: "west", text(size: 9pt, fill: luma(15))[Port])
})
