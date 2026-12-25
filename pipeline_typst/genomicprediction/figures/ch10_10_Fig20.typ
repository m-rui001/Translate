// 图 10.20：示例 10.1 学习过程中 MSE 随 epoch 的变化
#import "../fig_common.typ": *
#let W = 1381
#let H = 600
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 x 100..1370，y 8..510；y∈[0,1700]
  draw.line(P(100, 8), P(1370, 8), P(1370, 510), P(100, 510), close: true, stroke: (paint: black, thickness: 0.8pt))
  let xm(v) = 100 + v / 102 * (1370 - 100)
  let ym(v) = 510 - v / 1750 * (510 - 8)
  for t in (0, 20, 40, 60, 80, 100) {
    draw.line(P(xm(t), 510), P(xm(t), 524), stroke: 0.6pt)
    draw.content(P(xm(t), 536), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
  }
  for t in (0, 500, 1000, 1500) {
    draw.line(P(100, ym(t)), P(86, ym(t)), stroke: 0.6pt)
    draw.content(P(72, ym(t)), text(font: sans-font, size: 11pt, rotate(-90deg, reflow: true, str(t))), anchor: "center", padding: 0pt)
  }
  draw.content(P(735, 574), text(font: sans-font, size: 13pt, "轮次"), anchor: "center", padding: 0pt)
  draw.content(P(36, 260), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, "MSE")), anchor: "center", padding: 0pt)
  // 数据点：快速衰减至约 10
  let vals = (1650, 1280, 980, 760, 620, 500, 430, 350, 300, 250, 220, 190, 170, 150, 130, 115, 100, 90, 80, 70, 62, 56, 50, 45, 40, 36, 33, 30, 27, 25, 23, 21, 20, 18, 17, 16, 15, 14, 13, 12, 12)
  for (i, v) in vals.enumerate() {
    draw.circle(P(xm(i), ym(v)), radius: 4.5 * u, fill: black, stroke: none)
  }
})
