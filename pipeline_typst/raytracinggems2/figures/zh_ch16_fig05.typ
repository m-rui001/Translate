// ============================================================
// 图 zh-16-5：顶层加速结构与 BLAS 实例（885×583 像素）
// 顶层框内含实例 0/1/2；BLAS 0/1 的动物与球体渲染用彩色矢量色块示意近似。
// ============================================================
#set page(width: 885pt, height: 583pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(885, 583), fill: white, stroke: none)
  // 顶层结构框
  draw.rect(P(18, 14), P(866, 310), fill: white, stroke: 1.6pt + rgb(120, 180, 220), radius: 4pt)
  draw.content(P(36, 30), anchor: "west", text(size: 16pt, weight: "bold")[顶层加速结构])
  // 三个实例框
  draw.rect(P(40, 72), P(200, 132), fill: white, stroke: 1.2pt + black)
  draw.content(P(120, 102), anchor: "center", text(size: 13pt)[实例 0])
  draw.rect(P(40, 152), P(200, 240), fill: rgb(230, 240, 235), stroke: 1.2pt + black)
  draw.content(P(120, 196), anchor: "center", text(size: 13pt)[实例 1\ (变换, 数据)])
  // BLAS 0 卡片
  draw.rect(P(250, 72), P(520, 270), fill: white, stroke: 1.2pt + black)
  draw.content(P(385, 92), anchor: "center", text(size: 13pt)[BLAS 0])
  // 彩色牛形示意
  for (cx, cy, r, c) in (
    (330, 170, 26, rgb(200, 120, 60)), (355, 150, 24, rgb(170, 90, 50)),
    (385, 145, 22, rgb(230, 170, 60)), (410, 160, 24, rgb(150, 100, 170)),
    (430, 185, 22, rgb(90, 150, 190)), (405, 205, 26, rgb(210, 110, 100)),
    (375, 215, 24, rgb(110, 160, 100)), (345, 205, 22, rgb(190, 150, 90)),
    (350, 135, 16, rgb(80, 130, 180)), (420, 140, 16, rgb(210, 190, 80)),
  ) { draw.circle(P(cx, cy), radius: r, fill: c, stroke: none) }
  draw.line(..(P(310, 175), P(300, 150), P(318, 160)), close: true, fill: rgb(200, 120, 60), stroke: none)
  draw.content(P(385, 250), anchor: "center", text(size: 12pt)[$G_("ID") = 0$])
  // BLAS 1 卡片
  draw.rect(P(600, 72), P(850, 270), fill: white, stroke: 1.2pt + black)
  draw.content(P(725, 92), anchor: "center", text(size: 13pt)[BLAS 1])
  // 彩色球体
  for (cx, cy, r, c) in (
    (680, 190, 30, rgb(200, 80, 90)), (730, 160, 28, rgb(230, 170, 60)),
    (775, 190, 30, rgb(90, 150, 190)), (750, 215, 26, rgb(110, 160, 100)),
    (705, 220, 24, rgb(160, 100, 170)),
  ) { draw.circle(P(cx, cy), radius: r, fill: c, stroke: none) }
  draw.content(P(725, 250), anchor: "center", text(size: 12pt)[$G_("ID") = 1$])
  // 连接线
  draw.line(P(200, 102), P(250, 102), stroke: 1.4pt + black)
  draw.line(P(200, 196), P(250, 196), stroke: 1.4pt + black)
  // 实例 2（下层）
  draw.rect(P(40, 260), P(200, 300), fill: rgb(250, 240, 200), stroke: 1.2pt + black)
  draw.content(P(120, 280), anchor: "center", text(size: 13pt)[实例 2])
  // 底部绿色分隔线
  draw.line(P(16, 560), P(868, 560), stroke: 5pt + rgb(0, 71, 49))
})
