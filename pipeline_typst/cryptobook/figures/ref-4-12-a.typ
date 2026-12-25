// 参考译本图 4-12(a)：功耗随时间变化的轨迹（四个脉冲及平台期振荡，示意重绘）
#set page(width: 16cm, height: 16 * 732 / 1670 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let u = W / 1670.0
#let P(x, y) = (x * u, -y * u)
// 平滑脉冲包络：在 [a,b] 上升，在 [c,d] 下降
#let env(x, a, b, c, d) = {
  let up = calc.max(0, calc.min(1, (x - a) / (b - a)))
  let dn = calc.max(0, calc.min(1, (d - x) / (d - c)))
  let s(v) = v * v * (3 - 2 * v)
  s(up) * s(dn)
}

#canvas({
  draw.rect(P(0, 0), P(1670, 732), fill: white, stroke: none)
  // 边框
  draw.rect(P(4, 4), P(1666, 698), stroke: (paint: black, thickness: 1.1pt))
  // 坐标轴刻度
  for i in range(0, 84) {
    let x = 8 + i * 20
    let long = calc.rem(i, 5) == 0
    draw.line(P(x, 698), P(x, if long { 682 } else { 690 }), stroke: (paint: black, thickness: 0.6pt))
    draw.line(P(x, 4), P(x, if long { 20 } else { 12 }), stroke: (paint: black, thickness: 0.6pt))
  }
  for i in range(0, 35) {
    let y = 4 + i * 20
    let long = calc.rem(i, 5) == 0
    draw.line(P(4, y), P(if long { 22 } else { 14 }, y), stroke: (paint: black, thickness: 0.6pt))
    draw.line(P(1666, y), P(if long { 1648 } else { 1656 }, y), stroke: (paint: black, thickness: 0.6pt))
  }
  // 功耗波形
  let pts = ()
  for i in range(0, 700) {
    let x = 8 + i * (1654 / 699)
    let e = env(x, 130, 215, 400, 485) + env(x, 530, 610, 770, 855) + env(x, 930, 1010, 1185, 1275) + env(x, 1340, 1420, 1590, 1635)
    e = calc.max(0, calc.min(1, e))
    let noise = 5 * calc.sin(0.37 * x) + 3 * calc.sin(0.91 * x + 1) + 2 * calc.sin(1.7 * x)
    let ripple = 46 * calc.sin(0.67 * x) * e
    let y = 624 - 372 * e + ripple + noise
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.9pt))
  // 轴标签与粗箭头
  draw.content(P(26, 26), text(size: 11pt, weight: "bold")[功率], anchor: "west")
  draw.line(P(52, 100), P(52, 52), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(42, 64), P(52, 46), P(62, 64), close: true, fill: black, stroke: none)
  draw.content(P(1640, 656), text(size: 11pt, weight: "bold")[时间], anchor: "east")
  draw.line(P(1240, 660), P(1610, 660), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(1598, 650), P(1626, 660), P(1598, 670), close: true, fill: black, stroke: none)
})
