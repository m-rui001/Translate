// ============================================================
// 图 zh-31-5：传感器缩放 M/M' 与距离 s（849×496 像素）
// 传感器、原点、镜头面与像平面；绿色条为传感器，标注 M、M'、s。
// ============================================================
#set page(width: 849pt, height: 496pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#context canvas(length: 1pt, {
  optical-bench()
  draw.content(P(44, 80), anchor: "center", text(size: 14pt)[传感器])
  draw.content(P(400, 80), anchor: "center", text(size: 14pt)[原点])
  draw.content(P(330, 420), anchor: "center", text(size: 14pt)[镜头面])
  draw.content(P(600, 420), anchor: "center", text(size: 14pt)[焦平面])
  // M / M' 标注
  draw.content(P(120, 400), anchor: "center", text(size: 14pt)[$M$])
  draw.content(P(120, 420), anchor: "center", text(size: 16pt)[$M'$])
  draw.line(P(86, 390), P(180, 420), stroke: 1.2pt + black)
  // 距离 s
  draw.line(P(86, 456), P(694, 456), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(390, 444), anchor: "center", text(size: 14pt)[$s$])
  // 底部绿色分隔线
  draw.line(P(14, 475), P(836, 475), stroke: 5pt + rgb(0, 71, 49))
})
