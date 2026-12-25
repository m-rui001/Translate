// ============================================================
//  图：大脑小脑通路（FoN_OER_37-5_Cerebrocerebellar-Pathway，1281x~450）
//  运动/前运动皮层 -> 脑桥核 ->（小脑中脚）-> 大脑小脑 -> 齿状核 ->
//  （小脑上脚）-> 丘脑腹外侧核 -> 运动/前运动皮层；虚线示中线。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 26cm, height: 26 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 26 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // 中线虚线
  for i in range(16) {
    draw.line(P(70 + i * 70, 280), P(110 + i * 70, 280), stroke: 1.4pt + rgb("#999999"))
  }
  T(P(70, 310), [中线], size: 12pt, anchor: "start")

  // 左：皮层
  T(P(240, 180), [运动皮层 /], size: 13pt)
  T(P(240, 208), [前运动皮层], size: 13pt)
  ARR(P(380, 195), P(470, 195), stroke: 1.8pt + black, scale: 0.42)
  // 脑桥核
  T(P(580, 195), [脑桥], size: 13pt)
  T(P(580, 223), [核团], size: 13pt)
  // 小脑中脚
  T(P(800, 100), [经中], size: 13pt)
  T(P(800, 128), [小脑], size: 13pt)
  T(P(800, 156), [脚], size: 13pt)
  draw.line(P(740, 185), P(645, 195), stroke: 1.8pt + black)
  draw.line(P(740, 185), P(800, 170), stroke: 1.8pt + black)
  // 向下转折：脑桥核 -> 大脑小脑
  draw.line(P(580, 240), P(580, 300), P(640, 300), stroke: 1.8pt + black)
  ARR(P(640, 300), P(648, 300), stroke: 1.8pt + black, scale: 0.42)
  T(P(760, 290), [大脑], size: 13pt)
  T(P(760, 318), [小脑], size: 13pt)
  ARR(P(860, 300), P(925, 300), stroke: 1.8pt + black, scale: 0.42)
  T(P(1000, 290), [齿状], size: 13pt)
  T(P(1000, 318), [核团], size: 13pt)
  // 向上经小脑上脚
  draw.line(P(1000, 270), P(1000, 210), P(1050, 210), stroke: 1.8pt + black)
  T(P(1160, 100), [经上], size: 13pt)
  T(P(1160, 128), [小脑], size: 13pt)
  T(P(1160, 156), [脚], size: 13pt)
  draw.line(P(1100, 185), P(1050, 210), stroke: 1.8pt + black)
  draw.line(P(1100, 185), P(1160, 170), stroke: 1.8pt + black)
  // 输出：腹外侧核 -> 皮层
  ARR(P(1050, 210), P(1130, 210), stroke: 1.8pt + black, scale: 0.42)
  T(P(1250, 195), [腹侧], size: 13pt, anchor: "start")
  T(P(1250, 223), [外侧核], size: 13pt, anchor: "start")
  ARR(P(1250, 260), P(1281, 280), stroke: 1.8pt + black, scale: 0.42)
  T(P(1250, 310), [运动皮层 /], size: 13pt, anchor: "start")
  T(P(1250, 338), [前运动皮层], size: 13pt, anchor: "start")
})
