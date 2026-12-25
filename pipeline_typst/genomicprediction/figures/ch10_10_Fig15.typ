// 图 10.15：损失得分被用作调整权重的反馈信号
#import "../fig_common.typ": *
#let W = 1362
#let H = 524
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧输入
  draw.content(P(40, 250), text(size: 16pt, "输入"), anchor: "center", padding: 0pt)
  arrow(P, 110, 250, 250, 250, w: 1.6pt, size: 7pt)
  // 网络方框
  rect(P, 255, 180, 430, 320, fill: rgb("#e8eef7"), stroke: rgb("#3a6ab0"), w: 1.6pt)
  draw.content(P(342, 250), text(size: 15pt, fill: rgb("#1f3f7a"), "前向"), anchor: "center", padding: 0pt)
  // 输出
  arrow(P, 430, 250, 560, 250, w: 1.6pt, size: 7pt)
  draw.content(P(600, 250), text(size: 16pt, "输出"), anchor: "center", padding: 0pt)
  // 损失框
  rect(P, 820, 60, 1010, 190, fill: rgb("#fde8d8"), stroke: rgb("#d06a20"), w: 1.6pt)
  draw.content(P(915, 125), text(size: 14pt, fill: rgb("#8a3a10"), "损失得分"), anchor: "center", padding: 0pt)
  arrow(P, 660, 250, 820, 150, w: 1.6pt, size: 7pt)
  // 目标
  draw.content(P(1220, 120), text(size: 16pt, "目标"), anchor: "center", padding: 0pt)
  arrow(P, 1140, 140, 1020, 140, w: 1.6pt, size: 7pt)
  // 反向传播反馈
  rect(P, 760, 350, 1040, 470, fill: rgb("#e6f4e6"), stroke: rgb("#3a8a3a"), w: 1.6pt)
  draw.content(P(900, 410), text(size: 15pt, fill: rgb("#1f5a1f"), "反向传播"), anchor: "center", padding: 0pt)
  arrow(P, 915, 195, 915, 345, w: 1.6pt, size: 7pt)
  draw.line(P(760, 410), P(120, 410), P(120, 265), stroke: (paint: rgb("#3a8a3a"), thickness: 1.6pt))
  poly(P, ((112, 278), (120, 262), (128, 278)), fill: rgb("#3a8a3a"), stroke: none, close: true)
  draw.content(P(430, 430), text(size: 14pt, fill: rgb("#1f5a1f"), "更新权重"), anchor: "center", padding: 0pt)
})
