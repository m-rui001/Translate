// 图 3.4  经典回旋加速器 D 形盒间隙与高频交变电场、粒子轨道（h=1, h=3）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 188
#let H = 188
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外圆（磁极边界）
  draw.circle(P(94, 100), radius: 80 * u, stroke: (paint: black, thickness: 0.8pt))
  // 中央竖直缝隙（D 形盒间隙）
  draw.line(P(90, 24), P(90, 176), stroke: (paint: black, thickness: 0.5pt))
  draw.line(P(98, 24), P(98, 176), stroke: (paint: black, thickness: 0.5pt))
  // 内部 D 形盒轮廓
  draw.circle(P(94, 100), radius: 44 * u, stroke: (paint: black, thickness: 0.5pt))
  // 中央轨道小圆
  draw.circle(P(94, 100), radius: 8 * u, stroke: (paint: black, thickness: 0.6pt))
  // 蓝色粒子（下半部）
  for k in range(5) {
    draw.circle(P(86 - k * 2, 122 + k * 6), radius: 0.7 * u, fill: blue, stroke: none)
  }
  // 上方电极（红色，V>0）与向下电场箭头
  draw.rect(P(76, 26), P(104, 34), fill: red, stroke: none)
  for k in range(4) {
    draw.line(P(84 + k * 4, 12), P(84 + k * 4, 24), stroke: (paint: red, thickness: 0.6pt),
      mark: (end: "stealth", fill: red, scale: 0.35))
  }
  draw.content(P(62, 34), anchor: "east", text(8pt, fill: red)[$V > 0$])
  draw.content(P(58, 20), anchor: "east", text(8pt, fill: red)[A])
  draw.content(P(108, 26), anchor: "west", text(7pt)[$h = 1$])
  draw.content(P(78, 14), anchor: "east", text(7pt, fill: red)[$bold("E")$])
  // 下方电极（蓝色，V<0）
  draw.rect(P(76, 166), P(104, 174), fill: blue, stroke: none)
  for k in range(4) {
    draw.line(P(84 + k * 4, 164), P(84 + k * 4, 176), stroke: (paint: blue, thickness: 0.6pt),
      mark: (end: "stealth", fill: blue, scale: 0.35))
  }
  draw.content(P(60, 164), anchor: "east", text(8pt, fill: blue)[$V < 0$])
  draw.content(P(58, 178), anchor: "east", text(8pt, fill: blue)[$A'$])
  draw.content(P(108, 172), anchor: "west", text(7pt)[$h = 3$])
  // 外圈轨道箭头与交点
  draw.circle(P(94, 100), radius: 70 * u, stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  draw.circle(P(94, 100), radius: 60 * u, stroke: (paint: black, thickness: 0.5pt))
})
