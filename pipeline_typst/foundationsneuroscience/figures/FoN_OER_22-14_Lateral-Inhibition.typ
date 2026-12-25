// ============================================================
//  图：侧抑制（FoN_OER_22-14_Lateral-Inhibition，1281x643）
//  左：局部光照刺激（黑环）下三列感光细胞 A/B/C 与双极细胞；
//  中：直接效应（Cell C 兴奋）与间接效应（经水平细胞使 Cell B 抑制）；
//  右侧说明文字。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 643 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 环形感受野：黑环 + 灰心
#let ring-rf(cx, cy) = {
  draw.circle(P(cx, cy), radius: (108 * u, 55 * u), fill: black, stroke: 1.6pt + black)
  draw.circle(P(cx, cy), radius: (60 * u, 30 * u), fill: rgb("#c8c8c8"), stroke: 1.6pt + black)
}
// 一列三细胞 + 连接（标签 A/B/C）
#let col3(x, label) = {
  photorec(u, x, 190, 340, col: rgb("#3f7fc0"))
  // 水平细胞（深灰横线）
  draw.line(P(x - 26, 370), P(x + 26, 370), stroke: 2.4pt + rgb("#3a3a3a"))
  draw.circle(P(x, 355), radius: 0.10, fill: rgb("#555555"), stroke: 1pt + black)
  bipolar(u, x, 380, 480, col: rgb("#3fa55a"))
  // 水平细胞向两侧双极细胞的抑制连接
  ARR(P(x, 360), P(x - 38, 390), stroke: 1.1pt + rgb("#3a3a3a"), scale: 0.35)
  ARR(P(x, 360), P(x + 38, 390), stroke: 1.1pt + rgb("#3a3a3a"), scale: 0.35)
  T(P(x, 525), label, size: 10pt)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 643), fill: white, stroke: none)

  // 上方两个感受野 + 箭头
  ring-rf(130, 85)
  ARR(P(255, 85), P(315, 85), stroke: 3.4pt + black, scale: 0.5)
  ring-rf(500, 85)

  // 下方三列（左组 A/B/C）
  for i in range(3) { col3(70 + i * 75, ("A", "B", "C").at(i)) }
  // 右组 A/B/C（光照覆盖 A、B 周边）
  for i in range(3) { col3(380 + i * 75, ("A", "B", "C").at(i)) }
  // 右侧列的光照高亮（叠加在 B 上方的斜向阴影示意）
  draw.line(..(P(430, 120), P(560, 70), P(560, 130), P(430, 180)), close: true, fill: rgb("#000000").transparentize(70%), stroke: none)

  // ---------- 中：曲线 ----------
  T(P(840, 35), [直接效应], size: 10.5pt, weight: "bold")
  T(P(840, 62), [细胞 C], size: 9pt, weight: "bold")
  mini-graph(u, 800, 85, w: 130, h: 100, kind: "step-up")

  T(P(840, 235), [间接效应], size: 10.5pt, weight: "bold")
  T(P(670, 270), [细胞 B], size: 9pt, weight: "bold")
  mini-graph(u, 610, 300, w: 130, h: 100, kind: "flat-low")
  T(P(960, 270), [细胞 B], size: 9pt, weight: "bold")
  mini-graph(u, 900, 300, w: 130, h: 100, kind: "step-down")

  // 红色虚线箭头与说明
  draw.line(P(860, 340), P(780, 340), stroke: (paint: DRED, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.line(..(P(795, 332), P(778, 340), P(795, 348)), close: true, fill: DRED, stroke: none)
  ARR(P(1040, 370), P(1040, 330), stroke: 2pt + DRED, scale: 0.45)
  T(P(1080, 300), [造成的差异], size: 8.5pt, anchor: "start")
  T(P(1080, 325), [由水平细胞], size: 8.5pt, anchor: "start")
  T(P(1080, 350), [作用。无变化], size: 8.5pt, anchor: "start")
  T(P(1080, 375), [在光照下。], size: 8.5pt, anchor: "start")
  T(P(1080, 400), [侧抑制], size: 8.5pt, anchor: "start")
})
