// =====================================================================
// 图 2.6  展开后的 RNN 信息流（4 个时间步 x1–x4）
// 原图：fig_2_6.png（1032×236 px）。按像素坐标重绘：
// 每个单元为虚线圆角框，内有 tanh 方块；上方输出 y_t，左右传递 h_t。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1032
#let H = 236
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(1032, 236), fill: white, stroke: none)
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.5))
  // 4 个时间步的单元中心 x
  let xs = (130, 345, 560, 780)
  for (i, cx) in xs.enumerate() {
    let dy = 0
    // 单元虚线框
    draw.rect(P(cx - 80, 66), P(cx + 80, 190), fill: none, stroke: (paint: luma(120), thickness: 0.6pt, dash: "dashed"), radius: 8pt)
    // tanh 方块
    draw.rect(P(cx - 32, 104), P(cx + 32, 148), fill: rgb("#e9efd9"), stroke: 0.7pt + luma(60))
    draw.content(P(cx, 126), text(size: 10pt, style: "italic")[tanh], anchor: "center")
    // 顶部输出 y
    draw.line(P(cx, 72), P(cx + 46, 72), stroke: 0.9pt + black)
    draw.content(P(cx + 22, 30), text(size: 10pt)[$y_(t + #i)$], anchor: "center")
    // 底部输入 x
    draw.line(P(cx - 30, 206), P(cx - 30, 180), P(cx, 180), P(cx, 152), stroke: 0.9pt + black)
    draw.content(P(cx - 30, 220), text(size: 10pt)[$x_#(i + 1)$], anchor: "center")
    // 左侧 h 输入：进入 tanh 左侧
    draw.line(P(cx - 78, 96), P(cx - 48, 96), P(cx - 48, 150), P(cx - 32, 150), stroke: 0.9pt + black)
    // tanh 右侧输出到 h 总线
    draw.line(P(cx + 32, 130), P(cx + 56, 130), P(cx + 56, 96), P(cx + 78, 96), stroke: 0.9pt + black)
    // 底部输入标号
  }
  // 相邻单元之间 h 传递（虚线/细箭头）
  for i in range(3) {
    let x1 = xs.at(i) + 78
    let x2 = xs.at(i + 1) - 80
    arr(x1, 96, x2, 96)
  }
  // 左侧初始隐藏状态 h_{t-1}
  draw.line(P(8, 96), P(xs.at(0) - 78, 96), stroke: 0.9pt + black)
  draw.content(P(38, 78), text(size: 10pt)[$h_(t-1)$], anchor: "center")
  draw.content(P(50, 128), text(size: 8pt)[状态], anchor: "center")
  // 右侧最终 h
  draw.line(P(xs.at(3) + 78, 96), P(1030, 96), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.5))
  draw.content(P(1002, 78), text(size: 10pt)[$h_(t+3)$], anchor: "center")
})
