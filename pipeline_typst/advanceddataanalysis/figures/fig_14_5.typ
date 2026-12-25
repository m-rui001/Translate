// 图 14.5：Snoqualmie 降水量的核密度估计曲线，底部为密集 rug
#set page(width: 12cm, height: (12 * 377 / 414) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 414
#let H = 377
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 86.0 + x * 31.5
#let Y(d) = 310.0 - d * 1110.0
// 密度曲线控制点 (x, density)
#let dens = ((-0.8,0.0),(0.0,0.004),(0.4,0.06),(0.7,0.13),(1.0,0.19),(1.3,0.235),(1.6,0.248),(1.85,0.262),(2.05,0.267),(2.2,0.252),(2.5,0.212),(2.9,0.176),(3.3,0.152),(3.8,0.140),(4.2,0.146),(4.6,0.138),(5.0,0.122),(5.5,0.096),(6.0,0.070),(6.6,0.043),(7.4,0.020),(8.4,0.008),(9.5,0.003),(10.1,0.0015))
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
  // 坐标框
  draw.rect(P(58, 9), P(404, 310), stroke: 0.9pt + ink)
  xaxis(P, 310, ((86, [0]), (149, [2]), (212, [4]), (275, [6]), (338, [8]), (401, [10])), len: 5, size: 7pt)
  yaxis(P, 58, ((310, [0.00]), (254, [0.05]), (199, [0.10]), (143, [0.15]), (88, [0.20]), (32, [0.25])), len: 5, size: 7pt)
  draw.content(P(230, 355), text(size: 9pt)[Y/X], anchor: "center")
  draw.content(P(20, 160), text(size: 9pt, rotate(-90deg, reflow: true)[概率密度]), anchor: "center")
  // 密度曲线
  draw.line(..smooth(dens), stroke: 0.9pt + rgb("#1a4fbf"))
  // 底部 rug（x=0–6 极密集，右尾稀疏）
  for i in range(0, 520) {
    let x = 6.0 * calc.pow(rnd(i + 1), 1.15)
    draw.line(P(X(x), 310), P(X(x), 304), stroke: 0.4pt + ink)
  }
  for i in range(0, 70) {
    let x = 6.0 + rnd(i + 701) * 4.0
    draw.line(P(X(x), 310), P(X(x), 306), stroke: 0.3pt + ink)
  }
})
