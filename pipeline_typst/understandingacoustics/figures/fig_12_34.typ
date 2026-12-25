// 图 12.34 活塞指向性偏移示意：四个偏移量下 2J1(ν)/ν 及其平移曲线（实线、虚线、点线）
#set page(width: 14cm, height: 10.38cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 830
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#let j1(x) = {
  let sum = 0
  let term = x / 2
  let n = 0
  while n < 26 and calc.abs(term) > 1e-9 {
    sum += term
    n += 1
    term = -term * (x / 2) * (x / 2) / (n * (n + 1))
  }
  sum
}
#let f(v) = if calc.abs(v) < 1e-6 { 1 } else { 2 * j1(v) / v }

#let cases = ((1.616, "1.616"), (2.215, "2.215"), (2.732, "2.732"), (3.83, "3.83"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for idx in range(4) {
    let col = calc.rem(idx, 2)
    let row = calc.floor(idx / 2)
    let (off, lab) = cases.at(idx)
    let x0 = 30 + col * 560
    let y0 = 40 + row * 400
    let pw = 475
    let ph = 275
    // 标题
    draw.content(P(x0 + pw / 2, y0 - 22), anchor: "center", text(size: 10.5pt)[$"Offset: " plus.minus nu = #lab = (k a) sin(theta)$])
    // 坐标轴（y=0 位于 y0+215）
    let axy = y0 + 215
    draw.line(P(x0, axy), P(x0 + pw, axy), stroke: 1pt + ink)
    for k in range(-5, 6) {
      let xx = x0 + pw * (k + 5) / 10
      draw.line(P(xx, axy), P(xx, axy + 7), stroke: 0.8pt + ink)
      draw.content(P(xx, axy + 24), anchor: "center", text(size: 7.5pt)[#(if k < 0 { "−" + str(-k) } else if k == 0 { "0" } else { str(k) })])
    }
    draw.content(P(x0 + pw / 2, axy + 58), anchor: "center", text(size: 10pt)[$nu = (k a) sin(theta)$])
    // 三个函数：实线 f(ν)，虚线 f(ν+off)，点线 f(ν-off)
    let gx(v) = x0 + pw * (v + 5) / 10
    let gy(val) = y0 + 215 - 170 * val
    let mk(fn) = range(400).map(i => {
      let v = -5 + 10 * i / 399
      P(gx(v), gy(calc.max(-0.32, fn(v))))
    })
    draw.line(..mk(v => f(v)), stroke: 1.4pt + ink)
    draw.line(..mk(v => f(v + off)), stroke: 1.3pt + ink, dash: "dashed")
    draw.line(..mk(v => f(v - off)), stroke: 1.2pt + ink, dash: "dotted")
  }
})
