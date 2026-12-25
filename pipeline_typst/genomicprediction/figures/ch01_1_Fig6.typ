// 图 1.6：教海豹鼓掌的监督学习过程（照片示意近似）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1018
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let man(x0, y0, arm-up: true) = {
    // 灰墙背景
    rect(P, x0, y0, x0 + 350, y0 + 480, fill: rgb("#cfcfc7"), stroke: none)
    rect(P, x0, y0 + 400, x0 + 350, y0 + 480, fill: rgb("#bfbfb8"), stroke: none)
    // 裤子
    rect(P, x0 + 95, y0 + 240, x0 + 165, y0 + 455, fill: rgb("#7a7048"), stroke: none)
    rect(P, x0 + 165, y0 + 240, x0 + 235, y0 + 455, fill: rgb("#6f6642"), stroke: none)
    // 鞋
    rect(P, x0 + 80, y0 + 450, x0 + 170, y0 + 475, fill: rgb("#d8d4c8"), stroke: rgb("#888"), w: 1pt)
    rect(P, x0 + 170, y0 + 450, x0 + 250, y0 + 475, fill: rgb("#d8d4c8"), stroke: rgb("#888"), w: 1pt)
    // 上衣
    rect(P, x0 + 90, y0 + 95, x0 + 240, y0 + 255, fill: rgb("#3f9a8a"), stroke: none)
    // 头
    draw.circle(P(x0 + 175, y0 + 62), radius: (38 * u, 44 * u), fill: rgb("#c99a72"), stroke: none)
    // 帽子
    draw.circle(P(x0 + 170, y0 + 28), radius: (46 * u, 18 * u), fill: rgb("#d8d2c0"), stroke: rgb("#999"), w: 0.7pt)
    rect(P, x0 + 150, y0 + 30, x0 + 235, y0 + 42, fill: rgb("#d8d2c0"), stroke: rgb("#999"), w: 0.7pt)
    // 手臂
    if arm-up {
      poly(P, ((x0 + 230, y0 + 120), (x0 + 300, y0 + 45), (x0 + 285, y0 + 5), (x0 + 340, y0 + 10), (x0 + 330, y0 + 80), (x0 + 250, y0 + 150)), fill: rgb("#3f9a8a"), stroke: rgb("#2a7568"), w: 0.7pt, close: true)
    } else {
      rect(P, x0 + 225, y0 + 120, x0 + 265, y0 + 270, fill: rgb("#3f9a8a"), stroke: none)
    }
  }
  man(0, 0, arm-up: true)
  man(45, 505, arm-up: false)
  // 右侧海豹照片
  rect(P, 1000, 282, 1365, 705, fill: rgb("#4a9e9a"), stroke: none)
  rect(P, 1000, 282, 1365, 300, fill: rgb("#3a7a9a"), stroke: none)
  // 水面波纹
  for i in range(5) {
    draw.line(P(1005, 330 + i * 48), P(1360, 330 + i * 48), stroke: (paint: rgb("#7fc4c0"), thickness: 2pt))
  }
  // 海豹身体
  draw.circle(P(1170, 540), radius: (78 * u, 175 * u), fill: rgb("#5a4436"), stroke: none)
  draw.circle(P(1150, 355), radius: (56 * u, 52 * u), fill: rgb("#6a5140"), stroke: none)
  // 前鳍
  poly(P, ((1095, 400), (1045, 350), (1070, 430), (1120, 460)), fill: rgb("#4a3628"), stroke: none, close: true)
  poly(P, ((1200, 400), (1255, 350), (1230, 435), (1190, 465)), fill: rgb("#4a3628"), stroke: none, close: true)
  // 池边栏杆
  draw.line(P(1000, 588), P(1365, 588), stroke: (paint: rgb("#d8d8d0"), thickness: 8pt))
  // 粗黑箭头
  arrow(P, 1075, 355, 400, 82, w: 3.2pt, size: 8pt)
  arrow(P, 1075, 355, 385, 720, w: 3.2pt, size: 8pt)
})
