// 图 17.6：降水直方图与拟合的高斯混合密度（多条成分曲线 + 总密度虚线）
#set page(width: 11cm, height: (11 * 802 / 799) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 799
#let H = 802
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 117.0 + x * (658.0 / 460.0)
#let Y(d) = 671.0 - d * (571.0 / 0.05)
#let bars = ((0,10,0.0495),(10,10,0.0165),(20,10,0.0070),(30,10,0.0058),(40,10,0.0090),(50,10,0.0058),(60,10,0.0040),(70,10,0.0023),(80,10,0.0018),(90,10,0.0012),(100,10,0.0010),(110,10,0.0006),(120,10,0.0004),(130,10,0.0002))
// 高斯成分 (均值, 标准差, 权重)
#let comps = ((7.5,3.5,0.085),(21,5.0,0.13),(36,6.5,0.13),(62,11.0,0.28),(110,30.0,0.35),(220,70.0,0.20))
#let gauss(x, mu, sd, w) = w * calc.exp(-0.5 * ((x - mu) / sd) * ((x - mu) / sd)) / (sd * calc.sqrt(2 * calc.pi))
#let total(x) = comps.fold(0.0, (acc, c) => acc + gauss(x, c.at(0), c.at(1), c.at(2)))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  for (x0, w, h) in bars {
    draw.rect(P(X(x0), Y(0)), P(X(x0 + w), Y(h)), fill: luma(225), stroke: 0.5pt + ink)
  }
  draw.rect(P(107, 9), P(799, 671), stroke: 0.9pt + ink)
  xaxis(P, 671, ((117, [0]), (260, [100]), (402, [200]), (545, [300]), (688, [400])))
  yaxis(P, 107, ((671, [0.00]), (386, [0.01]), (100, [0.02])))
  draw.content(P(453, 730), text(size: 9pt)[降水量（1/100 英寸）], anchor: "center")
  draw.content(P(38, 380), text(size: 9pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")
  draw.content(P(453, 75), text(size: 10pt)[Snoqualmie Falls 降水量], anchor: "center")
  // 各高斯成分（按高度缩放以匹配直方图密度量级）
  for (mu, sd, w) in comps {
    let pts2 = ()
    for i in range(0, 81) {
      let x = calc.max(0.0, mu - 3.0 * sd) + i * (calc.min(460.0, mu + 3.0 * sd) - calc.max(0.0, mu - 3.0 * sd)) / 80
      let d = gauss(x, mu, sd, w)
      pts2.push(P(X(x), Y(d * 2.1)))
    }
    draw.line(..pts2, stroke: 0.75pt + ink)
  }
  // 总密度（虚线）
  let all = ()
  for i in range(0, 141) {
    let x = i * (460.0 / 140)
    all.push(P(X(x), Y(total(x) * 2.1)))
  }
  draw.line(..all, stroke: (paint: ink, thickness: 0.85pt, dash: "dashed"))
})
