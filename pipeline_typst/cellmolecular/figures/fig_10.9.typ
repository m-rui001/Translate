// =====================================================================
// 图 10.9 —— Rho 依赖性转录终止（CeTZ 手工重绘）
// 原图：fig_10.9.png（850×457 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 850
#let H = 457
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1414E8")
#let purple = rgb("#7A2A9A")
#let brown = rgb("#A8703A")
#let green = rgb("#1A9A2A")
#let helix(x0, x1, y, amp, freq, phase) = {
  let n = 60
  for k in range(2) {
    let prev = (x0, y + amp * calc.sin(phase + k * 3.14159))
    for i in range(1, n + 1) {
      let x = x0 + (x1 - x0) * i / n
      let ny = y + amp * calc.sin(phase + k * 3.14159 + (x - x0) / (x1 - x0) * freq * 6.28318)
      draw.line(P(prev.at(0), prev.at(1)), P(x, ny), stroke: 2.6pt)
      prev = (x, ny)
    }
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(425, 30), text(size: 10.42pt, weight: "bold", fill: ink)[Rho 依赖型], anchor: "center")
  draw.content(P(425, 74), text(size: 10.42pt, weight: "bold", fill: ink)[转录终止], anchor: "center")
  draw.content(P(250, 132), text(size: 7.81pt, weight: "bold", fill: purple)[Rho蛋白；], anchor: "center")
  draw.content(P(250, 165), text(size: 7.81pt, weight: "bold", fill: ink)[RNA-DNA], anchor: "center")
  draw.content(P(250, 196), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[解旋酶], anchor: "center")
  // 左右双螺旋
  helix(0, 210, 300, 32, 5, 0)
  helix(650, 850, 300, 32, 5, 0)
  // 转录泡
  draw.bezier(P(208, 300), P(300, 205), P(520, 185), P(650, 300), stroke: 2.6pt)
  draw.bezier(P(208, 300), P(300, 395), P(520, 405), P(650, 300), stroke: 2.6pt)
  // RNA 聚合酶（棕色块）
  draw.line(P(700, 232), P(758, 250), P(755, 298), P(690, 282), close: true, fill: brown, stroke: 1pt)
  // 紫色 Rho 蛋白
  draw.line(P(430, 315), P(466, 322), P(468, 372), P(432, 366), close: true, fill: purple, stroke: 1pt)
  // 绿色转录本
  draw.bezier(P(62, 390), P(120, 370), P(165, 330), P(220, 345), stroke: stroke(paint: green, thickness: 2.4pt))
  draw.bezier(P(220, 345), P(280, 360), P(340, 355), P(430, 328), stroke: stroke(paint: green, thickness: 2.4pt))
  draw.bezier(P(430, 328), P(480, 300), P(520, 285), P(560, 292), stroke: stroke(paint: green, thickness: 2.4pt))
  // 转录本与 DNA 间的短碱基配对（绿色小横线）
  for k in range(4) {
    draw.line(P(470 + k * 14, 286 - k * 2), P(472 + k * 14, 300 - k * 2), stroke: stroke(paint: green, thickness: 1.6pt))
  }
  // 标签与箭头
  draw.content(P(560, 208), text(size: 7.81pt, weight: "bold", fill: brown)[RNA聚合酶], anchor: "center")
  draw.content(P(100, 415), text(size: 7.81pt, weight: "bold", fill: green, rotate(-20deg, reflow: true)[转录物]), anchor: "center")
  draw.line(P(430, 215), P(452, 318), stroke: 1.6pt)
  draw.line(P(444, 306), P(452, 318), P(438, 316), stroke: 1.6pt)
  draw.content(P(430, 400), text(size: 6.19pt, weight: "bold", fill: ink)[ATP + H#sub[2]O], anchor: "center")
  draw.content(P(475, 432), text(size: 6.19pt, weight: "bold", fill: ink)[ADP + Pi], anchor: "center")
  draw.bezier(P(430, 410), P(420, 428), P(435, 438), P(445, 424), stroke: 1.6pt)
  draw.line(P(438, 430), P(446, 422), P(447, 433), stroke: 1.6pt)
})
