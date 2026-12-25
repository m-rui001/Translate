// 图 17.9：核密度估计（实线）与高斯混合密度估计（虚线）的比较
#set page(width: 11cm, height: (11 * 817 / 809) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 809
#let H = 817
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 140.0 + x * 1.46
#let Y(d) = 672.0 - d * 14625.0
#let solid = ((0,0.0),(3,0.0395),(6,0.017),(10,0.0150),(16,0.0130),(25,0.0115),(35,0.0090),(50,0.0068),(70,0.0046),(90,0.0032),(110,0.0025),(130,0.0018),(150,0.0013),(180,0.0008),(220,0.0005),(300,0.0002),(400,0.00008),(470,0.00004))
#let dashed = ((0,0.0),(2,0.0),(4,0.029),(8,0.0285),(12,0.0175),(18,0.0140),(28,0.0115),(40,0.0092),(55,0.0060),(75,0.0040),(95,0.0028),(120,0.0020),(150,0.0015),(190,0.0009),(250,0.00045),(330,0.0002),(470,0.00004))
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
  draw.content(P(453, 30), text(size: 11pt, weight: "bold")[密度估计比较], anchor: "center")
  draw.content(P(453, 58), text(size: 11pt, weight: "bold")[核密度 vs. 高斯混合], anchor: "center")
  draw.rect(P(107, 89), P(799, 687), stroke: 0.9pt + ink)
  xaxis(P, 687, ((140, [0]), (240, [100]), (340, [200]), (440, [300]), (540, [400])))
  yaxis(P, 107, ((672, [0.00]), (526, [0.01]), (380, [0.02]), (233, [0.03]), (87, [0.04])))
  draw.content(P(453, 765), text(size: 9pt)[降水量（1/100 英寸）], anchor: "center")
  draw.content(P(36, 380), text(size: 9pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")
  draw.line(..smooth(solid), stroke: 0.9pt + ink)
  draw.line(..smooth(dashed), stroke: (paint: ink, thickness: 0.85pt, dash: "dashed"))
})
