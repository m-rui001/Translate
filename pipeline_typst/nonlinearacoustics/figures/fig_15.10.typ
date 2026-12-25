// =====================================================================
// 图 15.10 —— 不同组织/生物中峰值正压（Peak Positive Pressure）的散点图
// 原图：figures/fig_15.10.png（746×559 px）
//   纵轴 Peak Positive Pressure (MPa)（0.1–100，对数）
//   横轴类别：Fetal Bone、Lung、Intestine、Kidney、Heart、Embryo、Larvae
//   三类符号：● Focused piezo、◆ Spherical spark、▲ Focused spark
//   “— Hemorrhage —” 标注前三类
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 760
#let H = 620
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 右侧留 10 px 边距、左侧为纵轴标题留白
#let P(x, y) = ((x + 10) * u, -y * u)

// 纵轴：log10(MPa)∈[-1,2] → px 455..30；类别 x 位置
#let Y(v) = 455 - (455 - 30) * (calc.log(v, base: 10) + 1) / 3
#let cats = (95, 165, 235, 305, 375, 445, 515)

#let dot(x, v) = draw.circle(P(x, Y(v)), radius: 7 * u, fill: black, stroke: none)
#let diamond(x, v) = draw.line(P(x, Y(v) - 10), P(x + 9, Y(v)), P(x, Y(v) + 10), P(x - 9, Y(v)), close: true, fill: black, stroke: none)
#let tri(x, v) = draw.line(P(x, Y(v) - 10), P(x + 9, Y(v) + 7), P(x - 9, Y(v) + 7), close: true, fill: black, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(75, 30), P(75, 440), stroke: 1.4pt)
  draw.line(P(75, 440), P(560, 440), stroke: 1.4pt)
  // y 刻度
  for (lab, v) in (("100", 100), ("10", 10), ("1", 1), ("0.1", 0.1)) {
    draw.line(P(75, Y(v)), P(63, Y(v)), stroke: 1.1pt)
    draw.content(P(55, Y(v)), text(size: 11pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(4, 240), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[峰值正压（MPa）]), anchor: "center")
  // 类别标签（旋转 90°）
  let names = ("胎骨", "肺", "肠", "肾", "心脏", "胚胎", "幼体")
  for (i, name) in names.enumerate() {
    let x = cats.at(i)
    draw.line(P(x, 440), P(x, 452), stroke: 1.1pt)
    draw.content(P(x, 462), rotate(90deg, reflow: true, text(size: 11pt, weight: "bold")[#name]), anchor: "north")
  }
  // 出血范围括号（置于旋转类别标签下方，避免重叠）
  draw.line(P(60, 578), P(270, 578), stroke: 1.2pt)
  draw.content(P(165, 566), text(size: 11.5pt, weight: "bold")[——出血——], anchor: "center")

  // 数据点
  dot(cats.at(0), 0.5)
  diamond(cats.at(1), 1.25)
  dot(cats.at(2), 2.1)
  tri(cats.at(2), 3.0)
  diamond(cats.at(3), 3.2)
  dot(cats.at(3), 43)
  dot(cats.at(4), 5.2)
  diamond(cats.at(5), 10.0)
  diamond(cats.at(6), 1.0)

  // 图例框（右上，压到 10–128 px 以免遮挡胚胎/心脏数据点）
  draw.rect(P(345, 12), P(730, 128), stroke: 1.6pt)
  dot(385, 75)
  draw.content(P(410, Y(75)), text(size: 11.5pt, weight: "bold")[聚焦压电], anchor: "west")
  diamond(385, 40.3)
  draw.content(P(410, Y(40.3)), text(size: 11.5pt, weight: "bold")[球形火花], anchor: "west")
  tri(385, 27.2)
  draw.content(P(410, Y(27.2)), text(size: 11.5pt, weight: "bold")[聚焦火花], anchor: "west")
})
