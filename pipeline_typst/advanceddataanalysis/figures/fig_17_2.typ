// 图 17.2：Snoqualmie Falls 降水量的直方图与核密度估计（虚线）
#set page(width: 11cm, height: (11 * 802 / 786) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 786
#let H = 802
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// x 0..460 → px117..775；y 0..0.05 → py671..100
#let X(x) = 117.0 + x * (658.0 / 460.0)
#let Y(d) = 671.0 - d * (571.0 / 0.05)
// 直方图 (起点, 宽度, 密度)
#let bars = ((0,10,0.0495),(10,10,0.0165),(20,10,0.0070),(30,10,0.0058),(40,10,0.0090),(50,10,0.0058),(60,10,0.0040),(70,10,0.0023),(80,10,0.0018),(90,10,0.0012),(100,10,0.0010),(110,10,0.0006),(120,10,0.0004),(130,10,0.0002))
// 核密度曲线控制点
#let dens = ((0,0.0),(3,0.004),(6,0.020),(9,0.0295),(14,0.028),(20,0.020),(30,0.0125),(40,0.0085),(50,0.0058),(65,0.0032),(85,0.0018),(110,0.0009),(140,0.00045),(190,0.00018),(260,0.00008),(350,0.00003),(460,0.00001))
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
  draw.line(..smooth(dens), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
})
