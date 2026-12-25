// 图 14.9：左为装载声学号筒的测量车照片（矢量重绘），右为旧金山湾区噪声等值线地图
#set page(width: 14cm, height: 4.97cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1126
#let H = 400
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let gray1 = luma(195)
#let gray2 = luma(150)
#let gray3 = luma(95)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧：测量车与号筒 ============
  // 地面
  draw.line(P(0, 355), P(548, 355), stroke: 1.2pt + luma(170))
  // 车斗平板
  draw.rectangle(P(20, 225), P(440, 268), fill: gray2, stroke: 1.4pt + ink)
  // 车厢（驾驶室）
  draw.line(P(420, 225), P(420, 150), P(455, 118), P(520, 118), P(542, 165), P(542, 225), close: true, stroke: 1.4pt + ink)
  draw.rectangle(P(462, 130), P(505, 165), fill: luma(225), stroke: 1pt + ink)
  draw.line(P(420, 170), P(542, 170), stroke: 1pt + ink)
  // 车架与挡泥板
  draw.line(P(60, 268), P(470, 268), stroke: 3pt + ink)
  // 车轮（后轮、前轮）
  draw.circle(P(310, 312), radius: 40 * u, fill: gray1, stroke: 2pt + ink)
  draw.circle(P(310, 312), radius: 18 * u, fill: gray2, stroke: 1.4pt + ink)
  draw.circle(P(455, 312), radius: 40 * u, fill: gray1, stroke: 2pt + ink)
  draw.circle(P(455, 312), radius: 18 * u, fill: gray2, stroke: 1.4pt + ink)
  // 大号筒：锥形喇叭 + 圆柱喉部
  draw.line(P(12, 95), P(128, 140), P(128, 200), P(12, 200), close: true, fill: gray1, stroke: 1.6pt + ink)
  draw.line(P(12, 95), P(12, 200), stroke: 2pt + ink)
  draw.rectangle(P(128, 140), P(188, 200), fill: gray2, stroke: 1.6pt + ink)
  draw.line(P(188, 140), P(240, 155), P(240, 195), P(188, 200), stroke: 1.4pt + ink)
  // 支架
  draw.line(P(70, 200), P(70, 235), stroke: 2.5pt + ink)
  draw.line(P(160, 200), P(160, 235), stroke: 2.5pt + ink)
  // 圆桶（设备）
  draw.rectangle(P(245, 148), P(330, 212), fill: gray1, stroke: 1.6pt + ink)
  draw.line(P(245, 148), P(245, 212), stroke: 3pt + ink)
  draw.ellipse(P(330, 180), radius: (8 * u, 32 * u), fill: gray2, stroke: 1.4pt + ink)
  // 平台上的仪器与两名操作人员
  draw.rectangle(P(340, 150), P(410, 220), fill: luma(210), stroke: 1.4pt + ink)
  draw.line(P(345, 160), P(405, 210), stroke: 1pt + ink)
  draw.line(P(345, 210), P(405, 160), stroke: 1pt + ink)
  // 操作人员（简化人形）
  draw.circle(P(300, 95), radius: 12 * u, fill: luma(210), stroke: 1.2pt + ink)
  draw.line(P(300, 108), P(300, 165), stroke: 3pt + ink)
  draw.line(P(282, 135), P(318, 135), stroke: 2.2pt + ink)
  draw.circle(P(350, 100), radius: 12 * u, fill: luma(210), stroke: 1.2pt + ink)
  draw.line(P(350, 113), P(350, 170), stroke: 3pt + ink)
  draw.line(P(332, 140), P(368, 140), stroke: 2.2pt + ink)

  // ============ 右侧：噪声等值线地图 ============
  draw.rect(P(560, 6), P(1120, 396), stroke: 1.6pt + ink)
  // 街道网（浅灰细线）
  for k in range(0, 12) {
    let y = 40 + k * 30
    draw.line(P(575, y), P(1108, y + 8), stroke: 0.5pt + luma(175))
  }
  for k in range(0, 14) {
    let x = 585 + k * 38
    draw.line(P(x, 12), P(x + 12, 390), stroke: 0.5pt + luma(175))
  }
  // 海湾岸线（左下角）
  draw.line(P(580, 340), P(640, 350), P(700, 365), P(760, 360), P(820, 380), stroke: 1.2pt + ink)
  // 等值线（以测点为中心的嵌套椭圆）
  let cols = (luma(70), luma(70), luma(70), luma(70), luma(70), luma(70))
  for k in range(0, 6) {
    let rx = 45 + k * 40
    let ry = 32 + k * 30
    let el = range(0, 73).map(i => {
      let a = i * 5deg
      P(832 + rx * calc.cos(a), 180 + ry * calc.sin(a) * 1.15)
    })
    draw.line(..el, stroke: (paint: cols.at(k), thickness: 1.3pt))
  }
  // 测点与放射线
  let dots = ((640, 150), (700, 105), (765, 90), (860, 92), (940, 120), (1000, 160), (1030, 250),
    (960, 310), (880, 330), (790, 300), (720, 260), (660, 220))
  for (x, y) in dots {
    draw.line(P(832, 180), P(x, y), stroke: 0.6pt + luma(110))
    draw.circle(P(x, y), radius: 4 * u, fill: ink, stroke: none)
  }
  // 测点中心
  draw.circle(P(832, 180), radius: 4.5 * u, fill: ink, stroke: none)
  // 等值线标注
  draw.content(P(770, 118), anchor: "center", text(size: 8pt, fill: ink)[75])
  draw.content(P(770, 285), anchor: "center", text(size: 8pt, fill: ink)[90])
  draw.content(P(920, 205), anchor: "center", text(size: 8pt, fill: ink)[75])
  draw.content(P(910, 120), anchor: "center", text(size: 8pt, fill: ink)[90])
  draw.content(P(655, 345), anchor: "center", text(size: 10pt, fill: ink)[E R   B A Y])
})
