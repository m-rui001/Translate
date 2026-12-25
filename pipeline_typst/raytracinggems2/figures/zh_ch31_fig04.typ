// ============================================================
// 图 zh-31-4：镜头原点 O、方向 d̂ 与距离 s（849×496 像素）
// ============================================================
#set page(width: 849pt, height: 496pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#context canvas(length: 1pt, {
  optical-bench()
  draw.content(P(340, 90), anchor: "center", text(size: 14pt)[镜头与孔径])
  // 镜头中心 O
  draw.circle(P(338, 244), radius: 3.5, fill: black, stroke: none)
  draw.content(P(358, 232), anchor: "west", text(size: 14pt)[$O$])
  // 方向 d̂
  draw.line(P(338, 244), P(470, 180), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.content(P(430, 178), anchor: "center", text(size: 14pt)[$hat(d)$])
  // 距离 s
  draw.line(P(140, 360), P(338, 360), stroke: 1.4pt + black)
  draw.content(P(240, 374), anchor: "center", text(size: 14pt)[$s$])
  // 底部绿色分隔线
  draw.line(P(14, 475), P(836, 475), stroke: 5pt + rgb(0, 71, 49))
})
