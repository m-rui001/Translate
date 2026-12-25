// =====================================================================
// 图 9.x —— 将预分析跳转函数应用于入口抽象状态（原图 ch9_jump_apply.png，780×420 px）
// 大圆角矩形表示函数区域（原图上下边缘裁切），内部上方为调用节点 v'，下方为节点 v；
// 虚线箭头从 v' 指向 v，旁标 [[v]]_1，表示将入口状态经跳转函数传播到 v。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let PW = 780
#let PH = 420
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 大圆角区域（原图上下略被裁切）----
  draw.rect(P(65, -12), P(405, 412), radius: 42 * u * 1cm,
    fill: white, stroke: 1.3pt)

  // ---- 上方节点 v' ----
  draw.rect(P(181, 4), P(287, 58), fill: white, stroke: 1.4pt)
  draw.content(P(234, 31), text(size: 16pt)[$v'$], anchor: "center")
  draw.circle(P(234, 68), radius: 5 * u, fill: black, stroke: none)

  // ---- 下方节点 v ----
  draw.rect(P(181, 356), P(287, 399), fill: white, stroke: 1.4pt)
  draw.content(P(234, 378), text(size: 16pt)[$v$], anchor: "center")
  draw.circle(P(234, 407), radius: 5 * u, fill: black, stroke: none)

  // ---- 虚线箭头：v' → v（左侧弯曲）----
  draw.bezier(P(228, 73), P(228, 402),
    P(95, 150), P(95, 330),
    stroke: (thickness: 1.3pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.6))

  // ---- 路径标签 [[v]]_1 ----
  draw.content(P(130, 207), text(size: 13pt)[$[[v]]_1$], anchor: "center")
})
