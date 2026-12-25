// 图 10.22：示例 10.2 学习过程中 MSE 随 epoch 的变化
#import "../fig_common.typ": *
#let W = 1383
#let H = 706
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 x 100..1372，y 8..615；x 0..86
  draw.line(P(100, 8), P(1372, 8), P(1372, 615), P(100, 615), close: true, stroke: (paint: black, thickness: 0.8pt))
  let xm(v) = 100 + v / 86 * (1372 - 100)
  let ym(v) = 615 - v / 36 * (615 - 8)
  for t in (0, 20, 40, 60, 80) {
    draw.line(P(xm(t), 615), P(xm(t), 629), stroke: 0.6pt)
    draw.content(P(xm(t), 648), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
  }
  for t in (0, 5, 10, 15, 20, 25, 30, 35) {
    draw.line(P(100, ym(t)), P(86, ym(t)), stroke: 0.6pt)
    draw.content(P(70, ym(t)), text(font: sans-font, size: 11pt, rotate(-90deg, reflow: true, str(t))), anchor: "center", padding: 0pt)
  }
  draw.content(P(736, 684), text(font: sans-font, size: 13pt, "轮次"), anchor: "center", padding: 0pt)
  draw.content(P(34, 310), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, "MSE")), anchor: "center", padding: 0pt)
  // 指数衰减曲线
  let pts = range(0, 86).map(i => (xm(i), ym(1.2 + 34 * calc.exp(-i / 10))))
  poly(P, pts, color: black, w: 0.9pt)
  for k in range(43) {
    let i = k * 2
    draw.circle(P(xm(i), ym(1.2 + 34 * calc.exp(-i / 10))), radius: 3.6 * u, fill: black, stroke: none)
  }
})
