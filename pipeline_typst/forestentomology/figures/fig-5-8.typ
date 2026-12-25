// 图 5.8 Allee 效应与密度依赖（人均增长率–丰度曲线）
// 原图 903×781 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 903
#let PH = 781
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let ax0 = 150
  let ax1 = 880
  let ay0 = 22
  let ay1 = 712

  // 坐标轴
  draw.line(P(ax0, ay0), P(ax0, ay1), stroke: 3pt + rgb("#111111"))
  draw.line(P(ax0, ay1), P(ax1, ay1), stroke: 3pt + rgb("#111111"))
  draw.content(P(ax0 + 18, ay0 + 8), anchor: "west", text(size: 14.4pt)[+])
  draw.content(P(ax0 + 18, ay1 - 30), anchor: "west", text(size: 14.4pt)[−])

  // 零增长水平红色虚线
  let y0 = 362
  draw.line(P(ax0, y0), P(ax1, y0),
    stroke: (paint: rgb("#D62728"), thickness: 3.4pt, dash: "dashed"))

  // 蓝色曲线：左端负、过阈值（0.15? 坐标 x=180）、极大（x=315,y=258）、过 K（x=565）、向右下
  let ctrl = (
    (158, 430), (185, 362), (215, 300), (260, 270), (315, 258),
    (370, 270), (430, 305), (500, 340), (565, 362), (640, 405),
    (740, 470), (820, 530), (880, 570),
  )
  // Catmull-Rom 平滑
  let curve = ()
  for i in range(ctrl.len() - 1) {
    let p0 = ctrl.at(i)
    let p1 = ctrl.at(i + 1)
    let pm = if i > 0 { ctrl.at(i - 1) } else { p0 }
    let pn = if i + 2 < ctrl.len() { ctrl.at(i + 2) } else { p1 }
    for k in range(20) {
      let t = k / 20
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p0.at(0)) + (-pm.at(0) + p1.at(0)) * t + (2 * pm.at(0) - 5 * p0.at(0) + 4 * p1.at(0) - pn.at(0)) * t2 + (-pm.at(0) + 3 * p0.at(0) - 3 * p1.at(0) + pn.at(0)) * t3)
      let y = 0.5 * ((2 * p0.at(1)) + (-pm.at(1) + p1.at(1)) * t + (2 * pm.at(1) - 5 * p0.at(1) + 4 * p1.at(1) - pn.at(1)) * t2 + (-pm.at(1) + 3 * p0.at(1) - 3 * p1.at(1) + pn.at(1)) * t3)
      curve.push(P(x, y))
    }
  }
  curve.push(P(ctrl.last().at(0), ctrl.last().at(1)))
  draw.line(..curve, stroke: 3.6pt + rgb("#3E4AA8"))

  // 阈值点（空心圆）与 K 点（实心圆）
  draw.circle(P(185, 362), radius: 15 * u, fill: white, stroke: 3pt + rgb("#111111"))
  draw.circle(P(565, 362), radius: 16 * u, fill: rgb("#111111"), stroke: none)

  // 竖向点线
  draw.line(P(185, 362), P(185, ay1),
    stroke: (paint: rgb("#111111"), thickness: 2.2pt, dash: "dotted"))
  draw.line(P(565, 362), P(565, ay1),
    stroke: (paint: rgb("#111111"), thickness: 2.2pt, dash: "dotted"))

  // 顶部密度依赖大括号（灰色）
  let gr = 1.8pt + rgb("#777777")
  // 左括号：x 155..300
  draw.line(P(155, 190), P(165, 175), P(305, 175), P(315, 190), stroke: gr)
  draw.line(P(165, 175), P(178, 120), P(190, 175), stroke: gr)
  draw.line(P(270, 175), P(284, 120), P(298, 175), stroke: gr)
  // 右括号：x 315..880
  draw.line(P(315, 190), P(330, 175), P(880, 175), P(880, 195), stroke: gr)
  draw.line(P(330, 175), P(345, 120), P(360, 175), stroke: gr)
  draw.line(P(760, 175), P(790, 120), P(820, 175), stroke: gr)

  // 顶部文字
  draw.content(P(400, 60), anchor: "center", text(size: 15.0pt)[（+）密度依赖])
  draw.content(P(660, 105), anchor: "center", text(size: 16.8pt)[（−）密度依赖])
  // 蓝色小箭头指向左括号
  draw.line(P(330, 85), P(255, 165), stroke: 3pt + rgb("#3E4AA8"),
    mark: (end: "stealth", fill: rgb("#3E4AA8"), scale: 0.9))

  // 阈值 / K 标注
  draw.content(P(370, 575), anchor: "center", text(size: 10.2pt)[Allee 效应（灭绝）])
  draw.content(P(370, 635), anchor: "center", text(size: 15.0pt)[阈值])
  draw.line(P(225, 650), P(190, 705), stroke: 3.4pt + rgb("#3E4AA8"),
    mark: (end: "stealth", fill: rgb("#3E4AA8"), scale: 0.9))
  draw.content(P(650, 595), anchor: "center", text(size: 15.6pt)[K])
  draw.line(P(620, 630), P(578, 705), stroke: 3.4pt + rgb("#3E4AA8"),
    mark: (end: "stealth", fill: rgb("#3E4AA8"), scale: 0.9))

  // 轴标题
  draw.content(P(42, 370), anchor: "center",
    text(size: 13.8pt)[#rotate(-90deg, reflow: true)[人均种群增长率]])
  draw.content(P(510, 748), anchor: "center", text(size: 16.2pt)[丰度（N）])

  // 极小文字（原图左侧灰度小字，示意：增长率/个体）
  draw.content(P(105, 350), anchor: "east", text(size: 1.8pt, fill: rgb("#888888"))[增长率（每个 \ 800/800）])
  draw.content(P(105, 372), anchor: "east", text(size: 2.4pt)[0])
})
