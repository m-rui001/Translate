// =====================================================================
// 图 14.21 —— 非 LTR 的 LINE 反转录转座子（CeTZ 手工重绘）
// 原图：fig_14.21.png（1179×397 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1179
#let H = 397
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A8AE8")
#let lcyan = rgb("#7AD8F8")
#let cyan = rgb("#2AB8F0")
#let peach = rgb("#F0B870")
#let lpeach = rgb("#F8D0A0")
// 左端竖条
#let endbars(x0) = {
  for i in range(7) {
    draw.rect(P(x0 + i * 20, 150), P(x0 + i * 20 + 12, 195), fill: lcyan, stroke: 1pt)
  }
}
#let arrowbox(x0, x1) = {
  draw.rect(P(x0, 150), P(x1, 195), fill: lcyan, stroke: 1.4pt)
  draw.line(P(x1, 150), P(x0 + 22, 172), P(x1, 195), stroke: 2.4pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(590, 42), text(size: 9.77pt, weight: "bold", fill: ink)[非LTR LINE反转录转座子], anchor: "center")
  // 蓝色 Direct repeat 文字
  draw.content(P(160, 115), text(size: 7.33pt, weight: "bold", fill: blue)[直接重复], anchor: "center")
  draw.content(P(170, 158), text(size: 7.33pt, weight: "bold", fill: blue)[插入位点DNA], anchor: "center")
  draw.content(P(910, 115), text(size: 7.33pt, weight: "bold", fill: blue)[直接重复], anchor: "center")
  draw.content(P(920, 158), text(size: 7.33pt, weight: "bold", fill: blue)[插入位点DNA], anchor: "center")
  // 两端竖条与三角
  endbars(16)
  arrowbox(185, 232)
  draw.line(P(185, 195), P(208, 135), P(232, 195), stroke: 2.4pt)
  // 中央四段
  draw.rect(P(232, 150), P(330, 195), fill: peach, stroke: 1.4pt)
  draw.content(P(280, 172), text(size: 6.35pt, weight: "bold", style: "italic", fill: blue)[5’ UTR], anchor: "center")
  draw.rect(P(330, 150), P(450, 195), fill: lpeach, stroke: 1.4pt)
  draw.content(P(390, 172), text(size: 6.35pt, weight: "bold", style: "italic", fill: blue)[ORF1], anchor: "center")
  draw.rect(P(450, 150), P(750, 195), fill: peach, stroke: 1.4pt)
  draw.content(P(600, 172), text(size: 6.35pt, weight: "bold", style: "italic", fill: blue)[ORF 2 (RT-Int)], anchor: "center")
  draw.rect(P(750, 150), P(850, 195), fill: peach, stroke: 1.4pt)
  draw.content(P(800, 172), text(size: 6.35pt, weight: "bold", style: "italic", fill: blue)[3’ UTR], anchor: "center")
  arrowbox(850, 897)
  draw.line(P(850, 195), P(873, 135), P(897, 195), stroke: 2.4pt)
  endbars(905)
  // genomic DNA 标签
  draw.content(P(80, 240), text(size: 7.81pt, weight: "bold", fill: blue)[基因组DNA], anchor: "center")
  draw.content(P(1090, 240), text(size: 7.81pt, weight: "bold", fill: blue)[基因组DNA], anchor: "center")
  // 底部括号
  draw.line(P(232, 265), P(232, 300), P(850, 300), P(850, 265), stroke: 2.4pt)
  draw.line(P(590, 300), P(590, 330), stroke: 2.4pt)
  draw.content(P(590, 370), text(size: 8.3pt, weight: "bold", fill: ink)[例如，人类LINE 1，约6000bp], anchor: "center")
})
