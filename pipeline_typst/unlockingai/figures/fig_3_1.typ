// =====================================================================
// 图 3.1  通向真实世界强化学习（Real-World RL）的几条路径
// 原图：fig_3_1.png（1118×370 px）。左侧四个方法框指向右上“Real-World RL”，
// 下方“digital twin”经虚线箭头指向右上；绿色文字为各路径的补充说明。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 1118
#let H = 370
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let green = rgb("#2e8b57")

#canvas({
  draw.rect(P(0, 0), P(1118, 370), fill: white, stroke: none)
  let box(x1, y1, x2, y2, t, size: 10pt) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 0.9pt + black, radius: 8pt)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: size, t), anchor: "center")
  }
  let arr(x1, y1, x2, y2, dash: none) = draw.line(
    P(x1, y1), P(x2, y2),
    stroke: (paint: black, thickness: 0.9pt, dash: dash),
    mark: (end: ">", fill: black, scale: 0.45),
  )
  // 左侧四个方法
  box(20, 24, 262, 92, [安全强化学习])
  box(20, 118, 232, 186, [离线强化学习])
  box(20, 212, 262, 280, [基于模型的强化学习])
  box(20, 306, 262, 356, [无模型强化学习])
  // 右侧两个目标
  box(486, 44, 772, 118, [真实世界强化学习], size: 12pt)
  box(486, 244, 772, 314, [环境数字孪生])
  // 箭头
  arr(262, 64, 482, 74)
  arr(232, 152, 482, 160, dash: "dashed")
  arr(262, 240, 482, 100)
  arr(262, 330, 482, 286, dash: "dashed")
  // 绿色说明
  draw.content(P(372, 38), text(size: 8.5pt, fill: green)[仿真到现实差距], anchor: "center")
  draw.content(P(360, 120), text(size: 8.5pt, fill: green)[安全探索], anchor: "center")
  draw.content(P(372, 214), text(size: 8.5pt, fill: green)[模型偏差], anchor: "center")
  draw.content(P(372, 300), text(size: 8.5pt, fill: green)[数据效率], anchor: "center")
  // 右侧竖排标签
  draw.content(P(880, 60), text(size: 8.5pt, fill: green)[High cost of], anchor: "west")
  draw.content(P(880, 78), text(size: 8.5pt, fill: green)[real-world trials], anchor: "west")
  draw.content(P(880, 270), text(size: 8.5pt, fill: green)[廉价仿真], anchor: "west")
})
