// 图 3.4：模拟中使用的 β 系数（j = 1,…,p）
#import "../fig_common.typ": *
#let W = 920
#let H = 714
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：x 188..916，y 1..536；x 0→188，500→916；y 5→约 70，0→480？以图面框为准
  draw.line(P(188, 1), P(916, 1), P(916, 536), P(188, 536), close: true, stroke: (paint: black, thickness: 0.7pt))
  // 刻度：中心 0 在 y≈390；±5 在 185 与 600 之外（截取原图范围 -6..7）
  let ymap(v) = 390 - v * 44
  draw.line(P(188, ymap(0)), P(176, ymap(0)), stroke: 0.6pt)
  draw.content(P(150, ymap(0)), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, "0")), anchor: "center", padding: 0pt)
  for v in (-5, 5) {
    let yy = calc.max(4, calc.min(532, ymap(v)))
    draw.line(P(188, yy), P(176, yy), stroke: 0.6pt)
    draw.content(P(150, yy), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, str(v))), anchor: "center", padding: 0pt)
  }
  for (v, x) in ((0, 188), (100, 334), (200, 480), (300, 625), (400, 771), (500, 916)) {
    draw.line(P(x, 536), P(x, 548), stroke: 0.6pt)
    draw.content(P(x, 572), text(font: sans-font, size: 10pt, str(v)), anchor: "center", padding: 0pt)
  }
  draw.content(P(552, 640), text(font: sans-font, size: 11pt, "j"), anchor: "center", padding: 0pt)
  draw.content(P(36, 268), text(font: sans-font, size: 11pt, rotate(-90deg, reflow: true, "βj")), anchor: "center", padding: 0pt)
  // 500 个系数（确定性伪随机近似）
  let r = gauss(2024, 500, scale: 1.7, mean: 0.1)
  for i in range(500) {
    let px = 188 + i * (728 / 500)
    let val = calc.max(-6.2, calc.min(7.6, r.at(i)))
    let py = ymap(val)
    draw.circle(P(px, py), radius: 1.9 * u, fill: none, stroke: (paint: black, thickness: 0.55pt))
  }
})
