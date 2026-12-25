// 原图：figures/ch16_07.png（937×946px）。visNetwork 交互式可视化截图：
// 浏览器白色画布 + 左上角极小的页面说明文字、下拉选择框、标题 “Interactive Communities”、
// 右侧 group 图例 12 色、底部导航按钮组、底部脚注 3（R 管道符说明）。图形居中偏右下。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 937
#let H = 946
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 946 / 937 * 1cm, margin: 0pt, fill: white)

// 12 个社区：中心角、主色
#let pal = ("#3b6fb5", "#7a55c0", "#3a9d5c", "#dd6a1f", "#c44a8c", "#8a55c0",
  "#d6a000", "#c94f8a", "#3a8a8a", "#b03a8a", "#2b6fb5", "#e04a3a")
#let cx = 602
#let cy = 592
// 每个社区在半径 ~120px 圆周上的角度与卫星点
#let comm = (
  (178, 44), (214, 26), (262, 30), (292, 56), (312, 98), (330, 140),
  (402, 168), (442, 150), (418, 110), (58, 58), (86, 108), (130, 136),
)
#let sat = 5

#context canvas({
  BG(P, W, H)
  // 浏览器外框与滚动条
  draw.rect(P(4, 944), P(934, 4), fill: rgb("#ffffff"), stroke: 0.8pt + rgb("#d0d0d0"), radius: 6 * u * 1cm)
  draw.rect(P(3, 944), P(16, 260), fill: rgb("#f2f2f2"), stroke: 0.5pt + rgb("#d8d8d8"))
  // 左上角洋红色小字（读图器自带的页面标题说明）
  draw.content(P(18, 8), text(font: "Arial", size: 5.6pt, fill: rgb("#b0447a"), align(left)[Interactive Communities in R#linebreak()visNetwork / igraph demo#linebreak()Select a group or node id#linebreak()and inspect the community#linebreak()structure interactively.]), anchor: "north-west", padding: 0pt)
  // 标题
  draw.content(P(642, 350), text(font: "Times New Roman", size: 8.2pt, weight: "bold", fill: rgb("#222222"))[Interactive Communities], padding: 0pt)
  // 两个下拉框
  for (yc, lab) in ((360, "Select by id"), (382, "Select by group")) {
    draw.rect(P(348, yc + 13), P(435, yc), fill: rgb("#f7f7f7"), stroke: 0.7pt + rgb("#888888"), radius: 2 * u * 1cm)
    draw.content(P(352, yc + 6), text(font: "Arial", size: 4.6pt, fill: rgb("#333333"))[#lab], anchor: "west", padding: 0pt)
    draw.line(P(427, yc + 4), P(430, yc + 8), stroke: 0.6pt + rgb("#333333"))
    draw.line(P(433, yc + 4), P(430, yc + 8), stroke: 0.6pt + rgb("#333333"))
  }
  // 右侧 group 图例
  draw.content(P(908, 400), text(font: "Arial", size: 5pt, weight: "bold", fill: rgb("#222222"))[group], padding: 0pt)
  for k in range(12) {
    draw.circle(P(908, 420 + k * 34), radius: 4.2 * u * 1cm, fill: rgb(pal.at(k)), stroke: none)
  }
  // 社区连线（淡灰）与中心枢纽
  for c in comm {
    let (deg, rr) = c
    let x = cx + rr * 1.2 * calc.cos(deg * 1deg)
    let y = cy + rr * 1.2 * calc.sin(deg * 1deg)
    draw.line(P(cx, cy), P(x, y), stroke: 0.45pt + rgb("#d8c8d8"))
  }
  // 社区与卫星节点
  for (i, c) in comm.enumerate() {
    let (deg, rr) = c
    let x = cx + rr * 1.2 * calc.cos(deg * 1deg)
    let y = cy + rr * 1.2 * calc.sin(deg * 1deg)
    // 每个社区 4–6 个细小卫星点，绕主节点偏置
    for j in range(sat) {
      let a = (i * 47 + j * 61) * 1deg
      let dx = 9 * calc.cos(a)
      let dy = 9 * calc.sin(a)
      draw.line(P(x, y), P(x + dx * 2.2, y + dy * 2.2), stroke: 0.4pt + rgb(pal.at(i)).lighten(30%))
      draw.circle(P(x + dx * 2.2, y + dy * 2.2), radius: 2.3 * u * 1cm, fill: rgb(pal.at(i)).lighten(15%), stroke: none)
    }
    draw.circle(P(x, y), radius: 4.2 * u * 1cm, fill: rgb(pal.at(i)), stroke: 0.4pt + rgb("#ffffff"))
  }
  draw.circle(P(cx, cy), radius: 4 * u * 1cm, fill: rgb("#dd6a1f"), stroke: none)
  // 底部导航按钮：左下 4 个绿圈、右下 2 个绿圈
  for (bx, by, sym) in ((375, 798, "+"), (400, 814, "−"), (400, 780, "↻"), (426, 798, "⇄")) {
    draw.circle(P(bx, by), radius: 7.5 * u * 1cm, fill: rgb("#ffffff"), stroke: 1pt + rgb("#3a9d5c"))
    draw.content(P(bx, by), text(font: "Arial", size: 5pt, fill: rgb("#3a9d5c"))[#sym], padding: 0pt)
  }
  for (bx, by, sym) in ((810, 798, "−"), (834, 798, "+")) {
    draw.circle(P(bx, by), radius: 7.5 * u * 1cm, fill: rgb("#ffffff"), stroke: 1pt + rgb("#3a9d5c"))
    draw.content(P(bx, by), text(font: "Arial", size: 5pt, fill: rgb("#3a9d5c"))[#sym], padding: 0pt)
  }
  // 底部脚注 3
  draw.line(P(8, 886), P(288, 886), stroke: 0.8pt + rgb("#333333"))
  draw.content(P(8, 896), text(font: "Times New Roman", size: 8.2pt)[3], anchor: "north-west", padding: 0pt)
  draw.content(P(16, 893), text(font: "Times New Roman", size: 8.2pt)[The native R pipe (|>) was introduced in R version 4.1.0. If you are using an older version of R,], anchor: "north-west", padding: 0pt)
  draw.content(P(16, 912), text(font: "Times New Roman", size: 8.2pt)[you can use the magrittr pipe (%>%).], anchor: "north-west", padding: 0pt)
})
