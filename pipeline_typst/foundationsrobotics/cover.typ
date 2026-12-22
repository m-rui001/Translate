#import "@preview/cetz:0.5.3": canvas, draw
// 封面
#let cover() = {
  set par(first-line-indent: 0pt, justify: false)
  set align(center)
  v(0.3cm)
  rect(width: 100%, height: 0.9cm, fill: rgb("#1f3c5a"), radius: 0pt)
  v(1.2cm)
  text(size: 31pt, weight: "bold", font: ("Noto Sans SC", "Times New Roman"), fill: rgb("#1f3c5a"))[机器人学基础]
  v(0.55em)
  text(size: 15.5pt, font: ("Noto Sans SC", "Times New Roman"), fill: rgb("#33475b"))[基于 Python 与 ROS 的多学科方法]
  v(0.9cm)
  line(length: 36%, stroke: 0.8pt + rgb("#1f3c5a"))
  v(0.9cm)
  text(size: 12.5pt, font: "Times New Roman", fill: rgb("#2b2b2b"))[Foundations of Robotics]
  v(0.25em)
  text(size: 10pt, font: "Times New Roman", fill: rgb("#555555"))[A Multidisciplinary Approach with Python and ROS]
  v(2.3cm)
  // 装饰性机器人示意（CeTZ 简图）
  canvas({
    import draw: *
    set-style(stroke: 1.1pt + rgb("#1f3c5a"))
    // 机身
    rect((-1.4, 0.2), (1.4, 1.9), radius: 0.25, stroke: 1.2pt + rgb("#1f3c5a"), fill: rgb("#e9eef4"))
    // 头部
    rect((-0.9, 2.05), (0.9, 2.85), radius: 0.18, stroke: 1.2pt + rgb("#1f3c5a"), fill: rgb("#f4f7fa"))
    // 眼睛
    circle((-0.38, 2.5), radius: 0.13, fill: rgb("#1f3c5a"), stroke: none)
    circle((0.38, 2.5), radius: 0.13, fill: rgb("#1f3c5a"), stroke: none)
    // 天线
    line((0, 2.85), (0, 3.25), stroke: 1.1pt + rgb("#1f3c5a"))
    circle((0, 3.32), radius: 0.09, fill: rgb("#c46a2a"), stroke: none)
    // 胸口模块
    rect((-0.6, 0.95), (0.6, 1.5), radius: 0.1, stroke: 1pt + rgb("#1f3c5a"), fill: rgb("#ffffff"))
    circle((-0.25, 1.22), radius: 0.09, fill: rgb("#c46a2a"), stroke: none)
    circle((0.05, 1.22), radius: 0.09, fill: rgb("#7a8f66"), stroke: none)
    circle((0.35, 1.22), radius: 0.09, fill: rgb("#1f3c5a"), stroke: none)
    // 手臂
    line((-1.4, 1.6), (-2.3, 1.0), stroke: 1.2pt + rgb("#1f3c5a"))
    line((-1.3, 1.1), (-2.15, 0.35), stroke: 1.2pt + rgb("#1f3c5a"))
    line((1.4, 1.6), (2.3, 1.0), stroke: 1.2pt + rgb("#1f3c5a"))
    line((1.3, 1.1), (2.15, 0.35), stroke: 1.2pt + rgb("#1f3c5a"))
    circle((-2.35, 0.95), radius: 0.11, fill: rgb("#1f3c5a"), stroke: none)
    circle((-2.2, 0.3), radius: 0.11, fill: rgb("#1f3c5a"), stroke: none)
    circle((2.35, 0.95), radius: 0.11, fill: rgb("#1f3c5a"), stroke: none)
    circle((2.2, 0.3), radius: 0.11, fill: rgb("#1f3c5a"), stroke: none)
    // 腿
    rect((-0.75, -0.55), (-0.2, 0.2), radius: 0.08, stroke: 1.2pt + rgb("#1f3c5a"), fill: rgb("#e9eef4"))
    rect((0.2, -0.55), (0.75, 0.2), radius: 0.08, stroke: 1.2pt + rgb("#1f3c5a"), fill: rgb("#e9eef4"))
  })
  v(1.1cm)
  text(size: 14.5pt)[Damith Herath　David St-Onge　编]
  v(0.35em)
  text(size: 10pt, fill: rgb("#555555"))[Springer Nature Singapore · 2022]
  v(1.1cm)
  text(size: 13pt)[坟头草译]
  v(0.3em)
  text(size: 9pt, fill: rgb("#666666"))[18 章 · 4 个部分 · 含 Python 与 ROS 实践]
  v(0.2cm)
  rect(width: 100%, height: 0.5cm, fill: rgb("#1f3c5a"), radius: 0pt)
}
