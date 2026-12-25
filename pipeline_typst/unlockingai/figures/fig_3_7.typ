// =====================================================================
// 图 3.7  DAgger 式数据聚合循环：示范→训练→采样→人工标注→再训练
// 原图：fig_3_7.png（642×216 px）。粗黑边圆角框与圆柱数据库。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.5
#let u = W / 642
#let H = 216
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(642, 216), fill: white, stroke: none)
  let rbox(x1, y1, x2, y2, r: 8pt, sw: 1.6pt) = draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: sw + black, radius: r)
  let arr(x1, y1, x2, y2, sw: 1.4pt) = draw.line(
    P(x1, y1), P(x2, y2), stroke: sw + black, mark: (end: ">", fill: black, scale: 0.55),
  )
  // 数据库圆柱：Initial Demonstrations
  let cx = 68; let rx = 50; let y0 = 50; let y1 = 132
  draw.circle(P(cx, y0), radius: 13 * u, fill: white, stroke: 1.5pt + black)
  draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: 1.5pt + black)
  draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: 1.5pt + black)
  draw.circle(P(cx, y1), radius: 13 * u, fill: white, stroke: 1.5pt + black)
  draw.line(P(cx - rx, y0 + 12), P(cx + rx, y0 + 12), stroke: 1.5pt + black)
  draw.content(P(cx, 92), text(size: 9.5pt)[Initial], anchor: "center")
  draw.content(P(cx, 110), text(size: 9.5pt)[Demonstrations], anchor: "center")
  // Train Policy
  rbox(180, 56, 300, 128)
  draw.content(P(240, 80), text(size: 10pt)[训练], anchor: "center")
  draw.content(P(240, 102), text(size: 10pt)[Policy], anchor: "center")
  // Collect Policy Rollouts
  rbox(398, 56, 544, 128)
  draw.content(P(471, 76), text(size: 10pt)[Collect Policy], anchor: "center")
  draw.content(P(471, 98), text(size: 10pt)[Rollouts], anchor: "center")
  // π_θR
  rbox(572, 62, 630, 122)
  draw.content(P(601, 92), text(size: 11pt)[$pi_(theta_R)$], anchor: "center")
  // Supervisor provides Labels
  rbox(290, 148, 430, 208)
  draw.content(P(360, 168), text(size: 10pt)[Supervisor], anchor: "center")
  draw.content(P(360, 188), text(size: 10pt)[provides Labels], anchor: "center")
  // 箭头
  arr(120, 92, 176, 92)
  arr(302, 92, 394, 92)
  arr(546, 92, 570, 92)
  // Train→Collect 顶部折线
  draw.line(P(240, 54), P(240, 16), P(471, 16), stroke: 1.5pt + black)
  arr(471, 16, 471, 54)
  // Collect→Supervisor
  draw.line(P(510, 130), P(510, 178), P(432, 178), stroke: 1.5pt + black, mark: (end: ">", fill: black, scale: 0.55))
  // Supervisor→Train
  draw.line(P(350, 148), P(350, 140), P(240, 140), P(240, 130), stroke: 1.5pt + black, mark: (end: ">", fill: black, scale: 0.55))
})
