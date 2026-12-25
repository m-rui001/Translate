// 图 1.18：三个抛物线形极小值点簇（寻找极小值的散点示意）
#set page(width: 14cm, height: 5.04cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 845
#let H = 304
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let purple = rgb("#2f2a5a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(38, 298), P(838, 298), stroke: 1.4pt + luma(140))
  draw.line(P(38, 6), P(38, 298), stroke: 1.4pt + luma(140))
  // y 轴标签 -0.2..-0.8
  for k in range(0, 7) {
    let y = 22 + k * 44
    draw.line(P(46, y), P(58, y), stroke: 1.6pt + ink)
    draw.content(P(84, y), anchor: "center", text(size: 16pt, fill: ink)[−0.#(2 + k)])
  }
  // 三组点簇（抛物线）
  let cluster(x0, ymin, k, halfw) = {
    for i in range(-14, 15) {
      let x = x0 + i * (halfw / 14)
      let y = ymin - k * calc.pow(x - x0, 2)
      if y >= 6 {
        draw.circle(P(x, y), radius: 3.6 * u, fill: purple, stroke: none)
      }
    }
  }
  cluster(96, 286, 0.045, 18)
  cluster(302, 156, 0.125, 34)
  cluster(452, 52, 0.075, 24)
})
