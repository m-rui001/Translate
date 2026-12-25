// ============================================================
// 图 zh-31-10：镜头面 A/B/C 点与法向 n̂、距离 s（849×496 像素）
// ============================================================
#set page(width: 849pt, height: 496pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#context canvas(length: 1pt, {
  optical-bench()
  // 镜面上的 A、B、C 与法向
  draw.circle(P(326, 210), radius: 3, fill: black, stroke: none)
  draw.circle(P(338, 244), radius: 3, fill: black, stroke: none)
  draw.circle(P(350, 278), radius: 3, fill: black, stroke: none)
  draw.content(P(300, 200), anchor: "east", text(size: 14pt)[$A$])
  draw.content(P(322, 252), anchor: "east", text(size: 14pt)[$B$])
  draw.content(P(300, 292), anchor: "east", text(size: 14pt)[$C$])
  draw.line(P(338, 244), P(470, 170), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(430, 180), anchor: "center", text(size: 14pt)[$hat(n)$])
  // 方向 +ẑ 与 t̂
  draw.line(P(338, 244), P(338, 130), stroke: 1.2pt + black)
  draw.content(P(350, 136), anchor: "west", text(size: 14pt)[$+hat(z)$])
  draw.line(P(338, 244), P(520, 244), stroke: 1.2pt + black)
  draw.content(P(480, 232), anchor: "center", text(size: 14pt)[$hat(t)$])
  // 距离 s
  draw.line(P(140, 360), P(338, 360), stroke: 1.4pt + black)
  draw.content(P(240, 374), anchor: "center", text(size: 14pt)[$s$])
  // 底部绿色分隔线
  draw.line(P(14, 475), P(836, 475), stroke: 5pt + rgb(0, 71, 49))
})
