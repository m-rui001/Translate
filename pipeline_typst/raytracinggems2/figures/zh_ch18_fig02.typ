// ============================================================
// 图 zh-18-2：波前光线追踪与巨型内核光线追踪管线对比（849×215 像素）
// 左：波前（逐阶段调度）；右：巨型内核；绿色圆为应用程序、灰色圆为着色器。
// ============================================================
#set page(width: 849pt, height: 215pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gfill = rgb(150, 200, 90)
#let gcol = rgb(100, 150, 60)
#let gfill2 = rgb(190, 190, 190)
#let gcol2 = rgb(110, 110, 110)
#let node(cx, cy, fill, stroke, lab) = {
  draw.circle(P(cx, cy), radius: 13, fill: fill, stroke: 1.1pt + stroke)
  draw.content(P(cx, cy), anchor: "center", text(size: 10pt, fill: white)[#lab])
}
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.1pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 215), fill: white, stroke: none)
  // 标题
  draw.content(P(200, 22), anchor: "center", text(size: 14pt, weight: "bold")[波前光线追踪])
  draw.content(P(640, 22), anchor: "center", text(size: 14pt, weight: "bold")[巨型内核光线追踪])
  // 左管线
  draw.content(P(40, 62), anchor: "center", text(size: 12pt)[生成])
  node(40, 100, gfill, gcol, [应用])
  draw.content(P(105, 62), anchor: "center", text(size: 12pt)[求交])
  node(105, 100, gfill2, gcol2, [着色])
  draw.content(P(170, 62), anchor: "center", text(size: 12pt)[获取])
  node(170, 100, gfill, gcol, [应用])
  draw.content(P(235, 62), anchor: "center", text(size: 12pt)[着色])
  node(235, 100, gfill, gcol, [应用])
  draw.content(P(300, 62), anchor: "center", text(size: 12pt)[剔除])
  node(300, 100, gfill2, gcol2, [应用])
  draw.content(P(365, 62), anchor: "center", text(size: 12pt)[重生])
  node(365, 100, gfill, gcol, [应用])
  for x in (40, 105, 170, 235, 300) {
    arr(x + 15, 100, x + 48, 100)
  }
  // 右管线
  draw.content(P(470, 62), anchor: "center", text(size: 12pt)[生成])
  node(470, 100, gfill, gcol, [应用])
  draw.content(P(540, 62), anchor: "center", text(size: 12pt)[求交])
  node(540, 100, gfill2, gcol2, [着色])
  draw.content(P(610, 62), anchor: "center", text(size: 12pt)[获取])
  node(610, 100, gfill2, gcol2, [着色])
  draw.content(P(680, 62), anchor: "center", text(size: 12pt)[着色])
  node(680, 100, gfill, gcol, [应用])
  draw.content(P(750, 62), anchor: "center", text(size: 12pt)[剔除])
  node(750, 100, gfill2, gcol2, [着色])
  draw.content(P(810, 62), anchor: "center", text(size: 12pt)[重生])
  node(810, 100, gfill2, gcol2, [着色])
  for x in (470, 540, 610, 680, 750) {
    arr(x + 15, 100, x + 48, 100)
  }
  // 图例
  node(60, 165, gfill, gcol, [])
  draw.content(P(82, 165), anchor: "west", text(size: 11pt)[应用程序])
  node(180, 165, gfill2, gcol2, [])
  draw.content(P(202, 165), anchor: "west", text(size: 11pt)[着色器])
  draw.content(P(290, 165), anchor: "west", text(size: 11pt, fill: rgb(80, 120, 180))[WebRays API])
  // 底部绿色分隔线
  draw.line(P(14, 198), P(836, 198), stroke: 5pt + rgb(0, 71, 49))
})
