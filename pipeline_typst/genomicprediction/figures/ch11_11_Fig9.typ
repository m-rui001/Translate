// 图 11.9：使用网格搜索训练的第 2 折观测值与预测值
#import "../fig_common.typ": *
#let W = 1380
#let H = 921
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 x 130..1375，y 8..830；x∈[2.7,7.7]，y∈[3.7,6.7]
  draw.line(P(130, 8), P(1375, 8), P(1375, 830), P(130, 830), close: true, stroke: (paint: black, thickness: 1.2pt))
  let xm(v) = 130 + (v - 2.7) / 5.0 * (1375 - 130)
  let ym(v) = 830 - (v - 3.7) / 3.0 * (830 - 8)
  for t in (3, 4, 5, 6, 7) {
    draw.line(P(xm(t), 830), P(xm(t), 846), stroke: 0.8pt)
    draw.content(P(xm(t), 878), text(font: sans-font, size: 13pt, str(t)), anchor: "center", padding: 0pt)
  }
  for t in (4.0, 4.5, 5.0, 5.5, 6.0, 6.5) {
    draw.line(P(130, ym(t)), P(114, ym(t)), stroke: 0.8pt)
    draw.content(P(90, ym(t)), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, str(t))), anchor: "center", padding: 0pt)
  }
  draw.content(P(750, 918), text(font: sans-font, size: 14pt, "观测值"), anchor: "center", padding: 0pt)
  draw.content(P(45, 420), text(font: sans-font, size: 14pt, rotate(-90deg, reflow: true, "预测值")), anchor: "center", padding: 0pt)
  // 观测值 vs 预测值（空心圆）
  let pts = ((2.97, 3.86), (3.86, 5.10), (4.35, 4.78), (4.56, 5.70), (4.83, 4.91), (4.90, 4.95), (5.18, 4.62), (5.19, 5.10), (5.46, 4.85), (5.57, 5.76), (5.91, 5.54), (6.47, 6.44), (6.83, 6.08), (6.90, 6.39), (7.18, 5.38), (7.43, 5.95), (7.49, 6.05), (5.25, 6.50))
  for (a, b) in pts { draw.circle(P(xm(a), ym(b)), radius: 5 * u, fill: white, stroke: (paint: black, thickness: 1pt)) }
})
