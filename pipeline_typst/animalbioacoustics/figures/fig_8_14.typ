// 图 8.14 基于 Bray-Curtis 距离的层次聚类树（dendrogram，三个主要类群用不同颜色）
#set page(width: 9.5cm, height: 12.50cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 965
#let H = 1270
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#c94a3a")
#let green = rgb("#2a9a4a")
#let blue = rgb("#2a5fa8")

// 水平树：leaf x=x0，root x=x1；y 为叶序号；merge 节点 (y0,y1,x)
// 递归/迭代绘制：用列表描述每个内部节点
// 这里用简化分层树：3 个主类群，每群含若干叶
#let drawclade(x-base, y-top, y-bot, x-root, col, nleaves) = {
  // 内部节点竖线在 x-root 处
  draw.line(P(x-root, y-top), P(x-root, y-bot), stroke: 1.2pt + col)
  // 横向到根基线
  draw.line(P(x-base, (y-top + y-bot) / 2), P(x-root, (y-top + y-bot) / 2), stroke: 1.3pt + col)
  // 各叶水平线
  for i in range(nleaves) {
    let yy = y-top + i * (y-bot - y-top) / calc.max(1, nleaves - 1)
    draw.line(P(x-base, yy), P(x-root + 8, yy), stroke: 0.7pt + col)
    draw.circle(P(x-base, yy), radius: 2.6 * u, fill: col, stroke: none)
  }
  // 内部小分支（阶梯状）
  for i in range(1, nleaves - 1) {
    let yy = y-top + i * (y-bot - y-top) / calc.max(1, nleaves - 1)
    let xx = x-base + 18 + i * 9
    draw.line(P(xx, yy), P(x-root, yy), stroke: 0.7pt + col)
    draw.line(P(xx, yy), P(xx, yy - (y-bot - y-top) / calc.max(1, nleaves - 1)), stroke: 0.7pt + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴（底部距离）
  let x0 = 60
  let x1 = 900
  let y0 = 40
  let y1 = 1180
  // 三个类群
  drawclade(x0, y0, y0 + 360, 620, red, 8)
  drawclade(x0, y0 + 380, y0 + 760, 470, green, 9)
  drawclade(x0, y0 + 780, y0 + 1140, 380, blue, 7)
  // 主根连接
  draw.line(P(620, y0 + 180), P(900, y0 + 180), stroke: 1.4pt + ink)
  draw.line(P(470, y0 + 570), P(900, y0 + 570), stroke: 1.4pt + ink)
  draw.line(P(380, y0 + 960), P(900, y0 + 960), stroke: 1.4pt + ink)
  draw.line(P(900, y0 + 180), P(900, y0 + 960), stroke: 1.4pt + ink)
  // 距离轴
  draw.line(P(x0, 1230), P(x1, 1230), stroke: 0.9pt + ink)
  for i in range(0, 6) {
    let x = x0 + i / 5 * (x1 - x0)
    draw.line(P(x, 1230), P(x, 1236), stroke: 0.6pt + ink)
    draw.content(P(x, 1252), anchor: "center", text(size: 9pt, fill: ink)[#(i * 0.2)])
  }
  draw.content(P((x0 + x1) / 2, 1264), anchor: "center", text(size: 10pt, fill: ink)[Bray-Curtis 距离])
  // 右侧类群标签
  draw.content(P(920, y0 + 120), anchor: "west", text(size: 9pt, fill: red)[类群 I])
  draw.content(P(920, y0 + 570), anchor: "west", text(size: 9pt, fill: green)[类群 II])
  draw.content(P(920, y0 + 960), anchor: "west", text(size: 9pt, fill: blue)[类群 III])
})
