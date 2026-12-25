// 参考译本图 4-12(b)：计数值随功耗的分布（两条曲线与两条峰值参考线，示意重绘）
#set page(width: 16cm, height: 16 * 708 / 1668 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let u = W / 1668.0
#let P(x, y) = (x * u, -y * u)
// 非对称高斯（左右宽度不同）
#let skewg(x, c, sl, sr) = {
  let s = if x < c { sl } else { sr }
  calc.exp(-((x - c) / s) * ((x - c) / s))
}

#canvas({
  draw.rect(P(0, 0), P(1668, 708), fill: white, stroke: none)
  draw.rect(P(6, 6), P(1665, 651), stroke: (paint: black, thickness: 1.1pt))
  // 底部刻度：对应功率 100、120、140
  let ax(p) = 340 + (p - 100) * 25.2
  for i in range(0, 88) {
    let p = i * 2
    let x = ax(p)
    if x > 10 and x < 1660 {
      let long = calc.rem(p, 10) == 0
      draw.line(P(x, 651), P(x, if long { 633 } else { 642 }), stroke: (paint: black, thickness: 0.6pt))
    }
  }
  for p in (100, 120, 140) {
    draw.content(P(ax(p), 688), text(size: 11pt)[#p], anchor: "center")
  }
  // 两条峰值参考竖线
  draw.line(P(772, 28), P(772, 650), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(888, 28), P(888, 650), stroke: (paint: black, thickness: 0.8pt))
  // 两条分布曲线
  let pts1 = ()
  let pts2 = ()
  for i in range(0, 420) {
    let x = 8 + i * (1652 / 419)
    let a1 = 495 * skewg(x, 772, 185, 250)
    let j1 = 1 + 0.06 * calc.sin(0.055 * x) + 0.04 * calc.sin(0.13 * x + 1)
    pts1.push(P(x, 646 - a1 * j1))
    let a2 = 525 * skewg(x, 880, 220, 295)
    let j2 = 1 + 0.05 * calc.sin(0.061 * x + 2) + 0.04 * calc.sin(0.17 * x)
    pts2.push(P(x, 646 - a2 * j2))
  }
  draw.line(..pts1, stroke: (paint: black, thickness: 1.2pt))
  draw.line(..pts2, stroke: (paint: black, thickness: 1.2pt))
  // 轴标签与箭头
  draw.content(P(28, 28), text(size: 11pt, weight: "bold")[计数], anchor: "west")
  draw.line(P(52, 110), P(52, 58), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(42, 70), P(52, 52), P(62, 70), close: true, fill: black, stroke: none)
  draw.content(P(1650, 684), text(size: 11pt, weight: "bold")[功率], anchor: "east")
})
