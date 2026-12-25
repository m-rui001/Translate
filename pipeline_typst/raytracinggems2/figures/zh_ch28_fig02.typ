// ============================================================
// 图 zh-28-2：修正反射/折射起点（849×397 像素）
// 镜面反射点处的法向 n、入射/反射方向与偏移起点（Ray.TMin = t）。
// ============================================================
#set page(width: 849pt, height: 397pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gd = rgb(120, 190, 40)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 397), fill: white, stroke: none)
  // 表面（水平线）
  draw.line(P(60, 300), P(790, 300), stroke: 1.4pt + black)
  // 表面法向 n
  draw.line(P(420, 300), P(420, 120), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(432, 128), anchor: "west", text(size: 14pt)[$n$])
  // 入射光线（从左上到点）
  draw.line(P(150, 90), P(420, 300), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(170, 110), anchor: "west", text(size: 14pt)[$d$])
  // 反射光线（向右下）
  draw.line(P(420, 300), P(680, 160), stroke: 1.4pt + gd, mark: (end: "stealth", scale: 0.6, fill: gd))
  draw.content(P(590, 190), anchor: "west", text(size: 14pt, fill: gd)[$r$])
  // 表面点与偏移起点
  draw.circle(P(420, 300), radius: 4, fill: black, stroke: none)
  draw.circle(P(436, 292), radius: 4, fill: white, stroke: 1.2pt + gd)
  draw.content(P(450, 330), anchor: "west", text(size: 14pt)[修正起点 (Ray.TMin = t)])
  // 底部绿色分隔线
  draw.line(P(14, 376), P(836, 376), stroke: 5pt + rgb(0, 71, 49))
})
