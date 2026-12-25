// 图 3.7 脑震荡发生率与比赛场次的生态学关系
// 散点图：横轴为比赛场次（0–350），纵轴为脑震荡次数（0–12）；红点为各观测单位，
// 灰色斜线为线性趋势线，右上角深灰点为高杠杆观测。
#import "@preview/cetz:0.5.3"
#set page(width: 14.000cm, height: 12.000cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let trotate(ang, body) = rotate(ang, reflow: true, body)
#cetz.canvas({
  import cetz.draw: *
  let U = 14.0cm / 665
  let P(x, y) = (x * U, -y * U)
  let lw(px) = px * U

  rect(P(0, 0), P(665, 570), fill: white, stroke: none)

  // 坐标轴
  line(P(87, 20.5), P(87, 483), stroke: (paint: black, thickness: lw(1.8)))
  line(P(87, 483), P(640, 483), stroke: (paint: black, thickness: lw(1.8)))
  // 纵轴刻度（0–12）
  for k in range(0, 13) {
    let y = 483 - 38.54 * k
    line(P(76, y), P(87, y), stroke: (paint: black, thickness: lw(1.5)))
    content(P(70, y), anchor: "east", text(size: 7.4pt, fill: rgb("#222222"), str(k)))
  }
  // 横轴刻度（0–350，步长 50）
  for k in range(0, 8) {
    let x = 87 + 79 * k
    line(P(x, 483), P(x, 495), stroke: (paint: black, thickness: lw(1.5)))
    content(P(x, 502), anchor: "north", text(size: 7.4pt, fill: rgb("#222222"), str(k * 50)))
  }
  // 轴标题
  content(P(32, 250), anchor: "center",
    text(size: 9pt, weight: "bold", trotate(-90deg)[脑震荡次数]))
  content(P(360, 542), anchor: "center",
    text(size: 9pt, weight: "bold", [比赛场次]))

  // 线性趋势线
  line(P(112, 479), P(561, 233), stroke: (paint: rgb("#bdb2b2"), thickness: lw(2.2)))

  // 观测点（由原图逐点量取，坐标取整数）
  let pts = (
    (12,1),(13,0),(27,2),(32,1),(37,1),(42,0),(48,1),(54,3),(55,0),(55,1),
    (68,3),(70,0),(71,1),(79,0),(81,2),(89,3),(97,0),(98,1),(98,2),(101,5),
    (102,2),(108,2),(110,3),(117,4),(118,3),(124,2),(129,2),(133,0),(139,2),(139,6),
    (151,1),(151,8),(162,1),(170,6),(173,2),(174,7),(177,4),(182,8),(188,2),(197,5),
    (202,4),(219,0),(236,11),(317,4),
  )
  for (x, y) in pts {
    let px = 87 + 1.58 * x
    let py = 483 - 38.54 * y
    circle(P(px, py), radius: 3.2 * U, fill: rgb("#a83232"), stroke: (paint: rgb("#7d2020"), thickness: lw(0.6)))
  }
  // 右上角深灰色高杠杆点
  circle(P(87 + 1.58 * 282, 483 - 38.54 * 11), radius: 3.2 * U,
    fill: rgb("#555555"), stroke: (paint: rgb("#333333"), thickness: lw(0.6)))
})
