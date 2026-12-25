// 图 4.10：合成数据的 ROC 曲线
#import "../fig_common.typ": *
#let W = 922
#let H = 841
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 x 130..910，y 10..710
  draw.line(P(130, 10), P(910, 10), P(910, 710), P(130, 710), close: true, stroke: (paint: black, thickness: 0.8pt))
  // x 轴 Specificity 1.0→0.0
  for (v, x) in ((1.0, 160), (0.8, 310), (0.6, 460), (0.4, 610), (0.2, 760), (0.0, 895)) {
    draw.line(P(x, 710), P(x, 724), stroke: 0.6pt)
    draw.content(P(x, 752), text(font: sans-font, size: 13pt, str(v)), anchor: "center", padding: 0pt)
  }
  // y 轴 Sensitivity 0.0→1.0
  for (v, y) in ((0.0, 668), (0.2, 540), (0.4, 412), (0.6, 284), (0.8, 156), (1.0, 42)) {
    draw.line(P(130, y), P(116, y), stroke: 0.6pt)
    draw.content(P(95, y), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, str(v))), anchor: "center", padding: 0pt)
  }
  draw.content(P(520, 802), text(font: sans-font, size: 15pt, "特异度"), anchor: "center", padding: 0pt)
  draw.content(P(32, 360), text(font: sans-font, size: 15pt, rotate(-90deg, reflow: true, "灵敏度")), anchor: "center", padding: 0pt)
  // 对角参考线
  draw.line(P(130, 686), P(910, 28), stroke: (paint: rgb("#999999"), thickness: 0.7pt))
  // ROC 阶梯曲线
  poly(P, ((160, 668), (160, 152), (345, 152), (345, 42), (870, 42)), color: black, w: 1.8pt)
})
