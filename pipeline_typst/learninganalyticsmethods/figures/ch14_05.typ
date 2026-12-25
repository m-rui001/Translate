// 图 14.05：默认过程图（全量、高密度直接跟随图）
// 原图 307×592：浅蓝色/灰色大量曲线边与若干实心节点，整体为过程挖掘软件导出的密集过程图。
#set page(width: 8.5cm, height: 8.5cm * 592 / 307, margin: 0pt, fill: white)
#set text(font: "Arial", size: 2pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 307.0
#let H = 592.0
#let u = 8.5 / W
#let P(x, y) = (x * u, -y * u)
#let blue-edge = rgb("#a9c8de")
#let grey-edge = rgb("#b4b4b4")
#let node-blue = rgb("#1b7bb0")

// 确定性节点坐标（按原图分布：左侧、中央、右侧若干活动簇 + 上下边缘节点）
#let anchors = (
  (105, 319), (77, 177), (187, 181), (278, 158), (274, 168), (160, 222),
  (80, 290), (140, 100), (100, 470), (220, 330), (250, 250), (60, 420),
  (120, 250), (200, 80), (280, 400), (160, 500), (40, 200), (240, 480),
  (130, 380), (200, 430), (90, 140), (260, 100), (50, 520), (230, 180),
)

#let q(i, m, k) = calc.rem(i * k + 17, m) / (m - 1.0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 大量曲线边（浅蓝与灰色交替，模拟密集过程图） =====
  for i in range(340) {
    let a = anchors.at(calc.rem(i * 7 + 3, anchors.len()))
    let b = anchors.at(calc.rem(i * 11 + 5, anchors.len()))
    if a != b {
      let (x1, y1) = a
      let (x2, y2) = b
      // 加一点确定性抖动
      let j1 = (q(i, 97, 23) - 0.5) * 30
      let j2 = (q(i, 89, 41) - 0.5) * 30
      let bend = (q(i, 83, 53) - 0.5) * 120
      let col = if calc.rem(i, 4) == 0 { blue-edge } else { grey-edge }
      let lw = if calc.rem(i, 7) == 0 { 1.5pt } else { 0.5pt }
      draw.bezier(((x1 + j1) * u, -(y1 + j2) * u), ((x2 - j1) * u, -(y2 - j2) * u),
        (((x1 + x2) / 2 + bend) * u, -((y1 + y2) / 2 - bend * 0.35) * u),
        stroke: lw + col)
    }
  }
  // 外围长弧与竖直主干（原图边缘的兜底长边）
  for x in (32, 62, 250, 288) {
    for k in range(4) {
      let x2 = x + (calc.rem(k * 37, 19) - 9)
      draw.bezier((x * u, -40 * u), (x2 * u, -545 * u), (((x + x2) / 2 + (if k == 0 { -12 } else { 9 })) * u, -290 * u), stroke: 0.5pt + blue-edge)
    }
  }
  // 顶部/底部外弧
  for k in range(3) {
    draw.bezier((30 * u, -(30 + k * 6) * u), (285 * u, -(30 + k * 5) * u), (150 * u, -(8 + k * 12) * u), stroke: 0.55pt + blue-edge)
    draw.bezier((30 * u, -(550 - k * 6) * u), (285 * u, -(555 - k * 5) * u), (160 * u, -(584 - k * 8) * u), stroke: 0.55pt + blue-edge)
  }

  // ===== 小号活动标签（原图节点旁极小文字，示意性保留） =====
  let labs = ("Start", "End", "视频", "讲座", "Article", "Quiz", "Forum", "作业", "Survey", "反馈")
  for i in range(70) {
    let x = 18 + q(i, 101, 29) * 270
    let y = 22 + q(i, 103, 37) * 550
    let s = labs.at(calc.rem(i, labs.len()))
    draw.content((x * u, -y * u), anchor: "center", text(size: 1.9pt, fill: rgb("#8a8a8a"), s))
  }

  // ===== 实心节点簇（蓝色活动节点） =====
  // 右上两枚较大的蓝色活动节点
  for (cx, cy, rx, ry) in ((278, 156, 6, 11), (283, 170, 5, 8), (187, 181, 8, 12), (77, 177, 5, 5), (160, 222, 4, 6), (250, 250, 3.5, 4), (120, 250, 3, 4)) {
    draw.circle((cx * u, -cy * u), radius: rx * u, fill: node-blue, stroke: 0.4pt + rgb("#0f5f86"))
    draw.circle((cx * u, -(cy + ry * 0.5) * u), radius: rx * 0.75 * u, fill: node-blue, stroke: none)
  }
  // 起点（黄绿色小节点）与终点（粉红色小节点）
  draw.circle((105 * u, -319 * u), radius: 4 * u, fill: rgb("#f2dc6b"), stroke: 0.5pt + rgb("#c9a52a"))
  draw.circle((270 * u, -485 * u), radius: 4 * u, fill: rgb("#f3b0b8"), stroke: 0.5pt + rgb("#c06070"))
})
