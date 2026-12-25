// ============================================================
// 图 zh-31-2：传感器、镜头与像平面的光路（849×496 像素）
// 标注 传感器、镜头与孔径、原点 p、f/n、P、P'、像平面、镜头面、焦平面。
// ============================================================
#set page(width: 849pt, height: 496pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#context canvas(length: 1pt, {
  optical-bench()
  draw.content(P(44, 80), anchor: "center", text(size: 14pt)[传感器])
  draw.content(P(300, 80), anchor: "center", text(size: 14pt)[镜头与孔径])
  draw.content(P(418, 80), anchor: "center", text(size: 14pt)[原点])
  draw.content(P(466, 80), anchor: "center", text(size: 14pt)[$f \/ n$])
  draw.content(P(530, 180), anchor: "center", text(size: 14pt)[$P$])
  draw.content(P(640, 180), anchor: "center", text(size: 14pt)[$P'$])
  draw.content(P(720, 80), anchor: "center", text(size: 14pt)[像平面])
  draw.content(P(338, 430), anchor: "center", text(size: 14pt)[镜头面])
  draw.content(P(600, 430), anchor: "center", text(size: 14pt)[焦平面])
  // 原点 p
  draw.content(P(410, 260), anchor: "east", text(size: 14pt)[$p$])
  draw.circle(P(420, 244), radius: 3, fill: black, stroke: none)
  // 绿色比例尺
  draw.line(P(140, 440), P(230, 440), stroke: 3pt + rgb(60, 150, 60))
  // 底部绿色分隔线
  draw.line(P(14, 475), P(836, 475), stroke: 5pt + rgb(0, 71, 49))
})
