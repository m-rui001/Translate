// =====================================================================
// 图 3.4  A→B→C 与 A→C 两种转移结构对比（左：经 B；右：直达 C）
// 原图：fig_3_4.png（539×187 px）。两面板，圆节点 + 箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 539
#let H = 187
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(539, 187), fill: white, stroke: none)
  let node(cx, cy, t) = {
    draw.circle(P(cx, cy), radius: 34 * u, fill: white, stroke: 0.9pt + black)
    draw.content(P(cx, cy), text(size: 11pt, t), anchor: "center")
  }
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.5))
  // 左面板
  draw.rect(P(8, 12), P(262, 174), fill: none, stroke: 0.8pt + black)
  node(58, 52, [A]); node(210, 52, [C]); node(130, 128, [B])
  draw.line(P(92, 52), P(130, 52), stroke: 0.9pt + black)
  draw.line(P(130, 52), P(130, 94), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.5))
  draw.line(P(130, 94), P(130, 52), stroke: 0.9pt + black)
  draw.line(P(130, 52), P(176, 52), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.5))
  // 右面板
  draw.rect(P(276, 12), P(530, 174), fill: none, stroke: 0.8pt + black)
  node(326, 52, [A]); node(478, 52, [C]); node(400, 128, [B])
  arr(360, 52, 444, 52)
})
