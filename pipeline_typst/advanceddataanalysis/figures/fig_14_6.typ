// 图 14.6：多次重复估计得到的一组核密度曲线（灰色，扰动体现抽样变异）
#set page(width: 12cm, height: (12 * 378 / 414) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 414
#let H = 378
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 86.0 + x * 31.5
#let Y(d) = 319.0 - d * 1033.0
// 基准密度曲线控制点
#let base = ((-0.8,0.0),(0.0,0.005),(0.4,0.062),(0.7,0.132),(1.0,0.192),(1.3,0.236),(1.6,0.249),(1.85,0.262),(2.05,0.267),(2.2,0.252),(2.5,0.211),(2.9,0.175),(3.3,0.151),(3.8,0.139),(4.2,0.145),(4.6,0.137),(5.0,0.121),(5.5,0.095),(6.0,0.069),(6.6,0.042),(7.4,0.019),(8.4,0.008),(9.5,0.003),(10.1,0.0015))
// 基准曲线在任意 x 处的插值（线性）
#let baseat(x) = {
  let v = 0.0
  if x <= base.at(0).at(0) { v = 0.0 } else if x >= base.at(-1).at(0) { v = 0.0 } else {
    for i in range(0, base.len() - 1) {
      let a = base.at(i)
      let b = base.at(i + 1)
      if x >= a.at(0) and x <= b.at(0) {
        let t = (x - a.at(0)) / (b.at(0) - a.at(0))
        v = a.at(1) + (b.at(1) - a.at(1)) * t
      }
    }
  }
  v
}
// 余弦插值曲线（近似平滑）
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
  draw.rect(P(58, 9), P(404, 319), stroke: 0.9pt + ink)
  xaxis(P, 319, ((86, [0]), (149, [2]), (212, [4]), (275, [6]), (338, [8]), (401, [10])), len: 5, size: 7pt)
  yaxis(P, 58, ((319, [0.00]), (267, [0.05]), (215, [0.10]), (164, [0.15]), (112, [0.20]), (60, [0.25]), (9, [0.30])), len: 5, size: 7pt)
  draw.content(P(230, 360), text(size: 9pt)[Y/X], anchor: "center")
  draw.content(P(20, 164), text(size: 9pt, rotate(-90deg, reflow: true)[概率密度]), anchor: "center")
  draw.line(..smooth(base), stroke: 0.9pt + ink)
  // 20 条扰动后的灰色密度曲线（确定性）
  for k in range(0, 20) {
    let sc = 0.88 + rnd(k + 1) * 0.16
    let sh = (rnd(k + 51) - 0.5) * 0.18
    let p1 = rnd(k + 101) * 6.28
    let p2 = rnd(k + 151) * 6.28
    let pts2 = ()
    for i in range(0, 121) {
      let x = -0.8 + i * (10.9 / 120)
      let d = baseat(x - sh) * sc * (1 + 0.05 * calc.sin(3.1 * x + p1) * calc.exp(-((x - 4) / 2.5) * ((x - 4) / 2.5))) + 0.004 * calc.sin(4.4 * x + p2)
      pts2.push(P(X(x), Y(calc.max(0, d))))
    }
    draw.line(..pts2, stroke: 0.45pt + luma(150))
  }
})
