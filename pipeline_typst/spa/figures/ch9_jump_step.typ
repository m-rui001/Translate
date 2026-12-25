// =====================================================================
// 图 9.x —— 由前驱跳转函数复合得到节点跳转函数的步骤（原图 ch9_jump_step.png，945×456 px）
// 圆角区域内：入口节点 entry 及其点；中间一行是前驱节点（w 与 ...）；
// 下方为节点 v（带标签 t_v）。虚线表示从 entry 到 w 的跳转函数，粗虚线表示
// 从 v 回到 entry 的整体复合路径，实线箭头表示前驱 w 到 v 的传递。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let PW = 945
#let PH = 456
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 5 * u, fill: black, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 大圆角区域（原图上缘/下缘略裁切）----
  draw.rect(P(242, 8), P(592, 455), radius: 46 * u * 1cm,
    fill: white, stroke: 1.3pt)

  // ---- 顶部 entry 节点 ----
  draw.rect(P(360, 15), P(475, 68), fill: white, stroke: 1.4pt)
  draw.content(P(417, 41), text(size: 15pt, style: "italic")[entry], anchor: "center")
  dot(412, 78)

  // ---- 中间一行：w、... 两个前驱 ----
  draw.rect(P(280, 235), P(370, 288), fill: white, stroke: 1.4pt)
  draw.content(P(325, 261), text(size: 15pt)[$w$], anchor: "center")
  dot(335, 297)

  draw.content(P(408, 261), text(size: 15pt)[$...$], anchor: "center")
  draw.rect(P(447, 235), P(558, 288), fill: white, stroke: 1.4pt)
  draw.content(P(502, 261), text(size: 15pt)[$...$], anchor: "center")
  dot(505, 297)

  // ---- 底部 v 节点与 t_v ----
  draw.rect(P(360, 364), P(432, 425), fill: white, stroke: 1.4pt)
  draw.content(P(396, 394), text(size: 15pt)[$v$], anchor: "center")
  draw.content(P(455, 394), text(size: 14pt)[$t_v$], anchor: "center")
  dot(412, 433)

  // ---- 细虚线箭头：entry → w ----
  draw.bezier(P(407, 80), P(339, 291),
    P(350, 140), P(330, 210),
    stroke: (thickness: 1.1pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.4))
  draw.content(P(400, 165), text(size: 12pt)[$[[w]]_1$], anchor: "center")

  // ---- 实线箭头：w 与右侧前驱 → v ----
  draw.line(P(338, 301), P(410, 361), stroke: 1.3pt,
    mark: (end: "stealth", fill: black, scale: 1.6))
  draw.line(P(502, 301), P(415, 361), stroke: 1.3pt,
    mark: (end: "stealth", fill: black, scale: 1.6))

  // ---- 粗虚线：从 entry 点绕左侧下行指向 v 底部点 ----
  draw.bezier(P(407, 84), P(408, 430),
    P(250, 150), P(250, 400),
    stroke: (thickness: 2.4pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.8))
  draw.content(P(285, 420), text(size: 12pt)[$[[v]]_1$], anchor: "center")
})
