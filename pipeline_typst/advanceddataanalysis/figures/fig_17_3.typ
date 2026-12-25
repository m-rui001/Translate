// 图 17.3：降水直方图上叠加两个核密度估计（尖峰小带宽与平滑大带宽）
#set page(width: 11cm, height: (11 * 802 / 786) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 786
#let H = 802
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 117.0 + x * (658.0 / 460.0)
#let Y(d) = 671.0 - d * (571.0 / 0.05)
#let bars = ((0,10,0.0495),(10,10,0.0165),(20,10,0.0070),(30,10,0.0058),(40,10,0.0090),(50,10,0.0058),(60,10,0.0040),(70,10,0.0023),(80,10,0.0018),(90,10,0.0012),(100,10,0.0010),(110,10,0.0006),(120,10,0.0004),(130,10,0.0002))
// 尖峰曲线（小带宽）
#let spike = ((0,0.0),(1,0.001),(3,0.0035),(5,0.019),(6,0.028),(7,0.025),(8,0.016),(9,0.012),(10,0.0105),(12,0.0095),(15,0.007),(18,0.005),(22,0.0035),(28,0.002),(35,0.0008),(45,0.0002),(55,0.0))
// 平滑曲线（大带宽）
#let smoothc = ((0,0.0),(5,0.0003),(15,0.0014),(30,0.0024),(50,0.0030),(70,0.0028),(90,0.0022),(115,0.0015),(140,0.0009),(170,0.0005),(200,0.0002),(240,0.00008),(300,0.00003),(400,0.00001))
#let smooth(cps, n: 8) = {
  let out = ()
  for i in range(0, cps.len() - 1) {
    let a = cps.at(i)
    let b = cps.at(i + 1)
    for j in range(0, n) {
      let t = j / n
      let tt = (1 - calc.cos(calc.pi * t)) / 2
      out.push(P(X(a.at(0) + (b.at(0) - a.at(0)) * t), Y(a.at(1) + (b.at(1) - a.at(1)) * tt)))
    }
  }
  out.push(P(X(cps.at(-1).at(0)), Y(cps.at(-1).at(1))))
  out
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  for (x0, w, h) in bars {
    draw.rect(P(X(x0), Y(0)), P(X(x0 + w), Y(h)), fill: luma(235), stroke: 0.5pt + ink)
  }
  draw.rect(P(107, 9), P(799, 671), stroke: 0.9pt + ink)
  xaxis(P, 671, ((117, [0]), (260, [100]), (402, [200]), (545, [300]), (688, [400])))
  yaxis(P, 107, ((671, [0.00]), (386, [0.01]), (100, [0.02])))
  draw.content(P(453, 705), text(size: 9pt)[降水量（1/100 英寸）], anchor: "center")
  draw.content(P(38, 380), text(size: 9pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")
  draw.content(P(453, 75), text(size: 10pt)[Snoqualmie Falls 降水量], anchor: "center")
  draw.line(..smooth(spike), stroke: 0.9pt + ink)
  draw.line(..smooth(smoothc), stroke: 0.9pt + ink)
})
