// ============================================================
// 图 zh-31-3：镜头成像几何（849×496 像素）
// 传感器、镜头面、焦平面与像平面之间的共轭关系。
// ============================================================
#set page(width: 849pt, height: 496pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#context canvas(length: 1pt, {
  optical-bench()
  draw.content(P(44, 80), anchor: "center", text(size: 14pt)[传感器])
  draw.content(P(300, 80), anchor: "center", text(size: 14pt)[镜头与孔径])
  draw.content(P(720, 80), anchor: "center", text(size: 14pt)[像平面])
  draw.content(P(338, 430), anchor: "center", text(size: 14pt)[镜头面])
  draw.content(P(600, 430), anchor: "center", text(size: 14pt)[焦平面])
  // 底部绿色分隔线
  draw.line(P(14, 475), P(836, 475), stroke: 5pt + rgb(0, 71, 49))
})
