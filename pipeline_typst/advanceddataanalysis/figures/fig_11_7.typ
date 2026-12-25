// 图 11.7：二值响应（下雨/不下雨）与平滑拟合（黑色实线/虚线）；点与 rug 显示观测分布
#set page(width: 12cm, height: (12 * 736 / 835) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 835
#let H = 736
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 132.0 + x * 1.386
#let Y(y) = 606.0 - y * 575.0
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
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
#let solid = ((0,0.38),(10,0.60),(25,0.78),(45,0.88),(70,0.94),(100,0.975),(130,0.995),(165,1.0),(470,1.0))
#let dashed = ((0,0.36),(10,0.56),(25,0.75),(45,0.86),(70,0.925),(100,0.97),(130,0.99),(180,1.0),(470,1.0))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(107, 9), P(799, 629), stroke: 0.9pt + ink)
  xaxis(P, 629, ((132, [0]), (271, [100]), (409, [200]), (548, [300]), (686, [400])))
  yaxis(P, 107, ((606, [0.0]), (491, [0.2]), (376, [0.4]), (262, [0.6]), (147, [0.8]), (32, [1.0])))
  draw.content(P(470, 705), text(size: 9pt)[今日降水量（1/100 英寸）], anchor: "center")
  draw.content(P(36, 320), text(size: 9pt, rotate(-90deg, reflow: true)[明日有降水？]), anchor: "center")
  // 黑色曲线
  draw.line(..smooth(solid), stroke: 0.8pt + ink)
  draw.line(..smooth(dashed), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  // 二值观测点：y=0 与 y=1 两行
  for i in range(0, 420) {
    let x = 250 * calc.pow(rnd(i + 1), 1.7)
    if x < 470 {
      draw.circle(P(X(x), Y(0)), radius: 1.5pt, fill: ink, stroke: none)
      draw.circle(P(X(x), Y(1)), radius: 1.5pt, fill: ink, stroke: none)
    }
  }
  // 高 x 区域的部分开放圆点
  for x in (155, 165, 170, 175, 184, 190, 232, 200, 300, 330, 345, 350, 390, 430, 460) {
    draw.circle(P(X(x), Y(0)), radius: 2.0pt, fill: white, stroke: 0.5pt + ink)
  }
  for x in (180, 195, 205, 215, 225, 235, 242, 250, 258, 265, 310, 335, 348, 355, 400, 440, 465) {
    draw.circle(P(X(x), Y(1)), radius: 2.0pt, fill: white, stroke: 0.5pt + ink)
  }
  // 底部 rug
  for i in range(0, 260) {
    let x = 300 * calc.pow(rnd(i + 501), 2.2)
    if x < 470 { draw.line(P(X(x), 629), P(X(x), 620), stroke: 0.3pt + luma(150)) }
  }
})
