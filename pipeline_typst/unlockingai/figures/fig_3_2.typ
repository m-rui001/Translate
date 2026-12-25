// =====================================================================
// 图 3.2  强化学习交互循环：智能体—环境—数据—模型
// 原图：fig_3_2.png（724×363 px）。圆形节点 + 双向/单向箭头 + 虚线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 724
#let H = 363
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(724, 363), fill: white, stroke: none)
  let node(cx, cy, r, t, fill: rgb("#eef4fa"), fs: 10pt) = {
    draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: 0.9pt + rgb("#2d5f8a"))
    draw.content(P(cx, cy), text(size: fs, fill: rgb("#163b5c"), t), anchor: "center")
  }
  // 四个节点
  node(360, 78, 40, [环境])
  node(360, 286, 40, [智能体])
  node(120, 182, 38, [数据])
  node(600, 182, 40, [模型])

  // 数据—环境与数据—智能体
  draw.line(P(150, 160), P(326, 100), stroke: 0.9pt + black, mark: (both: ">", fill: black, scale: 0.45))
  draw.line(P(146, 204), P(326, 268), stroke: 0.9pt + black, mark: (both: ">", fill: black, scale: 0.45))
  // 环境—模型与模型—智能体
  draw.line(P(396, 100), P(566, 148), stroke: 0.9pt + black, mark: (both: ">", fill: black, scale: 0.45))
  draw.line(P(566, 216), P(396, 264), stroke: 0.9pt + black, mark: (both: ">", fill: black, scale: 0.45))

  // 中线虚线箭头：数据 → 模型
  draw.line(P(158, 182), P(560, 182), stroke: (paint: luma(80), thickness: 0.8pt, dash: "dashed"), mark: (end: ">", fill: luma(80), scale: 0.45))

  // 环境 ↔ 智能体的纵向箭头分成两段，避开中央 RL 圆
  draw.line(P(360, 118), P(360, 146), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.45))
  draw.line(P(360, 218), P(360, 246), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.45))
  draw.content(P(378, 132), text(size: 8pt)[动作 $a_t$], anchor: "west")
  draw.content(P(212, 282), text(size: 8pt)[状态 $s_(t+1)$、奖励 $r_t$], anchor: "center")

  // 中心虚线圆（白底盖住横向虚线）
  draw.circle(P(360, 182), radius: 34 * u, fill: white, stroke: (paint: luma(120), thickness: 0.7pt, dash: "dashed"))
  draw.content(P(360, 171), text(size: 7.5pt, fill: luma(60))[学习/规划], anchor: "center")
  draw.content(P(360, 194), text(size: 8pt, fill: luma(70))[RL], anchor: "center")
})
