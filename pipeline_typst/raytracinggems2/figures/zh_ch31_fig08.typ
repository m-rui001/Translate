// ============================================================
// 图 zh-31-8：倾斜传感器/像平面与法向、切向（849×496 像素）
// 标注 p、p'、d̂、t̂、+ẑ、垂线段与倾斜虚线平面。
// ============================================================
#set page(width: 849pt, height: 496pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#context canvas(length: 1pt, {
  optical-bench()
  // 倾斜的传感器平面与像平面（虚线）
  draw.line(P(40, 380), P(200, 110), stroke: (paint: black, thickness: 1.2pt, dash: (6pt, 5pt)))
  draw.line(P(560, 380), P(760, 130), stroke: (paint: black, thickness: 1.2pt, dash: (6pt, 5pt)))
  // 原点 p / p'
  draw.circle(P(338, 244), radius: 3.5, fill: black, stroke: none)
  draw.content(P(356, 232), anchor: "west", text(size: 14pt)[$p$])
  draw.content(P(718, 118), anchor: "west", text(size: 14pt)[$p'$])
  // 竖直 +ẑ 轴
  draw.line(P(338, 244), P(338, 120), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(350, 128), anchor: "west", text(size: 14pt)[$+hat(z)$])
  // 切向 t̂
  draw.line(P(338, 244), P(500, 244), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(470, 232), anchor: "center", text(size: 14pt)[$hat(t)$])
  // 方向 d̂
  draw.line(P(338, 244), P(556, 170), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(510, 180), anchor: "center", text(size: 14pt)[$hat(d)$])
  // 垂直符号
  draw.line(P(330, 232), P(330, 238), stroke: 1pt + black)
  // 底部绿色分隔线
  draw.line(P(14, 475), P(836, 475), stroke: 5pt + rgb(0, 71, 49))
})
